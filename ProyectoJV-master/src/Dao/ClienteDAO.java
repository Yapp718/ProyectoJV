/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Dao;
import Objetos.Cliente;
import java.sql.*;
import conexion.InfoConexion;
/**
 *
 * @author YAPP
 */
public class ClienteDAO {
     public void guardar(Cliente c) {
        try {
            Connection con = InfoConexion.conectar();
            CallableStatement cs = con.prepareCall("{CALL g_cliente(?, ?, ?, ?)}");

            cs.setString(1, c.getCedula());
            cs.setString(2, c.getNombre());
            cs.setString(3, c.getTelefono());
            cs.setString(4, c.getCorreo());

            cs.execute();
        } catch (Exception e) {
            System.out.println("Error: " + e);
        }
    }
}
