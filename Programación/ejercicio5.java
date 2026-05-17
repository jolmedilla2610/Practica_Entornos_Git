
package ejercicioscasa;

import java.util.Scanner;

public class ejercicio5 {
    public static void main(String[] args) {
        Scanner teclado=new Scanner(System.in);
        double ancho, largo, area, perimetro;
        
        System.out.println("AREA Y PERIMETRO DE UN RECTANGULO");
        System.out.println("Introduzca el ancho del rectangulo: ");
        ancho=teclado.nextDouble();
        System.out.println("Introduzca el largo del rectangulo: ");
        largo=teclado.nextDouble();
        
        area=ancho*largo;
        perimetro=(ancho*ancho)+(largo*largo);
        
        System.out.println("El area de este rectangulo es "+area+" metros cuadrados");
        System.out.println("El perimetro de este rectangulo es "+perimetro+" metros");
    }
}
