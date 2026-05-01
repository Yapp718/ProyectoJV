/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Objetos;

import java.util.Date;

/**
 *
 * @author YAPP
 */
public class Factura {
    
    private int idFactura;
    private Date fecha;
    private String cedulaCliente;
    private double total;

    public Factura(Date fecha, String cedulaCliente, double total) {
        this.fecha = fecha;
        this.cedulaCliente = cedulaCliente;
        this.total = total;
    }

    public Date getFecha() {
        return fecha;
    }

    public String getCedulaCliente() {
        return cedulaCliente;
    }

    public double getTotal() {
        return total;
    }
     
}
