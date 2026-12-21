import javax.swing.*;
import java.awt.*;
import java.util.concurrent.TimeUnit;

public class ImageAnimator extends JFrame {
    private JLabel imageLabel;
    private int index = 0;
    private String[] imagePaths;
    private int[] intervals;
    private ImageIcon[] images;

    public ImageAnimator(String[] imagePaths, int[] intervals) {
        this.imagePaths = imagePaths;
        this.intervals = intervals;
        images = new ImageIcon[imagePaths.length];

        for (int i = 0; i < imagePaths.length; i++) {
            images[i] = new ImageIcon(imagePaths[i]);
        }

        setTitle("Image Animator");
        setSize(400, 400);
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);

        imageLabel = new JLabel();
        imageLabel.setHorizontalAlignment(JLabel.CENTER);
        imageLabel.setVerticalAlignment(JLabel.CENTER);
        imageLabel.setIcon(images[0]);
        add(imageLabel);

        setLocationRelativeTo(null);
    }

    public void startAnimation() {
        Thread thread = new Thread(() -> {
            while (true) {
                for (int i = 0; i < imagePaths.length; i++) {
                    try {
                        TimeUnit.SECONDS.sleep(intervals[i]);
                        updateImage(i);
                    } catch (InterruptedException e) {
                        Thread.currentThread().interrupt();
                        return;
                    }
                }
            }
        });
        thread.setDaemon(true);
        thread.start();
    }

    public synchronized void updateImage(int index) {
        this.index = index;
        SwingUtilities.invokeLater(() -> imageLabel.setIcon(images[this.index]));
    }

    public static void main(String[] args) {
        // Uses local sample images in this folder (replace with your own images if desired)
        String[] imagePaths = {"frame1.png", "frame2.png", "frame3.png"};
        int[] intervals = {2, 4, 1};

        SwingUtilities.invokeLater(() -> {
            ImageAnimator animator = new ImageAnimator(imagePaths, intervals);
            animator.setVisible(true);
            animator.startAnimation();
        });
    }
}
