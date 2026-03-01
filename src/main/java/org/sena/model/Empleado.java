package org.sena.model;

public class Empleado {
    private String codigo, nombres, apellidos, direccion, telefono, fn, sangre;

    public Empleado(String codigo, String nombres, String apellidos, String direccion,
                    String telefono, String fn, String sangre) {
        this.codigo = codigo;
        this.nombres = nombres;
        this.apellidos = apellidos;
        this.direccion = direccion;
        this.telefono = telefono;
        this.fn = fn;
        this.sangre = sangre;
    }

    public String getCodigo() { return codigo; }
    public String getNombres() { return nombres; }
    public String getApellidos() { return apellidos; }
    public String getDireccion() { return direccion; }
    public String getTelefono() { return telefono; }
    public String getFn() { return fn; }
    public String getSangre() { return sangre; }
}