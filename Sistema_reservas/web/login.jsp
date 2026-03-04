<%-- 
    Document   : login
    Created on : 5 dic 2024, 5:40:54 p. m.
    Author     : HP EliteBook 840 G6
--%>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page language="java" import="inicio.DBConnection" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page import="java.io.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.*" %>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Iniciar Sesión</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            body {
                background: linear-gradient(135deg, #a29bfe, #6c5ce7);
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }
            .login-container {
                max-width: 400px;
                margin: 5% auto;
                padding: 20px;
                background-color: #ffffff;
                border-radius: 15px;
                box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
                animation: slideUp 0.5s ease-out;
            }
            .login-header {
                text-align: center;
                margin-bottom: 20px;
            }
            .login-header h2 {
                color: #6c5ce7;
            }
            .login-header p {
                color: #636e72;
            }
            .login-footer {
                text-align: center;
                margin-top: 15px;
            }
            .login-footer a {
                text-decoration: none;
                font-weight: 500;
                color: #6c5ce7;
            }
            .login-footer a:hover {
                text-decoration: underline;
            }
            .btn-primary {
                background-color: #6c5ce7;
                border: none;
                border-radius: 50px;
                padding: 10px 15px;
                width: 100%;
                transition: background-color 0.3s, transform 0.2s;
            }
            .btn-primary:hover {
                background-color: #5a4db1;
                transform: translateY(-2px);
            }
            .form-control {
                border-radius: 8px;
                box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.1);
            }
            @keyframes slideUp {
                from {
                    opacity: 0;
                    transform: translateY(20px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="login-container">
                <div class="login-header">
                    <h2>Inicia Sesión</h2>
                    <p>Accede a tu cuenta para comenzar</p>
                </div>
                <form action="procesarLogin.jsp" method="post">
                    <div class="mb-3">
                        <label for="email" class="form-label">Correo Electrónico</label>
                        <input type="email" name="email" class="form-control" id="email" placeholder="ejemplo@correo.com" required>
                    </div>
                    <div class="mb-3">
                        <label for="password" class="form-label">Contraseña</label>
                        <input type="password" name="password" class="form-control" id="password" placeholder="••••••••" required>
                    </div>
                    <button type="submit" class="btn btn-primary">Iniciar Sesión</button>
                </form>
                <div class="login-footer">
                    <p class="mb-1">¿No tienes cuenta?</p>
                    <a href="registro.jsp">Regístrate aquí</a>
                </div>
            </div>
        </div>
    </body>
</html>
















