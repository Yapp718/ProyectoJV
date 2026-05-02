/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Objetos;

/**
 *
 * @author YAPP
 */
public class Vehiculo {
     private int idVehiculo;
     private String placa;
     private String marca;
     private String modelo;
     private String cedulaCliente;

    public Vehiculo(int idVehiculo, String placa, String marca, String modelo, String cedulaCliente) {
        this.idVehiculo = idVehiculo;
        this.placa = placa;
        this.marca = marca;
        this.modelo = modelo;
        this.cedulaCliente = cedulaCliente;
    }

    public int getIdVehiculo() {
        return idVehiculo;
    }

    public String getPlaca() {
        return placa;
    }

    public String getMarca() {
        return marca;
    }

    public String getModelo() {
        return modelo;
    }

    public String getCedulaCliente() {
        return cedulaCliente;
    }
     
     
}
