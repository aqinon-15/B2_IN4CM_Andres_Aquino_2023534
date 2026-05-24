/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package org.andresaquino.view;

// 1. Importar herramientas nativas de Java
import java.util.Scanner;
import java.util.List;

// 2. Importar tu modelo de Categoria desde su paquete correspondiente
// (Ajusta "org.andresaquino.model" si tu paquete de modelos se llama diferente)
import org.andresaquino.model.Categoria;

/**
 *
 * @author andre
 */
public class CategoriaView {
    private final Scanner leer = new Scanner(System.in);
    public int mostrarMenu(){
        
            System.out.println("\n_-_-_GESTION CATEGORIAS_-_-_");
            System.out.println("1. Registrar nueva categoria");
            System.out.println("2. Listar todas las categorias");
            System.out.println("3. Buscar una categoria por ID");
            System.out.println("4. Actualizar una categoria");
            System.out.println("5. Eliminar una categoria");
            System.out.println("6. Regresar al menu principal");
            System.out.println("Seleccione una opcion:  ");
            return Integer.parseInt(leer.nextLine());
    }

    public String solicitarNombre(){
        System.out.println("Ingrese el nombre de la categoria:");
        return leer.nextLine();         
    }
    
    public int solicitarID(){
        System.out.println("Ingrese el ID de la categoria");
        return Integer.parseInt(leer.next());
    }
    
    // List = Vector de objetos        
    public void mostrarTodos (List<Categoria> categorias){
        System.out.println("\n LISTA DE CATEGORIAS");
        for (Categoria cat : categorias) {
            System.out.println(
                    cat.getIdCategoria()+ "  " + cat.getNombreCategoria()+ "\n");
        }
    }
    public void mostrarCategoria(Categoria categoria){
        System.out.println("\nDETALLE CATEGORIA");
        System.out.println("ID:  "+  categoria.getIdCategoria() );
        System.out.println("NOMBRE:  "+ categoria.getNombreCategoria());
    }

    public void mostrarMensaje(String mensaje){
        System.out.println(mensaje);
    }
}
