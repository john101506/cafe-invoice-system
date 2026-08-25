import java.sql.SQLException;
import java.util.Scanner;

public class Main {

    static Scanner scanner = new Scanner(System.in);
    static InvoiceService invoiceService = new InvoiceService();
    static VendorService vendorService = new VendorService();
    static PaymentService paymentService = new PaymentService();

    public static void main(String[] args) {
        System.out.println("========================================");
        System.out.println("  Welcome to the Cafe Invoice System   ");
        System.out.println("========================================");

        System.out.print("Enter database password (press Enter if none): ");
        String dbPassword = scanner.nextLine().trim();
        try {
            DatabaseConnection.connect(dbPassword);
        } catch (SQLException e) {
            System.out.println("Could not connect to database: " + e.getMessage());
            return;
        }

        LoginService loginService = new LoginService();
        String email;
        boolean loggedIn = false;

        while (!loggedIn) {
            System.out.println("\nEnter your employee email: ");
            email = scanner.nextLine().trim();
            if (loginService.login(email)) {
                System.out.println("\nWelcome, " + loginService.getEmployeeName() +
                        "! Role: " + loginService.getRoleName());
                loggedIn = true;
                showMenu(loginService);
            } else {
                System.out.println("Email not recognized. Please try again.");
            }
        }

        DatabaseConnection.closeConnection();
        System.out.println("\nGoodbye!");
    }

    static void showMenu(LoginService user) {
        boolean running = true;
        while (running) {
            System.out.println("\n========================================");
            System.out.println("             Main Menu                    ");
            System.out.println("\n========================================");
            System.out.println("Role: " + user.getRoleName());
            System.out.println("----------------------------------------");

            if (user.getRoleID() <= 4) System.out.println("  1. Receive Invoice");
            if (user.getRoleID() <= 3) System.out.println("  2. View Invoice");
            if (user.getRoleID() <= 2) System.out.println("  3. Update Invoice");
            if (user.getRoleID() <= 2) System.out.println("  4. Update Invoice Status");
            if (user.getRoleID() <= 2) System.out.println("  5. View Vendor");
            if (user.getRoleID() <= 2) System.out.println("  6. View Payment");
            if (user.getRoleID() <= 2) System.out.println("  7. Add Payment");
            if (user.getRoleID() == 1) System.out.println("  8. Delete Invoice");
            System.out.println("  0. Logout");
            System.out.println("----------------------------------------");
            System.out.print("Select an option: ");

            String choice = scanner.nextLine().trim();

            switch (choice) {
                case "1": receiveInvoice(user.getEmployeeEmail()); break;
                case "2":
                    if (user.getRoleID() <= 3) viewInvoice(user.getEmployeeEmail());
                    else System.out.println("Permission denied.");
                    break;
                case "3":
                    if (user.getRoleID() <= 2) updateInvoice(user.getEmployeeEmail());
                    else System.out.println("Permission denied.");
                    break;
                case "4":
                    if (user.getRoleID() <= 2) updateInvoiceStatus(user.getEmployeeEmail());
                    else System.out.println("Permission denied.");
                    break;
                case "5":
                    if (user.getRoleID() <= 2) viewVendor(user.getEmployeeEmail());
                    else System.out.println("Permission denied.");
                    break;
                case "6":
                    if (user.getRoleID() <= 2) viewPayment(user.getEmployeeEmail());
                    else System.out.println("Permission denied.");
                    break;
                case "7":
                    if (user.getRoleID() <= 2) addPayment(user.getEmployeeEmail());
                    else System.out.println("Permission denied.");
                    break;
                case "8":
                    if (user.getRoleID() == 1) deleteInvoice(user.getEmployeeEmail());
                    else System.out.println("Permission denied.");
                    break;
                case "0":
                    running = false;
                    break;
                default:
                    System.out.println("Invalid option. Please try again.");
            }
        }
    }

    static void receiveInvoice(String email) {
        System.out.println("\n--- Receive Invoice ---");

        String invoiceId;
        while (true) {
            System.out.print("Invoice ID (INV-XXXX-XXX): ");
            invoiceId = scanner.nextLine().trim();
            if (!invoiceId.isEmpty()) break;
            System.out.println("Invoice ID cannot be blank.");
        }

        int vendorId;
        while (true) {
            System.out.print("Vendor ID (1=Baldor, 2=Highland Hill Famrs, 3=Shirazi, 4=Brady Plus, 5=ECOLAB," +
                    "6=Espresso Parts, 7=MEM Tea, 8=A&J King: ");
            try {
                vendorId = Integer.parseInt(scanner.nextLine().trim());
                break;
            } catch (NumberFormatException e) {
                System.out.println("Invalid Input. Please enter a number.");
            }
        }

        System.out.print("Invoice Date (YYYY-MM-DD): ");
        String invoiceDate = scanner.nextLine().trim();

        double invoiceTotal;
        while (true) {
            System.out.print("Invoice Total: ");
            try {
                invoiceTotal = Double.parseDouble(scanner.nextLine().trim());
                break;
            } catch (NumberFormatException e) {
                System.out.println("Invalid Input. Please enter a number.");
            }
        }
        invoiceService.receiveInvoice(email, invoiceId, vendorId, invoiceDate, invoiceTotal);
    }

    static void viewInvoice(String email) {
        System.out.println("\n--- View Invoice ---");
        System.out.print("Invoice ID (INV-XXXX-XXX): ");
        String invoiceId = scanner.nextLine().trim();
        invoiceService.viewInvoice(email, invoiceId);
    }

    static void updateInvoice(String email) {
        System.out.println("\n--- Update Invoice ---");
        System.out.print("Invoice ID (e.g. INV-XXXX-XXX): ");
        String invoiceId = scanner.nextLine().trim();

        invoiceService.viewInvoice(email, invoiceId);

        int[] currentInts = invoiceService.getInvoiceCurrentValues(invoiceId);
        String[] currentStrings = invoiceService.getInvoiceCurrentStrings(invoiceId);

        if (currentInts == null || currentStrings == null) {
            System.out.println("Could not retrieve invoice details.");
            return;
        }

        int currentVendorId = currentInts[0];
        int currentStatusId = currentInts[1];
        String currentDate = currentStrings[0];
        double currentTotal = Double.parseDouble(currentStrings[1]);

        boolean updating = true;
        while (updating) {
            System.out.println("\nWhich field would you like to update?");
            System.out.println("  1. Vendor");
            System.out.println("  2. Invoice Date");
            System.out.println("  3. Status");
            System.out.println("  4. Invoice Total");
            System.out.println("  0. Done");
            System.out.print("Select an option: ");
            String choice = scanner.nextLine().trim();

            switch (choice) {
                case "1":
                    while (true) {
                        System.out.print("New Vendor ID (1=Baldor, 2=Highland Hill, 3=Shirazi, 4=Brady Plus, 5=ECOLAB, 6=Espresso Parts, 7=MEM Tea, 8=A&J King): ");
                        try {
                            currentVendorId = Integer.parseInt(scanner.nextLine().trim());
                            break;
                        } catch (NumberFormatException e) {
                            System.out.println("Invalid Input. Please enter a number.");
                        }
                    }
                    System.out.println("Vendor updated.");
                    break;
                case "2":
                    System.out.print("New Invoice Date (YYYY-MM-DD): ");
                    currentDate = scanner.nextLine().trim();
                    System.out.println("Date updated.");
                    break;
                case "3":
                    while (true) {
                        System.out.print("New Status ID (1=Received, 2=Pending, 3=Approved, 4=Paid, 5=Overdue): ");
                        try {
                            currentStatusId = Integer.parseInt(scanner.nextLine().trim());
                            break;
                        } catch (NumberFormatException e) {
                            System.out.println("Invalid Input. Please enter a number.");
                        }
                    }
                    System.out.println("Status updated.");
                    break;
                case "4":
                    while (true) {
                        System.out.print("New Invoice Total ($): ");
                        try {
                            currentTotal = Double.parseDouble(scanner.nextLine().trim());
                            break;
                        } catch (NumberFormatException e) {
                            System.out.println("Invalid Input. Please enter a number.");
                        }
                    }
                    System.out.println("Total updated.");
                    break;
                case "0":
                    updating = false;
                    break;
                default:
                    System.out.println("Invalid option.");
            }
        }
        invoiceService.updateInvoice(email, invoiceId, currentVendorId, currentDate, currentStatusId, currentTotal);
    }

    static void updateInvoiceStatus(String email) {
        System.out.println("\n--- Update Invoice Status ---");
        System.out.print("Invoice ID (INV-XXXX-XXX): ");
        String invoiceId = scanner.nextLine().trim();

        int statusId;
        while (true) {
            System.out.print("New Status ID (1=Received, 2=Pending, 3=Approved, 4=Paid, 5=Overdue): ");
            try {
                statusId = Integer.parseInt(scanner.nextLine().trim());
                break;
            } catch (NumberFormatException e) {
                System.out.println("Invalid Input. Please enter a number.");
            }
        }
        invoiceService.updateInvoiceStatus(email, invoiceId, statusId);
    }

    static void viewVendor(String email) {
        System.out.println("\n--- View Vendor ---");

        int vendorId;
        while (true) {
            System.out.print("Vendor ID (1=Baldor, 2=Highland Hill Famrs, 3=Shirazi, 4=Brady Plus, 5=ECOLAB," +
                    "6=Espresso Parts, 7=MEM Tea, 8=A&J King: ");
            try {
                vendorId = Integer.parseInt(scanner.nextLine().trim());
                break;
            } catch (NumberFormatException e) {
                System.out.println("Invalid Input. Please enter a number.");
            }
        }
        vendorService.viewVendor(email, vendorId);
    }

    static void viewPayment(String email) {
        System.out.println("\n--- View Payment ---");
        System.out.print("Invoice ID (INV-XXXX-XXX): ");
        String invoiceId = scanner.nextLine().trim();
        paymentService.viewPayment(email, invoiceId);
    }

    static void addPayment(String email) {
        System.out.println("\n--- Add Payment ---");
        System.out.print("Invoice ID (INV-XXXX-XXX): ");
        String invoiceId = scanner.nextLine().trim();
        System.out.print("Payment Date (YYYY-MM-DD): ");
        String paymentDate = scanner.nextLine().trim();

        double paymentAmount;
        while (true) {
            System.out.print("Payment Amount: ");
            try {
                paymentAmount = Double.parseDouble(scanner.nextLine().trim());
                break;
            } catch (NumberFormatException e) {
                System.out.println("Invalid Input. Please enter a number.");
            }
        }

        int paymentId;
        while (true) {
            System.out.print("Payment ID: ");
            try {
                paymentId = Integer.parseInt(scanner.nextLine().trim());
                break;
            } catch (NumberFormatException e) {
                System.out.println("Invalid Input. Please enter a number.");
            }
        }

        System.out.print("Confirmation Number (CONF-XXX): ");
        String confirmationNumber = scanner.nextLine().trim();
        System.out.print("Notes: ");
        String notes = scanner.nextLine().trim();
        paymentService.addPayment(email, invoiceId, paymentDate, paymentAmount, paymentId, confirmationNumber, notes);
    }

    static void deleteInvoice(String email) {
        System.out.println("\n--- Delete Invoice ---");
        System.out.print("Invoice ID (INV-XXXX-XXX): ");
        String invoiceId = scanner.nextLine().trim();
        System.out.print("Are you sure you want to delete " + invoiceId + "? (yes/no): ");
        String confirm = scanner.nextLine().trim();
        if (confirm.equalsIgnoreCase("yes")) {
            invoiceService.deleteInvoice(email, invoiceId);
        } else {
            System.out.println("Delete cancelled.");
        }
    }
}