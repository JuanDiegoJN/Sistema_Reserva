<%-- 
    Document   : bienvenida
    Created on : 6 dic 2024, 12:23:48 p. m.
    Author     : HP EliteBook 840 G6
--%>

<%@ page import=" java.util.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page language="java" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page import="java.io.*" %>

<%

    if (session == null || session.getAttribute("usuario") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String usuario = (String) session.getAttribute("usuario");
    Boolean esAdmin = (Boolean) session.getAttribute("esAdmin");
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Bienvenida</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body class="bg-light">
        <div class="container mt-5">
            <h1 class="text-center">Bienvenido, <%= usuario%>!</h1>
            <p class="text-center">Has iniciado sesión correctamente.</p>
            <div class="text-center mt-4">
                <a href="eventos.jsp" class="btn btn-primary">Ir a Eventos</a>
            </div>
            <div class="text-center mt-3">
                <a href="logout.jsp" class="btn btn-danger">Cerrar sesión</a>
            </div>
        </div>
    </body>
</html>



