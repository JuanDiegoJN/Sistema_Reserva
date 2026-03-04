<%-- 
    Document   : editarEvento
    Created on : 6 dic 2024, 12:55:12 p. m.
    Author     : HP EliteBook 840 G6
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, inicio.DBConnection" %>

<!DOCTYPE html>
<html>
    <head>
        <title>Editar Evento</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <div class="container mt-5">
            <h2 class="text-center">Editar Evento</h2>

            <!-- Formulario para ingresar el ID del evento -->
            <form method="get" action="editarEvento.jsp" class="mb-4">
                <div class="input-group">
                    <input type="number" name="id" class="form-control" placeholder="Ingrese el ID del evento" required>
                    <button type="submit" class="btn btn-primary">Buscar Evento</button>
                </div>
            </form>

            <%
                String idParam = request.getParameter("id");
                if (idParam == null || idParam.isEmpty()) {
                    
            %>
            <div class="alert alert-info text-center">
                Por favor, ingrese el ID del evento para editar.
            </div>
            <%
            } else {
                int id = 0;
                String nombre = "", descripcion = "", fecha = "", foto = "", ubicacion = "";
                int entradasDisponibles = 0;

                try {
                    id = Integer.parseInt(idParam);
                    Connection conn = DBConnection.getConnection();
                    PreparedStatement ps = conn.prepareStatement("SELECT * FROM eventos WHERE id = ?");
                    ps.setInt(1, id);
                    ResultSet rs = ps.executeQuery();

                    if (rs.next()) {
                        
                        nombre = rs.getString("nombre");
                        descripcion = rs.getString("descripcion");
                        fecha = rs.getString("fecha");
                        foto = rs.getString("foto");
                        ubicacion = rs.getString("ubicacion");
                        entradasDisponibles = rs.getInt("entradas_disponibles");
                    } else {
            %>
            <div class="alert alert-warning text-center">
                No se encontró ningún evento con el ID proporcionado.
            </div>
            <%
                }
            } catch (NumberFormatException e) {
            %>
            <div class="alert alert-danger text-center">
                El ID proporcionado no es válido.
            </div>
            <%
            } catch (Exception e) {
            %>
            <div class="alert alert-danger text-center">
                Error al cargar el evento: <%= e.getMessage()%>
            </div>
            <%
                }
                if (!nombre.isEmpty()) { 
%>

           
            <form action="procesarEditarEvento.jsp" method="post">
                <input type="hidden" name="id" value="<%= id%>">
                <div class="mb-3">
                    <label for="nombre" class="form-label">Nombre del Evento</label>
                    <input type="text" name="nombre" id="nombre" class="form-control" value="<%= nombre%>" required>
                </div>
                <div class="mb-3">
                    <label for="descripcion" class="form-label">Descripción</label>
                    <textarea name="descripcion" id="descripcion" class="form-control" required><%= descripcion%></textarea>
                </div>
                <div class="mb-3">
                    <label for="fecha" class="form-label">Fecha</label>
                    <input type="datetime-local" name="fecha" id="fecha" class="form-control" value="<%= fecha.replace(" ", "T")%>" required>
                </div>
                <div class="mb-3">
                    <label for="foto" class="form-label">URL de la Foto</label>
                    <input type="url" name="foto" id="foto" class="form-control" value="<%= foto%>">
                </div>
                <div class="mb-3">
                    <label for="ubicacion" class="form-label">Ubicación</label>
                    <input type="text" name="ubicacion" id="ubicacion" class="form-control" value="<%= ubicacion%>" required>
                </div>
                <div class="mb-3">
                    <label for="entradas_disponibles" class="form-label">Entradas Disponibles</label>
                    <input type="number" name="entradas_disponibles" id="entradas_disponibles" class="form-control" min="1" value="<%= entradasDisponibles%>" required>
                </div>
                <button type="submit" class="btn btn-success w-100">Guardar Cambios</button>
            </form>

            <%
                    }
                }
            %>
        </div>
    </body>
</html>







