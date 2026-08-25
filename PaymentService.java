import java.sql.*;

public class PaymentService {

    public void viewPayment(String email, String invoiceId) {
        try {
            Connection conn = DatabaseConnection.getConnection();
            CallableStatement stmt = conn.prepareCall("{CALL view_payment(?, ?)}");
            stmt.setString(1, email);
            stmt.setString(2, invoiceId);
            ResultSet rs = stmt.executeQuery();
            boolean found = false;
            while (rs.next()) {
                found = true;
                System.out.println("\n============Payment Details=============");
                System.out.println("Payment ID:       " + rs.getString("payment_id"));
                System.out.println("Invoice ID:       " + rs.getString("invoice_id"));
                System.out.println("Vendor:           " + rs.getString("vendor_name"));
                System.out.println("Payment Date:     " + rs.getString("payment_date"));
                System.out.println("Amount:           $" + rs.getString("payment_amount"));
                System.out.println("Confirmation #:   " + rs.getString("confirmation_number"));
                System.out.println("Notes:            " + rs.getString("notes"));
                System.out.println("Processed By:     " + rs.getString("processed_by"));
            }
            if (!found) System.out.println("\nNo payments found for this invoice.");
        } catch (SQLException e) {
            System.out.println("\nError: " + e.getMessage());
        }
    }

    public void addPayment(String email, String invoiceId, String paymentDate,
                           double paymentAmount, int paymentId,
                           String confirmationNumber, String notes) {
        try {
            Connection conn = DatabaseConnection.getConnection();
            CallableStatement stmt = conn.prepareCall("{CALL add_payment(?, ?, ?, ?, ?, ?, ?)}");
            stmt.setString(1, email);
            stmt.setString(2, invoiceId);
            stmt.setString(3, paymentDate);
            stmt.setDouble(4, paymentAmount);
            stmt.setInt(5, paymentId);
            stmt.setString(6, confirmationNumber);
            stmt.setString(7, notes);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) System.out.println("\n" + rs.getString("message"));
        } catch (SQLException e) {
            System.out.println("\nError: " + e.getMessage());
        }
    }
}
