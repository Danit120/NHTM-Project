
package com.mycompany.nhtm_project;

import java.sql.Connection;
import java.sql.DriverManager;
import javax.swing.JOptionPane;

public class Conexion {
    // Datos de tu conexión
    private static final String URL = "jdbc:mysql://localhost:3307/nhtm_db?serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASS = "Daniliso456."; // <--- ESCRIBE AQUÍ TU CONTRASEÑA

    public static Connection conectar() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(URL, USER, PASS);
        } catch (Exception e) {
            JOptionPane.showMessageDialog(null, "Error de conexión: " + e.getMessage());
        }
        return con;
    }
}