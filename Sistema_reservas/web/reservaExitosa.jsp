<%-- 
    Document   : reservaExitosa
    Created on : 6 dic 2024, 8:03:04 p. m.
    Author     : HP EliteBook 840 G6
--%>

<%@ page import="java.sql.*, inicio.DBConnection" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%
    int eventoId = Integer.parseInt(request.getParameter("evento_id"));
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Reserva Exitosa</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body class="bg-light">
        <div class="container mt-5 text-center">
            <h2 class="text-success">¡Reserva Realizada con Éxito!</h2>
            <%
                try {
                    Connection conn = DBConnection.getConnection();
                    PreparedStatement ps = conn.prepareStatement(
                            "SELECT nombre, fecha, ubicacion FROM eventos WHERE id = ?"
                    );
                    ps.setInt(1, eventoId);
                    ResultSet rs = ps.executeQuery();
                    if (rs.next()) {
            %>
            <p><strong>Evento:</strong> <%= rs.getString("nombre")%></p>
            <p><strong>Fecha:</strong> <%= rs.getDate("fecha")%></p>
            <p><strong>Ubicación:</strong> <%= rs.getString("ubicacion")%></p>
            <%
                    }
                } catch (Exception e) {
                    out.print("<p class='text-danger'>Error al obtener detalles del evento: " + e.getMessage() + "</p>");
                }
            %>
            <a href="historialReservas.jsp" class="btn btn-secondary mt-3">Ver Historial de Reservas</a>
        </div>
    </body>
</html>

