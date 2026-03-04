<%-- 
    Document   : procesarReserva
    Created on : 6 dic 2024, 12:43:31 p. m.
    Author     : HP EliteBook 840 G6
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, inicio.DBConnection" %>
<%@ page session="true" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page import="java.io.*" %>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Confirmación de Reserva</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body class="bg-light">
        <div class="container mt-5">
            <h2 class="text-center">Confirmación de Reserva</h2>
            <%
                String mensaje = "Reserva realizada con éxito.";
                int eventoId = Integer.parseInt(request.getParameter("evento_id"));
                int entradasReservadas = Integer.parseInt(request.getParameter("entradas"));
                String nombreEvento = "", fechaEvento = "", ubicacion = "";
                try {
                    Connection conn = DBConnection.getConnection();

                   
                    int usuarioId = (int) session.getAttribute("usuario_id");
                    PreparedStatement insertReservaStmt = conn.prepareStatement(
                            "INSERT INTO reservas (usuario_id, evento_id, num_entradas, fecha_reserva) VALUES (?, ?, ?, NOW())"
                    );
                    insertReservaStmt.setInt(1, usuarioId);
                    insertReservaStmt.setInt(2, eventoId);
                    insertReservaStmt.setInt(3, entradasReservadas);
                    insertReservaStmt.executeUpdate();

                    
                    PreparedStatement updateStmt = conn.prepareStatement(
                            "UPDATE eventos SET entradas_disponibles = entradas_disponibles - ? WHERE id = ?"
                    );
                    updateStmt.setInt(1, entradasReservadas);
                    updateStmt.setInt(2, eventoId);
                    updateStmt.executeUpdate();

                    
                    PreparedStatement selectStmt = conn.prepareStatement("SELECT nombre, fecha, ubicacion FROM eventos WHERE id = ?");
                    selectStmt.setInt(1, eventoId);
                    ResultSet rs = selectStmt.executeQuery();

                    if (rs.next()) {
                        nombreEvento = rs.getString("nombre");
                        fechaEvento = rs.getString("fecha");
                        ubicacion = rs.getString("ubicacion");
                    }
                } catch (Exception e) {
                    mensaje = "Ocurrió un error al realizar la reserva: " + e.getMessage();
                    
                    out.print("<div class='alert alert-danger text-center'>" + mensaje + "</div>");
                    return;
                }
            %>
            <div class="card mt-4">
                <div class="card-header bg-success text-white text-center">
                    <h4><%= mensaje%></h4>
                </div>
                <div class="card-body">
                    <p><strong>Evento:</strong> <%= nombreEvento%></p>
                    <p><strong>Fecha:</strong> <%= fechaEvento%></p>
                    <p><strong>Ubicación:</strong> <%= ubicacion%></p>
                    <p><strong>Entradas Reservadas:</strong> <%= entradasReservadas%></p>
                </div>
                <div class="card-footer text-center">
                    <a href="eventos.jsp" class="btn btn-primary">Volver a Eventos</a>
                    <a href="historialReservas.jsp" class="btn btn-info">Ver Historial de Reservas</a>
                </div>
            </div>
        </div>
    </body>
</html>







