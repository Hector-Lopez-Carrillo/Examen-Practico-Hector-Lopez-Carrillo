package contadorvocalesconsonantesjava;
import java.util.Scanner;
public class ContadorVocalesConsonantesJava {

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int vocales = 0, consonantes = 0;

        System.out.print("Introduce una cadena: ");
        String cadena = sc.nextLine();

        for (char c : cadena.toCharArray()) {
            if (Character.isLetter(c)) {
                char lower = Character.toLowerCase(c);
                if ("aeiou".indexOf(lower) != -1)
                    vocales++;
                else
                    consonantes++;
            }
        }
        System.out.println("Vocales: " + vocales);
        System.out.println("Consonantes: " + consonantes);
        sc.close();
    }}
