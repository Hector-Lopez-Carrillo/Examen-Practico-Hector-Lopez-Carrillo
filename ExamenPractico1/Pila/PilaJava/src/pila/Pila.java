package pila;
import java.util.Scanner;
public class Pila {
    static final int MAX = 100;
    static int[] stack = new int[MAX];
    static int top = -1;

    static void push(int x) {
        if (top >= MAX - 1)
            System.out.println("Pila llena");
        else
            stack[++top] = x;
        }
    static void pop() {
        if (top < 0)
            System.out.println("Pila vacia");
        else
            System.out.println("Elemento eliminado: " + stack[top--]);
    }
    static void mostrar() {
        if (top < 0)
            System.out.println("Pila vacia");
        else {
            System.out.println("Contenido de la pila:");
            for (int i = top; i >= 0; i--)
                System.out.println(stack[i]);
        }
    }
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int opcion, valor;
        do {
            System.out.println("MENU:\n1. Push\n2. Pop\n3. Mostrar\n4. Salir");
            opcion = sc.nextInt();
            switch (opcion) {
                case 1:
                    System.out.print("Ingrese valor: ");
                    valor = sc.nextInt();
                    push(valor);
                    break;
                case 2:
                    pop();
                    break;
                case 3:
                    mostrar();
                    break;
            }
        } while (opcion != 4);
        sc.close();
    }}


