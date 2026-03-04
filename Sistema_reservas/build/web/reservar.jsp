<%-- 
    Document   : reservar
    Created on : 5 dic 2024, 5:42:57 p. m.
    Author     : HP EliteBook 840 G6
--%>

<%@ page  import="inicio.DBConnection" %>%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.sql.*" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Confirmar Reserva</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body class="bg-light">
        <div class="container mt-5">
            <h2 class="text-center mb-4">Confirmar Reserva</h2>
            <%
                int usuarioId = (session.getAttribute("usuario_id") != null) ? (int) session.getAttribute("usuario_id") : 0;
                int eventoId = Integer.parseInt(request.getParameter("evento_id"));
                int entradas = Integer.parseInt(request.getParameter("entradas"));

                if (usuarioId > 0 && eventoId > 0 && entradas > 0) {
                    try {
                        Connection conn = DBConnection.getConnection();

                        PreparedStatement psCheck = conn.prepareStatement("SELECT entradas_disponibles FROM eventos WHERE id = ?");
                        psCheck.setInt(1, eventoId);
                        ResultSet rsCheck = psCheck.executeQuery();

                        if (rsCheck.next() && rsCheck.getInt("entradas_disponibles") >= entradas) {
                            PreparedStatement psUpdate = conn.prepareStatement("UPDATE eventos SET entradas_disponibles = entradas_disponibles - ? WHERE id = ?");
                            psUpdate.setInt(1, entradas);
                            psUpdate.setInt(2, eventoId);
                            psUpdate.executeUpdate();

                            PreparedStatement psInsert = conn.prepareStatement("INSERT INTO reservas (usuario_id, evento_id, entradas_reservadas) VALUES (?, ?, ?)");
                            psInsert.setInt(1, usuarioId);
                            psInsert.setInt(2, eventoId);
                            psInsert.setInt(3, entradas);
                            psInsert.executeUpdate();

                            out.println("<div class='alert alert-success'>¡Reserva confirmada con éxito!</div>");
                        } else {
                            out.println("<div class='alert alert-danger'>No hay suficientes entradas disponibles para este evento.</div>");
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                        out.println("<div class='alert alert-danger'>Error al procesar la reserva.</div>");
                    }
                } else {
                    out.println("<div class='alert alert-danger'>Datos de la reserva inválidos.</div>");
                }
            %>
            <a href="eventos.jsp" class="btn btn-primary mt-3">Volver a Eventos</a>
        </div>
    </body>
</html>

