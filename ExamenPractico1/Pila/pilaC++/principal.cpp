#include <iostream>
using namespace std;

const int MAX = 100;
int stackArr[MAX];
int top = -1;

void push(int x) {
    if (top >= MAX - 1)
        cout << "Pila llena\n";
    else
        stackArr[++top] = x;
}

void pop() {
    if (top < 0)
        cout << "Pila vacia\n";
    else
        cout << "Elemento eliminado: " << stackArr[top--] << "\n";
}

void mostrar() {
    if (top < 0)
        cout << "Pila vacia\n";
    else {
        cout << "Contenido de la pila:\n";
        for (int i = top; i >= 0; i--)
            cout << stackArr[i] << "\n";
    }
}

int main() {
    int opcion, valor;
    do {
        cout << "MENU:\n1. Push\n2. Pop\n3. Mostrar\n4. Salir\n";
        cin >> opcion;
        switch (opcion) {
            case 1:
                cout << "Ingrese valor: ";
                cin >> valor;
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
    return 0;
}