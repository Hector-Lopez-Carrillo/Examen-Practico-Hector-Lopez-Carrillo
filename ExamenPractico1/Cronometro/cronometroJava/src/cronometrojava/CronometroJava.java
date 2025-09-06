package cronometrojava;
import java.io.IOException;
public class CronometroJava {

    public static void main(String[] args) throws InterruptedException, IOException {
        int h = 0, m = 0, s = 0;
        System.out.println("Presiona 'q' y Enter para detener el cronometro.");
        Thread inputThread = new Thread(() -> {
            try {
                while (true) {
                    int key = System.in.read();
                    if (key == 'q' || key == 'Q') {
                        System.exit(0);
                    }}
            } catch (IOException e) {
                e.printStackTrace();
            }
        });
        inputThread.setDaemon(true);
        inputThread.start();
        while (true) {
            System.out.printf("\r%02d:%02d:%02d", h, m, s);
            Thread.sleep(1000);
            s++;
            if (s == 60) { s = 0; m++; }
            if (m == 60) { m = 0; h++; }
        }}}
