<%-- 
    Document   : gestion_eventos
    Created on : 5 dic 2024, 5:41:26 p. m.
    Author     : HP EliteBook 840 G6
--%>

<%@ page import="inicio.DBConnection" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Gestión de Eventos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <h2 class="text-center mb-4">Gestión de Eventos</h2>

        <!-- Formulario para agregar un evento -->
        <form action="gestion_eventos.jsp" method="post" class="card p-4 mb-4 shadow">
            <h3>Añadir Nuevo Evento</h3>
            <div class="mb-3">
                <label for="nombre" class="form-label">Nombre</label>
                <input type="text" class="form-control" id="nombre" name="nombre" required>
            </div>
            <div class="mb-3">
                <label for="descripcion" class="form-label">Descripción</label>
                <textarea class="form-control" id="descripcion" name="descripcion" rows="3" required></textarea>
            </div>
            <div class="mb-3">
                <label for="fecha" class="form-label">Fecha</label>
                <input type="date" class="form-control" id="fecha" name="fecha" required>
            </div>
            <div class="mb-3">
                <label for="foto" class="form-label">Foto (URL)</label>
                <input type="text" class="form-control" id="foto" name="foto">
            </div>
            <div class="mb-3">
                <label for="ubicacion" class="form-label">Ubicación</label>
                <input type="text" class="form-control" id="ubicacion" name="ubicacion" required>
            </div>
            <div class="mb-3">
                <label for="entradas_disponibles" class="form-label">Entradas Disponibles</label>
                <input type="number" class="form-control" id="entradas_disponibles" name="entradas_disponibles" required>
            </div>
            <button type="submit" name="accion" value="agregar" class="btn btn-success">Agregar Evento</button>
        </form>

        
        <h3 class="mb-3">Eventos Existentes</h3>
        <table class="table table-bordered table-striped shadow">
            <thead>
                <tr>
                    <th>Nombre</th>
                    <th>Descripción</th>
                    <th>Fecha</th>
                    <th>Foto</th>
                    <th>Ubicación</th>
                    <th>Entradas</th>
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
                    <td><%= rs.getString("nombre") %></td>
                    <td><%= rs.getString("descripcion") %></td>
                    <td><%= rs.getDate("fecha") %></td>
                    <td><img src="<%= rs.getString("foto") %>" alt="Foto" class="img-thumbnail" width="100"></td>
                    <td><%= rs.getString("ubicacion") %></td>
                    <td><%= rs.getInt("entradas_disponibles") %></td>
                    <td>
                        <form action="gestion_eventos.jsp" method="post">
                            <input type="hidden" name="evento_id" value="<%= rs.getInt("id") %>">
                            <button type="submit" name="accion" value="eliminar" class="btn btn-danger">Eliminar</button>
                        </form>
                    </td>
                </tr>
                <%
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                %>
            </tbody>
        </table>
    </div>
</body>
</html>
