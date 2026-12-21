import java.io.*;

public class textfiles {
    private static final String[] badWords = {"dog", "monkey", "donkey"};

    public static void main(String[] args) {
        String filePath = args.length > 0 ? args[0] : "god.txt";
        if (isFileSafe(filePath)) {
            readFile(filePath);
        } else {
            System.out.println("The file contains prohibited words and cannot be read.");
        }
    }

    private static boolean isFileSafe(String filePath) {
        try (BufferedReader reader = new BufferedReader(new FileReader(filePath))) {
            String line;
            while ((line = reader.readLine()) != null) {
                for (String badWord : badWords) {
                    if (line.toLowerCase().contains(badWord.toLowerCase())) {
                        return false;
                    }
                }
            }
            return true;
        } catch (IOException e) {
            System.out.println("Error reading the file: " + e.getMessage());
            return false;
        }
    }

    private static void readFile(String filePath) {
        try (BufferedReader reader = new BufferedReader(new FileReader(filePath))) {
            String line;
            while ((line = reader.readLine()) != null) {
                System.out.println(line);
            }
        } catch (IOException e) {
            System.out.println("Error reading the file: " + e.getMessage());
        }
    }
}
