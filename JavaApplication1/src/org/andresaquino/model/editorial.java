/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package org.andresaquino.model;

/**
 *
 * @author andre
 */
public class editorial {
    //nit, nombre, telefono, direccion
    private String nombreEditorial;
    private String nit;
    private String telefonoEditorial;
    private String direccionEditorial;

    public editorial() {
    }

    public editorial(String nombreEditorial, String nit, String telefonoEditorial, String direccionEditorial) {
        this.nombreEditorial = nombreEditorial;
        this.nit = nit;
        this.telefonoEditorial = telefonoEditorial;
        this.direccionEditorial = direccionEditorial;
    }

    public String getNombreEditorial() {
        return nombreEditorial;
    }

    public String getNit() {
        return nit;
    }

    public String getTelefonoEditorial() {
        return telefonoEditorial;
    }

    public String getDireccionEditorial() {
        return direccionEditorial;
    }

}
