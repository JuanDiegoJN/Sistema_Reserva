<%-- 
    Document   : registro
    Created on : 5 dic 2024, 5:39:47 p. m.
    Author     : HP EliteBook 840 G6
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page language="java" import="java.sql.*" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Registro de Usuario</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            body {
                background: linear-gradient(135deg, #e3f2fd, #81d4fa);
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                color: #333;
            }
            .register-container {
                max-width: 600px;
                margin: 5% auto;
                padding: 20px;
                background-color: #ffffff;
                border-radius: 15px;
                box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
                text-align: center;
                animation: slideUp 0.5s ease-out;
            }
            .register-container h4 {
                color: #0288d1;
                margin-bottom: 20px;
            }
            .btn-primary {
                background-color: #0288d1;
                border-color: #0288d1;
                margin-top: 10px;
            }
            .btn-primary:hover {
                background-color: #0277bd;
                border-color: #0277bd;
            }
            .alert {
                border-radius: 10px;
            }
            @keyframes slideUp {
                0% {
                    transform: translateY(30px);
                    opacity: 0;
                }
                100% {
                    transform: translateY(0);
                    opacity: 1;
                }
            }
        </style>
    </head>
    <body>
        <div class="container register-container">
            <h4>Registrarse</h4>

            
            <%
                String errorRegistro = (String) session.getAttribute("errorRegistro");
                String registroExitoso = (String) session.getAttribute("registroExitoso");

                if (errorRegistro != null) {
            %>
            <div class="alert alert-danger">
                <%= errorRegistro %>
            </div>
            <%
                    session.removeAttribute("errorRegistro");
                }
                if (registroExitoso != null) {
            %>
            <div class="alert alert-success">
                <%= registroExitoso %>
            </div>
            <%
                    session.removeAttribute("registroExitoso");
                }
            %>

           
            <form action="procesarRegistro.jsp" method="post">
                <div class="mb-3">
                    <label for="nombre" class="form-label">Nombre Completo</label>
                    <input type="text" name="nombre" class="form-control" id="nombre" required>
                </div>
                <div class="mb-3">
                    <label for="email" class="form-label">Correo Electrónico</label>
                    <input type="email" name="email" class="form-control" id="email" required>
                </div>
                <div class="mb-3">
                    <label for="password" class="form-label">Contraseña</label>
                    <input type="password" name="password" class="form-control" id="password" required>
                </div>
                <button type="submit" class="btn btn-primary w-100">Registrarse</button>
            </form>
            <div class="mt-3">
                <a href="login.jsp" class="btn btn-link">¿Ya tienes cuenta? Inicia sesión aquí</a>
            </div>
        </div>
    </body>
</html>





