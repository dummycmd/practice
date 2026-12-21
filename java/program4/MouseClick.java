import java.awt.*;
import java.awt.event.*;

public class MouseClick {
    Label lbl = new Label("Welcome");

    public static void main(String[] args) {
        new MouseClick();
    }

    public MouseClick() {
        Frame f = new Frame("Checking the Mouse Click");
        Button button = new Button("Click me");

        button.addMouseListener(new MouseAdapter() {
            @Override
            public void mouseClicked(MouseEvent me) {
                lbl.setText(lbl.getText().equals("Welcome")
                        ? "You have clicked the button"
                        : "Welcome");
            }
        });

        f.add(button, BorderLayout.NORTH);
        f.add(lbl, BorderLayout.CENTER);

        f.addWindowListener(new WindowAdapter() {
            @Override
            public void windowClosing(WindowEvent we) {
                System.exit(0);
            }
        });

        f.setSize(400, 400);
        f.setVisible(true);
    }
}
