
package com.mycompany.nhtm_project;

import java.sql.Connection;
import java.sql.DriverManager;
import javax.swing.JOptionPane;

public class Conexion {
    // Datos de la conexión
    private static final String URL_CONEXION = "jdbc:mysql://localhost:3307/nhtm_db?serverTimezone=UTC";
    private static final String USUARIO_BASE_DATOS = "root";
    private static final String CONTRASENIA_BASE_DATOS = "Daniliso456."; // <--- ESCRIBE AQUÍ TU CONTRASEÑA

    public static Connection conectar() {
        Connection conexion = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conexion = DriverManager.getConnection(URL_CONEXION, USUARIO_BASE_DATOS, CONTRASENIA_BASE_DATOS);
        } catch (Exception errorConexion) {
            JOptionPane.showMessageDialog(null, "Error de conexión: " + errorConexion.getMessage());
        }
        return conexion;
    }
}