<%-- 
    Document   : historialReservas
    Created on : 6 dic 2024, 8:02:33 p. m.
    Author     : HP EliteBook 840 G6
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, java.util.ArrayList, java.util.List, inicio.DBConnection" %>
<%@ page session="true" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page import="java.io.*" %>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Historial de Reservas</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            body {
                background-color: #f0f2f5; 
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }
            .container {
                background-color: #ffffff;
                padding: 30px;
                border-radius: 12px;
                box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
                margin-top: 50px;
            }
            h2 {
                color: #333;
                margin-bottom: 20px;
            }
            .table thead {
                background-color: #007bff; 
                color: #ffffff;
            }
            .table th, .table td {
                vertical-align: middle;
            }
            .alert {
                border-radius: 8px;
                margin-bottom: 20px;
            }
            .btn-back {
                background-color: #007bff;
                color: #ffffff;
                border: none;
                border-radius: 5px;
                padding: 10px 15px;
                text-decoration: none;
                margin-bottom: 20px;
                display: inline-block;
            }
            .btn-back:hover {
                background-color: #0056b3;
                text-decoration: none;
            }
            .table-bordered {
                border-collapse: separate;
                border-spacing: 0 10px; 
            }
            .table-bordered th, .table-bordered td {
                border: 1px solid #ddd;
                padding: 10px;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h2 class="text-center">Historial de Reservas</h2>
            <%
                
                if (session == null || session.getAttribute("usuario_id") == null) {
                    out.print("<div class='alert alert-danger text-center'>Debe iniciar sesión para ver su historial de reservas.</div>");
                } else {
                    int usuarioId = (int) session.getAttribute("usuario_id");
                    List<String[]> historialReservas = new ArrayList<>();

                    try {
                        Connection conn = DBConnection.getConnection();
                        PreparedStatement stmt = conn.prepareStatement(
                                "SELECT r.id, e.nombre, r.num_entradas, r.fecha_reserva, e.fecha AS fecha_evento, e.ubicacion "
                                + "FROM reservas r "
                                + "JOIN eventos e ON r.evento_id = e.id "
                                + "WHERE r.usuario_id = ? "
                                + "ORDER BY r.fecha_reserva DESC"
                        );
                        stmt.setInt(1, usuarioId);
                        ResultSet rs = stmt.executeQuery();

                        while (rs.next()) {
                            String[] reserva = new String[6];
                            reserva[0] = String.valueOf(rs.getInt("id"));
                            reserva[1] = rs.getString("nombre");
                            reserva[2] = String.valueOf(rs.getInt("num_entradas"));
                            reserva[3] = rs.getTimestamp("fecha_reserva").toString();
                            reserva[4] = rs.getString("fecha_evento");
                            reserva[5] = rs.getString("ubicacion");
                            historialReservas.add(reserva);
                        }
                    } catch (SQLException e) {
                        out.print("<div class='alert alert-danger text-center'>Error al cargar el historial de reservas: " + e.getMessage() + "</div>");
                    }

                    if (historialReservas.isEmpty()) {
            %>
            <div class="alert alert-info text-center">
                No tienes reservas en el historial.
            </div>
            <a href="eventos.jsp" class="btn-back">Volver a eventos</a>
            <%
            } else {
            %>
            <a href="eventos.jsp" class="btn-back">Volver a eventos</a>
            <table class="table table-bordered">
                <thead>
                    <tr>
                        <th>ID de Reserva</th>
                        <th>Evento</th>
                        <th>Entradas</th>
                        <th>Fecha de Reserva</th>
                        <th>Fecha del Evento</th>
                        <th>Ubicación</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for (String[] reserva : historialReservas) {
                    %>
                    <tr>
                        <td><%= reserva[0]%></td>
                        <td><%= reserva[1]%></td>
                        <td><%= reserva[2]%></td>
                        <td><%= reserva[3]%></td>
                        <td><%= reserva[4]%></td>
                        <td><%= reserva[5]%></td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
            <%
                    }
                }
            %>
        </div>
    </body>
</html>



