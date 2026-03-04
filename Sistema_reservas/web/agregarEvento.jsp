<%-- 
    Document   : agregarEvento
    Created on : 6 dic 2024, 12:52:42 p. m.
    Author     : HP EliteBook 840 G6
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Agregar Evento</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <div class="container mt-5">
            <h2 class="text-center">Agregar Nuevo Evento</h2>
            <form action="procesarAgregarEvento.jsp" method="post">
                <div class="mb-3">
                    <label for="nombre" class="form-label">Nombre del Evento</label>
                    <input type="text" name="nombre" id="nombre" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label for="descripcion" class="form-label">Descripción</label>
                    <textarea name="descripcion" id="descripcion" class="form-control" required></textarea>
                </div>
                <div class="mb-3">
                    <label for="fecha" class="form-label">Fecha</label>
                    <input type="datetime-local" name="fecha" id="fecha" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label for="foto" class="form-label">URL de la Foto</label>
                    <input type="url" name="foto" id="foto" class="form-control">
                </div>
                <div class="mb-3">
                    <label for="ubicacion" class="form-label">Ubicación</label>
                    <input type="text" name="ubicacion" id="ubicacion" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label for="entradas_disponibles" class="form-label">Entradas Disponibles</label>
                    <input type="number" name="entradas_disponibles" id="entradas_disponibles" class="form-control" min="1" required>
                </div>
                <button type="submit" class="btn btn-primary w-100">Agregar Evento</button>
            </form>
        </div>
    </body>
</html>
