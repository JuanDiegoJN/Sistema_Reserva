<%-- 
    Document   : procesarRegistro
    Created on : 5 dic 2024, 6:36:02 p. m.
    Author     : HP EliteBook 840 G6
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page language="java" import="inicio.DBConnection" %>
<%@ page import="java.sql.*" %>

<%
    String nombre = request.getParameter("nombre");
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    Connection conn = null;
    PreparedStatement stmt = null;

    try {
        conn = DBConnection.getConnection();

        
        String sql = "INSERT INTO usuarios (nombre, email, contraseña) VALUES (?, ?, ?)";
        stmt = conn.prepareStatement(sql);
        stmt.setString(1, nombre);
        stmt.setString(2, email);
        stmt.setString(3, password);

        int rowsInserted = stmt.executeUpdate();

        if (rowsInserted > 0) {
            session.setAttribute("registroExitoso", "Registro exitoso. ¡Ahora puedes iniciar sesión!");
            response.sendRedirect("login.jsp");
        } else {
            session.setAttribute("errorRegistro", "Error al registrarte. Inténtalo de nuevo.");
            response.sendRedirect("registro.jsp");
        }
    } catch (SQLIntegrityConstraintViolationException e) {
        
        session.setAttribute("errorRegistro", "El correo ya está registrado. Usa otro correo.");
        response.sendRedirect("registro.jsp");
    } catch (Exception e) {
        e.printStackTrace();
        session.setAttribute("errorRegistro", "Hubo un problema al registrar. Inténtalo de nuevo.");
        response.sendRedirect("registro.jsp");
    } finally {
        if (stmt != null) {
            stmt.close();
        }
        if (conn != null) {
            conn.close();
        }
    }
%>

