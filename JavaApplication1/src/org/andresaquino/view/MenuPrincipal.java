/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package org.andresaquino.view;
import java.util.Scanner;
import org.andresaquino.view.CategoriaView; 
import org.andresaquino.controller.CategoriaController;
/**
 *
 * @author andre
 */
public class MenuPrincipal {
    //herramienta scanner
    private final Scanner leer = new Scanner(System.in);
    
    public void iniciarSistema(){
        int opcion;
        do{ 
            System.out.println("-------------------------");
            System.out.println(" SISTEMA CENTRAL LIBRERIA");
            System.out.println("-------------------------");
            System.out.println("1. Entrar a CATEGORIAS");
            System.out.println("2. Entrar a EDITORIALES");
            System.out.println("3. Entrar a LIBROS");
            System.out.println("4. SALIR DEL SISTEMA ");
            System.out.println(" Seleccione una opcion: ");
            
            opcion = Integer.parseInt(leer.nextLine());
            
            switch (opcion) {
                case 1 -> {
                    //instanciar vista CATEGORIA
                    CategoriaView vista = new CategoriaView();
                    CategoriaController control = new CategoriaController(vista);
                    control.iniciar();
                }
                case 2 -> //instanciar vista EDITORIALES
                    System.out.println("EDITORIALES");
                case 3 -> //instanciar vista LIBROS
                    System.out.println("LIBROS");
                case 4 -> System.out.println("\n HASTA LA PRÓXIMA");
                default -> System.out.println("no existe esta opción");
            }
        } while (opcion != 4);
    }

}
