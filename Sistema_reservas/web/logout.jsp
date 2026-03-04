<%-- 
    Document   : logout
    Created on : 6 dic 2024, 3:55:03 p. m.
    Author     : HP EliteBook 840 G6
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="javax.servlet.http.*" %>
<%
   

    if (session != null) {
        session.invalidate(); 
    }

   
    out.println("<script>alert('Sesión cerrada con éxito');</script>");

    
    response.sendRedirect("login.jsp");
%>


