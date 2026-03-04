<%-- 
    Document   : procesarAgregarEvento
    Created on : 6 dic 2024, 12:53:20 p. m.
    Author     : HP EliteBook 840 G6
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, inicio.DBConnection" %>

<%
    String nombre = request.getParameter("nombre");
    String descripcion = request.getParameter("descripcion");
    String fecha = request.getParameter("fecha");
    String foto = request.getParameter("foto");
    String ubicacion = request.getParameter("ubicacion");
    int entradasDisponibles = Integer.parseInt(request.getParameter("entradas_disponibles"));

    try {
        Connection conn = DBConnection.getConnection();
        PreparedStatement ps = conn.prepareStatement("INSERT INTO eventos (nombre, descripcion, fecha, foto, ubicacion, entradas_disponibles) VALUES (?, ?, ?, ?, ?, ?)");
        ps.setString(1, nombre);
        ps.setString(2, descripcion);
        ps.setString(3, fecha);
        ps.setString(4, foto);
        ps.setString(5, ubicacion);
        ps.setInt(6, entradasDisponibles);
        ps.executeUpdate();

        response.sendRedirect("eventos.jsp");
    } catch (Exception e) {
        out.print("Error al agregar el evento: " + e.getMessage());
    }
%>


