#include <iostream>
#include <thread>
#include <chrono>
using namespace std;

int main() {
    int h = 0, m = 0, s = 0;
    cout << "Presiona Ctrl+C para detener el cronometro.\n";
    while (true) {
        cout << "\r" << (h < 10 ? "0" : "") << h << ":"
             << (m < 10 ? "0" : "") << m << ":"
             << (s < 10 ? "0" : "") << s << flush;
        this_thread::sleep_for(chrono::seconds(1));
        s++;
        if (s == 60) { s = 0; m++; }
        if (m == 60) { m = 0; h++; }
    }
    return 0;
}