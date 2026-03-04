<%-- 
    Document   : eliminarEvento
    Created on : 6 dic 2024, 12:56:33 p. m.
    Author     : HP EliteBook 840 G6
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, inicio.DBConnection" %>
<%@ page import="java.sql.*, java.util.*" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Eliminar Evento</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <div class="container mt-5">
            <h2 class="text-center">Eliminar Evento</h2>
            <form action="procesarEliminarEvento.jsp" method="post">
                <div class="mb-3">
                    <label for="id" class="form-label">ID del Evento</label>
                    <input type="number" name="id" id="id" class="form-control" required>
                </div>
                <button type="submit" class="btn btn-danger w-100">Eliminar Evento</button>
            </form>
        </div>
    </body>
</html>


