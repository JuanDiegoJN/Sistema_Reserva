<%-- 
    Document   : gestionarEventos
    Created on : 6 dic 2024, 12:54:40 p. m.
    Author     : HP EliteBook 840 G6
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, inicio.DBConnection" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Gestión de Eventos</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <div class="container mt-5">
            <h2 class="text-center mb-4">Panel de Gestión de Eventos</h2>
            <a href="agregarEvento.jsp" class="btn btn-primary mb-3">Agregar Nuevo Evento</a>
            <table class="table table-bordered table-striped">
                <thead class="table-dark">
                    <tr>
                        <th>#</th>
                        <th>Nombre</th>
                        <th>Descripción</th>
                        <th>Fecha</th>
                        <th>Ubicación</th>
                        <th>Entradas Disponibles</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        try {
                            Connection conn = DBConnection.getConnection();
                            Statement stmt = conn.createStatement();
                            ResultSet rs = stmt.executeQuery("SELECT * FROM eventos");

                            while (rs.next()) {
                    %>
                    <tr>
                        <td><%= rs.getInt("id")%></td>
                        <td><%= rs.getString("nombre")%></td>
                        <td><%= rs.getString("descripcion")%></td>
                        <td><%= rs.getTimestamp("fecha")%></td>
                        <td><%= rs.getString("ubicacion")%></td>
                        <td><%= rs.getInt("entradas_disponibles")%></td>
                        <td>
                            <a href="editarEvento.jsp?id=<%= rs.getInt("id")%>" class="btn btn-warning btn-sm">Editar</a>
                            <a href="eliminarEvento.jsp?id=<%= rs.getInt("id")%>" class="btn btn-danger btn-sm" onclick="return confirm('¿Estás seguro de eliminar este evento?');">Eliminar</a>
                        </td>
                    </tr>
                    <%
                        }
                    } catch (Exception e) {
                    %>
                    <tr>
                        <td colspan="7" class="text-center text-danger">Error al cargar los eventos: <%= e.getMessage()%></td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>
    </body>
</html>

