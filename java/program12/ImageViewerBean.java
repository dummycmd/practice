import javax.swing.*;
import java.awt.*;
import java.awt.image.BufferedImage;
import java.io.File;
import java.io.IOException;
import java.io.Serializable;
import javax.imageio.ImageIO;

public class ImageViewerBean implements Serializable {
    private static final long serialVersionUID = 1L;
    private transient BufferedImage image;

    public ImageViewerBean() {
    }

    public BufferedImage getImage() {
        return image;
    }

    public void setImage(BufferedImage image) {
        this.image = image;
    }

    public void loadImage(String filePath) {
        try {
            image = ImageIO.read(new File(filePath));
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void displayImage() {
        if (image != null) {
            SwingUtilities.invokeLater(() -> {
                JFrame frame = new JFrame("Image Viewer");
                frame.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
                frame.setSize(600, 600);
                frame.add(new JPanel() {
                    @Override
                    protected void paintComponent(Graphics g) {
                        super.paintComponent(g);
                        g.drawImage(image, 0, 0, null);
                    }
                });
                frame.setVisible(true);
            });
        } else {
            System.out.println("No image loaded.");
        }
    }

    public static void main(String[] args) {
        ImageViewerBean viewer = new ImageViewerBean();
        String path = args.length > 0 ? args[0] : "Newyork.png";
        viewer.loadImage(path);
        viewer.displayImage();
    }
}
