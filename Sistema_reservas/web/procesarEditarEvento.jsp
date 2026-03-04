<%-- 
    Document   : procesarEditarEvento
    Created on : 6 dic 2024, 12:56:08 p. m.
    Author     : HP EliteBook 840 G6
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, inicio.DBConnection" %>

<%
    String idParam = request.getParameter("id");
    if (idParam != null && !idParam.isEmpty()) {
        try {
            int id = Integer.parseInt(idParam);
            String nombre = request.getParameter("nombre");
            String descripcion = request.getParameter("descripcion");
            String fecha = request.getParameter("fecha");
            String foto = request.getParameter("foto");
            String ubicacion = request.getParameter("ubicacion");
            int entradasDisponibles = Integer.parseInt(request.getParameter("entradas_disponibles"));

            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement("UPDATE eventos SET nombre = ?, descripcion = ?, fecha = ?, foto = ?, ubicacion = ?, entradas_disponibles = ? WHERE id = ?");
            ps.setString(1, nombre);
            ps.setString(2, descripcion);
            ps.setString(3, fecha);
            ps.setString(4, foto);
            ps.setString(5, ubicacion);
            ps.setInt(6, entradasDisponibles);
            ps.setInt(7, id);

            int filasActualizadas = ps.executeUpdate();
            if (filasActualizadas > 0) {
                response.sendRedirect("eventos.jsp");
            } else {
                out.print("<div class='alert alert-warning'>No se pudo actualizar el evento. Verifique el ID.</div>");
            }
        } catch (Exception e) {
            out.print("<div class='alert alert-danger'>Error al editar el evento: " + e.getMessage() + "</div>");
        }
    } else {
        out.print("<div class='alert alert-danger'>ID del evento no proporcionado.</div>");
    }
%>




