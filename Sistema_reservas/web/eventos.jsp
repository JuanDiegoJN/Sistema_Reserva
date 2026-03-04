<%-- 
    Document   : eventos
    Created on : 5 dic 2024, 5:42:20 p. m.
    Author     : HP EliteBook 840 G6
--%>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page language="java" import="java.sql.*" %>
<%@ page import="inicio.DBConnection" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Eventos Disponibles</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            body {
                background-color: #f8f9fa;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }
            .container {
                background-color: #ffffff;
                padding: 20px;
                border-radius: 10px;
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            }
            .card {
                border-radius: 15px;
                overflow: hidden;
                transition: transform 0.3s, box-shadow 0.3s;
                border: none;
            }
            .card:hover {
                transform: translateY(-5px);
                box-shadow: 0 10px 15px rgba(0, 0, 0, 0.15);
            }
            .card-img-top {
                width: 100%;
                height: 200px;
                object-fit: cover;
            }
            .card-body {
                background-color: #e6f7ff; 
                padding: 15px;
            }
            .card-title {
                color: #0288d1; 
                font-weight: bold;
            }
            .card-text {
                color: #495057;
            }
            .card-footer {
                background-color: #0288d1;
                border-radius: 0 0 15px 15px;
                color: #ffffff;
                text-align: center;
                padding: 10px;
            }
            .btn-primary {
                background-color: #0288d1;
                border: none;
                border-radius: 5px;
            }
            .btn-primary:hover {
                background-color: #025f96;
            }
            .btn-success {
                background-color: #4caf50;
                border: none;
                border-radius: 5px;
            }
            .btn-success:hover {
                background-color: #388e3c;
            }
            .btn-warning {
                background-color: #ff9800;
                border: none;
                border-radius: 5px;
            }
            .btn-warning:hover {
                background-color: #e68900;
            }
            .btn-danger {
                background-color: #f44336;
                border: none;
                border-radius: 5px;
            }
            .btn-danger:hover {
                background-color: #c41d1d;
            }
            .alert {
                border-radius: 5px;
            }
            .alert-warning {
                background-color: #fff3cd;
                color: #856404;
            }
            .alert-danger {
                background-color: #f8d7da;
                color: #721c24;
            }
        </style>
    </head>
    <body>
        <div class="container mt-5">
            <h2 class="text-center mb-4" style="color: #0288d1;">Eventos Disponibles</h2>
            <%
                if (session == null || session.getAttribute("usuario") == null) {
                    response.sendRedirect("login.jsp");
                    return;
                }

                Boolean esAdmin = (Boolean) session.getAttribute("esAdmin");
            %>

            <% if (esAdmin != null && esAdmin) { %>
            <div class="text-center mb-4">
                <a href="agregarEvento.jsp" class="btn btn-success">Agregar Evento</a>
                <a href="editarEvento.jsp" class="btn btn-warning">Editar Evento</a>
                <a href="eliminarEvento.jsp" class="btn btn-danger">Eliminar Evento</a>
            </div>
            <% } %>

            <div class="row">
                <%
                    try {
                        Connection conn = DBConnection.getConnection();
                        Statement stmt = conn.createStatement(ResultSet.TYPE_SCROLL_INSENSITIVE, ResultSet.CONCUR_READ_ONLY);
                        ResultSet rs = stmt.executeQuery("SELECT * FROM eventos");

                        if (!rs.next()) {
                %>
                <div class="alert alert-warning text-center">
                    No hay eventos disponibles en este momento.
                </div>
                <%
                } else {
                    rs.beforeFirst();
                    while (rs.next()) {
                %>
                <div class="col-md-4 mb-4">
                    <div class="card shadow-sm">
                        <img src="<%= rs.getString("foto")%>" class="card-img-top" alt="Imagen del evento">
                        <div class="card-body">
                            <h5 class="card-title"><%= rs.getString("nombre")%></h5>
                            <p class="card-text"><%= rs.getString("descripcion")%></p>
                            <p><strong>Fecha:</strong> <%= rs.getDate("fecha")%></p>
                            <p><strong>Ubicación:</strong> <%= rs.getString("ubicacion")%></p>
                            <p><strong>Entradas disponibles:</strong> <%= rs.getInt("entradas_disponibles")%></p>
                            <form action="procesarReserva.jsp" method="post">
                                <input type="hidden" name="evento_id" value="<%= rs.getInt("id")%>">
                                <div class="mb-3">
                                    <label for="entradas" class="form-label">Número de Entradas</label>
                                    <input type="number" name="entradas" class="form-control" min="1" max="<%= rs.getInt("entradas_disponibles")%>" required>
                                </div>
                                <button type="submit" class="btn btn-primary w-100">Reservar</button>
                            </form>
                        </div>
                        <div class="card-footer">
                            <small>¡No te pierdas este evento!</small>
                        </div>
                    </div>
                </div>
                <%
                        }
                    }
                } catch (Exception e) {
                %>
                <div class="alert alert-danger">
                    Error al cargar los eventos: <%= e.getMessage()%>
                </div>
                <%
                    }
                %>
            </div>
        </div>
    </body>
</html>

















