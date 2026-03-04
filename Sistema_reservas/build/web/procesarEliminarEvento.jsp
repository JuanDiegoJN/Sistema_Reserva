<%-- 
    Document   : procesarEliminarEvento
    Created on : 6 dic 2024, 3:20:46 p. m.
    Author     : HP EliteBook 840 G6
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, inicio.DBConnection" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));

    try {
        Connection conn = DBConnection.getConnection();
        PreparedStatement ps = conn.prepareStatement("DELETE FROM eventos WHERE id = ?");
        ps.setInt(1, id);
        ps.executeUpdate();

        response.sendRedirect("eventos.jsp");
    } catch (Exception e) {
        out.print("Error al eliminar el evento: " + e.getMessage());
    }
%>

