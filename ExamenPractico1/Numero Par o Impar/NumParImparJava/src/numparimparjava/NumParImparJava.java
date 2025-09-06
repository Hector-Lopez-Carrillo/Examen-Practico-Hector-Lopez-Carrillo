package numparimparjava;
import java.util.Scanner;
public class NumParImparJava {

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Introduce un numero: ");
        int numero = sc.nextInt();

        if (numero % 2 == 0)
            System.out.println("El numero es PAR.");
        else
            System.out.println("El numero es IMPAR.");
        
        sc.close();
    }}
