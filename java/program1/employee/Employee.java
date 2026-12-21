package employee;

public class Employee {
    private int empNumber;
    private double basicPay;

    // Constructor to initialize employee number
    public Employee(int empNumber) {
        this.empNumber = empNumber;
    }

    // Set basic pay
    public void setBasicPay(double pay) {
        this.basicPay = pay;
    }

    // Method to display employee details
    public void displayEmployeeDetails() {
        System.out.println("Employee Number: " + empNumber);
        System.out.println("Basic Pay: " + basicPay);
    }
}
