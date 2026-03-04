<%-- 
    Document   : procesarLogin
    Created on : 5 dic 2024, 6:34:55 p. m.
    Author     : HP EliteBook 840 G6
--%>



<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page language="java" import="inicio.DBConnection" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page import="java.io.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>


<%
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    Connection conn = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;

    try {
        conn = DBConnection.getConnection();
        String sql = "SELECT * FROM usuarios WHERE email = ? AND contraseña = ?";
        stmt = conn.prepareStatement(sql);
        stmt.setString(1, email);
        stmt.setString(2, password);
        rs = stmt.executeQuery();

        if (rs.next()) {
           
            session.setAttribute("usuario", rs.getString("nombre"));
            session.setAttribute("usuario_id", rs.getInt("id"));
            session.setAttribute("esAdmin", rs.getBoolean("es_admin"));
            response.sendRedirect("bienvenida.jsp");
        } else {
            
            session.setAttribute("errorLogin", "Credenciales incorrectas. Intenta nuevamente.");
            response.sendRedirect("login.jsp");
        }
    } catch (Exception e) {
        e.printStackTrace();
        out.println("Error al procesar el inicio de sesión: " + e.getMessage());
    } finally {
        if (rs != null) try {
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        if (stmt != null) try {
            stmt.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        if (conn != null) try {
            conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
%>















