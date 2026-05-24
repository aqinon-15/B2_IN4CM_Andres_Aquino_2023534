/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package org.andresaquino.model.dao;
 
import java.util.List;
import org.andresaquino.model.Categoria;

/**
 *
 * @author andre
 */
public interface CategoriaDAO {
    // CRUD
    boolean insertar(Categoria categoria);
    List<Categoria> listar();
    Categoria buscar(int id);
    boolean actualizar(Categoria categoria);
    boolean eliminar(int id);
}