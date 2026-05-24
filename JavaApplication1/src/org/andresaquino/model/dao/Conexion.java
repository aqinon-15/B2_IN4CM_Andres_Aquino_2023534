/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package org.andresaquino.model.conexion;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;


public class Conexion {
    //String de conexion 
    //URL
    private static final String URL =
            "jdbc:mysql://localhost:3306/libreriadb_in4cm?serverTimezone=UTC";
    private static final String USER = "in4cm";
    private static final String PASSWORD = "#NdimAM4";

    public static Connection conectar() throws SQLException{
        Connection conexion = null;
        
        try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        
        conexion = DriverManager.getConnection(URL, USER, PASSWORD);
    } catch (ClassNotFoundException e) {
       System.err.print("ERROR: no hay driver");
    }
        return conexion;
        
    }
}

