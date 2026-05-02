/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Dao;
import Objetos.Producto;
import java.sql.*;
import java.util.ArrayList;
import conexion.InfoConexion;
/**
 *
 * @author YAPP
 */
public class ProductoDAO {
    
    public ArrayList<Producto> listar() {
        ArrayList<Producto> lista = new ArrayList<>();

        try {
            Connection con = InfoConexion.conectar();
            CallableStatement cs = con.prepareCall("{CALL g_producto_listar()}");
            ResultSet rs = cs.executeQuery();

            while (rs.next()) {
                lista.add(new Producto(
                    rs.getInt("id"),
                    rs.getString("descripcion"),
                    rs.getDouble("precio"),
                    rs.getInt("stock")
                ));
            }
        } catch (Exception e) {
            System.out.println("Error: " + e);
        }

        return lista;
    }
}
