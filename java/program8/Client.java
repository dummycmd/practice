import java.io.*;
import java.net.*;

public class Client {
    public static void main(String[] args) {
        try (Socket socket = new Socket("localhost", 1234);
             BufferedReader userInput = new BufferedReader(new InputStreamReader(System.in));
             PrintWriter output = new PrintWriter(socket.getOutputStream(), true);
             BufferedReader input = new BufferedReader(new InputStreamReader(socket.getInputStream()))) {

            String messageToServer;
            while (true) {
                System.out.print("Enter message to send to server: ");
                messageToServer = userInput.readLine();
                if (messageToServer == null) {
                    break;
                }

                output.println(messageToServer);
                String responseFromServer = input.readLine();
                System.out.println("Response from server: " + responseFromServer);

                if (messageToServer.equalsIgnoreCase("exit")) {
                    break;
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}
