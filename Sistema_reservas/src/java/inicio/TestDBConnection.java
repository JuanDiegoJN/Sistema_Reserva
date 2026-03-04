/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package inicio;

import java.sql.Connection;
import java.sql.DriverManager;

public class TestDBConnection {

    public static void main(String[] args) {
        try {
            String url = "jdbc:mysql://localhost:3306/sistema_reservas";
            String usuario = "root";
            String contraseña = "Admin$1234";
            Connection conn = DriverManager.getConnection(url, usuario, contraseña);
            if (conn != null) {
                System.out.println("Conexión exitosa");
                conn.close();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
