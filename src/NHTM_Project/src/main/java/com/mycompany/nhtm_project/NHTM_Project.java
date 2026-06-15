/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 */

package com.mycompany.nhtm_project;
import com.formdev.flatlaf.FlatDarkLaf;
import javax.swing.UIManager;
/**
 *
 * @author danie
 */
public class NHTM_Project {

public static void main(String[] args) {
        
        // 1. Intentar aplicar el tema oscuro ANTES de cargar la ventana
        try {
            UIManager.setLookAndFeel(new FlatDarkLaf());
        } catch (Exception ex) {
            System.err.println("Error al cargar el tema oscuro");
        }

        // 2. Mostrar tu Dashboard
        new Dashboard().setVisible(true);
        if(Conexion.conectar() != null) {
        System.out.println("¡Conectado exitosamente a la base de datos NHTM!");
    }
    }
}
