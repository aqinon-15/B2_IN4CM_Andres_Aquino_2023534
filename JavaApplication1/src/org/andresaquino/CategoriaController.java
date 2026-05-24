package org.andresaquino.controller;
 
import org.andresaquino.model.dao.CategoriaDAO;
import org.andresaquino.model.dao.CategoriaDAOImpl;
import org.andresaquino.model.Categoria;
import org.andresaquino.view.CategoriaView;
import java.util.List;
 
public class CategoriaController {
    private final CategoriaView vista;
    private final CategoriaDAO dao;
 
    public CategoriaController(CategoriaView vista) {
        this.vista = vista;
        this.dao = new CategoriaDAOImpl();
    }
    public void iniciar(){
        int opcion;
        do {
            opcion = vista.mostrarMenu();
            switch (opcion){
                case 2 -> listar();
                case 6 -> System.out.println("Si hay");
                default -> System.out.println("No hay");
            }
        }while (opcion != 6);
    }
    private void listar() {
        List<Categoria> lista = dao.listar();
    if (lista.isEmpty()){
        vista.mostrarMensaje("NO HAY CATEGORIAS");
    } else {
            vista.mostrarTodos (lista);
            }
    }
 
    
}