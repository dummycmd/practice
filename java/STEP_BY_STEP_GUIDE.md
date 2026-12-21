# Java Programming Lab (Practicals 1–13) — Complete Step-by-Step Guide

All **13** programs from `java_record (1)_merged.pdf` (Bharathiar University MCA Sem I — *Java Programming Lab*) are saved, fixed, and compiled under `D:\practicals-2\java\`.

- **Installed JDK:** **Eclipse Temurin JDK 17 LTS** (`17.0.21.1`) at `C:\Program Files\Eclipse Adoptium\jdk-17.0.21.10002-hotspot\bin\` *(stable LTS — supports lambdas, try-with-resources, Swing/AWT, RMI, JDBC, and single-file `java Foo.java`, without jumping to the newest bleeding-edge release)*.
- **Compile & verify all programs anytime:**
  ```powershell
  powershell -ExecutionPolicy Bypass -File D:\practicals-2\java\compile_and_verify.ps1
  ```

> **Note for terminals opened before JDK install:** Open a **new** PowerShell/CMD window so `java` and `javac` are on `PATH`.

### Folder Layout
```text
D:\practicals-2\java\
├── program1\    # EmployeeMain.java + employee\Employee.java
├── program2\    # Main.java (Shape, Square, Rectangle, AreaCalculator)
├── program3\    # ShapeDrawer.java (Swing GUI with CLI args)
├── program4\    # MouseClick.java (AWT mouse events)
├── program5\    # SimpleCalculator.java (Swing calculator)
├── program6\    # StudentInfo.java + student_marks.txt
├── program7\    # ImageAnimator.java + frame1.png, frame2.png, frame3.png
├── program8\    # Server.java + Client.java
├── program9\    # JdbcExample.java + setup_mysql.sql + libs\
├── program10\   # MyRemote.java, MyRemoteImpl.java, MyRMIServer.java, MyRMIClient.java
├── program11\   # TreeViewer.java (Swing JTree)
├── program12\   # ImageViewerBean.java + Newyork.png
├── program13\   # textfiles.java + god.txt, bad_sample.txt
├── compile_and_verify.ps1
└── STEP_BY_STEP_GUIDE.md
```

---

## Program 1: Employee Details (Packages)
**Folder:** `D:\practicals-2\java\program1\`  
**Files:** `employee\Employee.java`, `EmployeeMain.java`
```powershell
cd D:\practicals-2\java\program1
javac employee\Employee.java EmployeeMain.java
java EmployeeMain
```
- Sample input: Employee Number `12`, Basic Pay `12000`
- Output:
  ```text
  Employee Details:
  Employee Number: 12
  Basic Pay: 12000.0
  ```
- **PDF Fix:** Split the combined listing into `employee\Employee.java` (`package employee;`) and `EmployeeMain.java` so package compilation works cleanly.

---

## Program 2: Polymorphism, Inheritance and Inner Classes
**Folder:** `D:\practicals-2\java\program2\`  
**File:** `Main.java`
```powershell
cd D:\practicals-2\java\program2
javac Main.java
java Main
```
- Output:
  ```text
  Area of Square: 25
  Area of Rectangle: 40
  ```
- **PDF Fix:** Added the missing closing brace `}` after `Square(int side) { this.side = side;`.

---

## Program 3: Shape Drawer (Swing GUI + Command-Line Args)
**Folder:** `D:\practicals-2\java\program3\`  
**File:** `ShapeDrawer.java`
```powershell
cd D:\practicals-2\java\program3
javac ShapeDrawer.java
java ShapeDrawer 500 400 100 100
```
- Arguments: `<width> <height> <x_position> <y_position>`.
- Use the **Shapes** menu (`Circle`, `Rectangle`, `Oval`, `Triangle`, `Line`, `Polygon`) and **Colors** menu (`Red`, `Green`, `Blue`).

---

## Program 4: Mouse Events (AWT)
**Folder:** `D:\practicals-2\java\program4\`  
**File:** `MouseClick.java`
```powershell
cd D:\practicals-2\java\program4
javac MouseClick.java
java MouseClick
```
- Click **`Click me`** to toggle the label between `"Welcome"` and `"You have clicked the button"`. Close the window (`X`) to exit.

---

## Program 5: Simple Calculator (Swing)
**Folder:** `D:\practicals-2\java\program5\`  
**File:** `SimpleCalculator.java`
```powershell
cd D:\practicals-2\java\program5
javac SimpleCalculator.java
java SimpleCalculator
```
- Supports `+`, `-`, `*`, `/`, `C` (clear), and `=`. Division by zero displays `NaN`.
- **PDF Fix:** Added empty-input / null-operator guards so pressing `=` or an operator on an empty screen doesn't throw `NumberFormatException`.

---

## Program 6: Student Information in Text File (File I/O)
**Folder:** `D:\practicals-2\java\program6\`  
**File:** `StudentInfo.java`
```powershell
cd D:\practicals-2\java\program6
javac StudentInfo.java
java StudentInfo
```
- Prompts for Name, Age, Java marks, RDBMS marks, OS marks; saves to `student_marks.txt` and reads it back.
- **PDF Fix:** Closed both `Scanner` and `BufferedReader` properly with `try-with-resources`.

---

## Program 7: Image Animator Using Thread Concept
**Folder:** `D:\practicals-2\java\program7\`  
**Files:** `ImageAnimator.java`, `frame1.png`, `frame2.png`, `frame3.png`
```powershell
cd D:\practicals-2\java\program7
javac ImageAnimator.java
java ImageAnimator
```
- Cycles through the 3 images with intervals `2s`, `4s`, and `1s` on a background daemon thread.
- **PDF Fix:** Replaced the hardcoded `"Z:\\package1\\parrot.jfif"` path with local sample images (`frame1.png`, `frame2.png`, `frame3.png`) and updated `JLabel` safely via `SwingUtilities.invokeLater`.

---

## Program 8: Socket Programming (Client / Server)
**Folder:** `D:\practicals-2\java\program8\`  
**Files:** `Server.java`, `Client.java`

Open **two** terminals:
- **Terminal 1 (start first):**
  ```powershell
  cd D:\practicals-2\java\program8
  javac Server.java Client.java
  java Server
  ```
- **Terminal 2:**
  ```powershell
  cd D:\practicals-2\java\program8
  java Client
  ```
- Type messages (e.g., `Hello server :)`). Type `exit` to close both cleanly.

---

## Program 9: JDBC Concept (MySQL)
**Folder:** `D:\practicals-2\java\program9\`  
**Files:** `JdbcExample.java`, `setup_mysql.sql`, `libs\`

> **Status:** `JdbcExample.java` **compiles cleanly** on JDK 17. To **execute** it against a database, you need:
> 1. **MySQL Server** (not currently installed on this PC) — e.g. `winget install Oracle.MySQL` or XAMPP.
> 2. **MySQL Connector/J JAR** (e.g. `mysql-connector-j-9.x.x.jar` placed inside `D:\practicals-2\java\program9\libs\`).
> 3. Run `setup_mysql.sql` in MySQL to create `testdb` and the `users` table with 3 rows (and ensure root password matches `"admin"` in `JdbcExample.java`, or update `password` there).

Then compile & run:
```powershell
cd D:\practicals-2\java\program9
javac JdbcExample.java
java -cp ".;libs\mysql-connector-j-9.2.0.jar" JdbcExample
```

---

## Program 10: Remote Method Invocation (RMI)
**Folder:** `D:\practicals-2\java\program10\`  
**Files:** `MyRemote.java`, `MyRemoteImpl.java`, `MyRMIServer.java`, `MyRMIClient.java`

Open **two** terminals:
- **Terminal 1 (start first):**
  ```powershell
  cd D:\practicals-2\java\program10
  javac MyRemote.java MyRemoteImpl.java MyRMIServer.java MyRMIClient.java
  java MyRMIServer
  ```
  Prints: `RMI Server is ready...`
- **Terminal 2:**
  ```powershell
  cd D:\practicals-2\java\program10
  java MyRMIClient
  ```
  Prints: `Response from server: Hello from the RMI server!`

### PDF Fixes Applied (3 Syntax Bugs)
1. `MyRemoteImpl.java` — fixed `@Overridepublic` → `@Override public`.
2. `MyRMIClient.java` — fixed `"Client exception:"+.getMessage()` → `"Client exception: " + e.getMessage()`.
3. `MyRMIServer.java` — removed stray `.` in `main(String[] args) {.`.

---

## Program 11: Tree Viewer (Swing JTree)
**Folder:** `D:\practicals-2\java\program11\`  
**File:** `TreeViewer.java`
```powershell
cd D:\practicals-2\java\program11
javac TreeViewer.java
java TreeViewer
```
- Displays expandable tree: `Root` → `Child 1` (`Sub Child 1`, `Sub Child 2`), `Child 2`, `Child 3`.
- **PDF Fix:** Repaired line-broken import `DefaultMutableTreeNo / de;`.

---

## Program 12: Java Bean to View an Image
**Folder:** `D:\practicals-2\java\program12\`  
**Files:** `ImageViewerBean.java`, `Newyork.png`
```powershell
cd D:\practicals-2\java\program12
javac ImageViewerBean.java
java ImageViewerBean
```
- You can also pass a custom image path: `java ImageViewerBean path\to\image.png`.
- **Enhancement:** Added `implements Serializable`, no-arg constructor, and getter/setter (`getImage`/`setImage`) to follow JavaBean conventions, plus local sample `Newyork.png`.

---

## Program 13: Text Files Containing Bad Words
**Folder:** `D:\practicals-2\java\program13\`  
**Files:** `textfiles.java`, `god.txt`, `bad_sample.txt`
```powershell
cd D:\practicals-2\java\program13
javac textfiles.java
java textfiles                  # reads god.txt -> "I like Animals"
java textfiles bad_sample.txt   # blocked -> "The file contains prohibited words and cannot be read."
```
- Prohibited words list: `{"dog", "monkey", "donkey"}` (case-insensitive check).
