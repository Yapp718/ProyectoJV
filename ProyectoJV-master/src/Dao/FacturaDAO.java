/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Dao;
import Objetos.DetalleFactura;
import Objetos.Factura;
import java.sql.*;
import conexion.InfoConexion;
/**
 *
 * @author YAPP
 */
public class FacturaDAO {
    public int guardarFactura(Factura f) {
        int idGenerado = 0;

        try {
            Connection con = InfoConexion.conectar();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO factura(fecha, cedula_cliente, total) VALUES (?,?,?)",
                Statement.RETURN_GENERATED_KEYS
            );

            ps.setDate(1, new java.sql.Date(f.getFecha().getTime()));
            ps.setString(2, f.getCedulaCliente());
            ps.setDouble(3, f.getTotal());

            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                idGenerado = rs.getInt(1);
            }

        } catch (Exception e) {
            System.out.println("Error: " + e);
        }

        return idGenerado;
    }

    public void guardarDetalle(int idFactura, DetalleFactura d) {
        try {
            Connection con = InfoConexion.conectar();

            CallableStatement cs = con.prepareCall("{CALL g_detalle_factura(?,?,?,?)}");

            cs.setInt(1, idFactura);
            cs.setInt(2, d.getIdProducto());
            cs.setInt(3, d.getCantidad());
            cs.setDouble(4, d.getSubtotal());

            cs.execute();

        } catch (Exception e) {
            System.out.println("Error: " + e);
        }
    }
}
