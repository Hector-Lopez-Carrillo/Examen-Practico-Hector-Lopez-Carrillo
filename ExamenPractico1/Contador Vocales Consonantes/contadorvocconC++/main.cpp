#include <iostream>
#include <string>
#include <cctype>
using namespace std;

int main() {
    string cadena;
    int vocales = 0, consonantes = 0;

    cout << "Introduce una cadena: ";
    getline(cin, cadena);

    for (char c : cadena) {
        if (isalpha(c)) {
            char lower = tolower(c);
            if (lower == 'a' || lower == 'e' || lower == 'i' || lower == 'o' || lower == 'u')
                vocales++;
            else
                consonantes++;
        }
    }

    cout << "Vocales: " << vocales << endl;
    cout << "Consonantes: " << consonantes << endl;
    return 0;
}
