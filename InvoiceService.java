import java.sql.*;

public class InvoiceService {

    public void receiveInvoice(String email, String invoiceId, int vendorId, String invoiceDate, double invoiceTotal) {
        try {
            Connection conn = DatabaseConnection.getConnection();
            CallableStatement stmt = conn.prepareCall("{CALL receive_invoice(?,?,?,?,?)}");
            stmt.setString(1, email);
            stmt.setString(2, invoiceId);
            stmt.setInt(3, vendorId);
            stmt.setString(4, invoiceDate);
            stmt.setDouble(5, invoiceTotal);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) System.out.println("\n" + rs.getString("message"));
        } catch (SQLException e) {
            System.out.println("\nError: " + e.getMessage());
        }
    }

    public void viewInvoice(String email, String invoiceId) {
        try {
            Connection conn = DatabaseConnection.getConnection();
            CallableStatement stmt = conn.prepareCall("{CALL view_invoice(?, ?)}");
            stmt.setString(1, email);
            stmt.setString(2, invoiceId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                System.out.println("\n============Invoice Details=============");
                System.out.println("Invoice ID:   " + rs.getString("invoice_id"));
                System.out.println("Date:         " + rs.getString("invoice_date"));
                System.out.println("Vendor:       " + rs.getString("vendor_name"));
                System.out.println("Received by:  " + rs.getString("received_by"));
                System.out.println("Status:       " + rs.getString("status"));
                System.out.println("Total:        " + rs.getString("invoice_total"));
            }
        } catch (SQLException e) {
            System.out.println("\nError: " + e.getMessage());
        }
    }

    public void updateInvoice(String email, String invoiceId, int vendorId, String invoiceDate, int statusId, double invoiceTotal) {
        try {
            Connection conn = DatabaseConnection.getConnection();
            CallableStatement stmt = conn.prepareCall("{CALL update_invoice(?,?,?,?,?,?)}");
            stmt.setString(1, email);
            stmt.setString(2, invoiceId);
            stmt.setInt(3, vendorId);
            stmt.setString(4, invoiceDate);
            stmt.setInt(5, statusId);
            stmt.setDouble(6, invoiceTotal);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) System.out.println("\n" + rs.getString("message"));
        } catch (SQLException e) {
            System.out.println("\nError: " + e.getMessage());
        }
    }

    public void updateInvoiceStatus(String email, String invoiceId, int statusId) {
        try {
            Connection conn = DatabaseConnection.getConnection();
            CallableStatement stmt = conn.prepareCall("{CALL update_invoice_status(?,?,?)}");
            stmt.setString(1, email);
            stmt.setString(2, invoiceId);
            stmt.setInt(3, statusId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) System.out.println("\n" + rs.getString("message"));
        } catch (SQLException e) {
            System.out.println("\nError: " + e.getMessage());
        }
    }

    public void deleteInvoice(String email, String invoiceID) {
        try {
            Connection conn = DatabaseConnection.getConnection();
            CallableStatement stmt = conn.prepareCall("{CALL delete_invoice(?,?)}");
            stmt.setString(1, email);
            stmt.setString(2, invoiceID);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) System.out.println("\n" + rs.getString("message"));
        } catch (SQLException e) {
            System.out.println("\nError: " + e.getMessage());
        }
    }

    public int[] getInvoiceCurrentValues(String invoiceId) {
        try {
            Connection conn = DatabaseConnection.getConnection();
            PreparedStatement stmt = conn.prepareStatement(
                    "SELECT vendor_id, status_id FROM invoice WHERE invoice_id = ?");
            stmt.setString(1, invoiceId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return new int[]{rs.getInt("vendor_id"), rs.getInt("status_id")};
            }
        } catch (SQLException e) {
            System.out.println("\nError retrieving invoice: " + e.getMessage());
        }
        return null;
    }

    public String[] getInvoiceCurrentStrings(String invoiceId) {
        try {
            Connection conn = DatabaseConnection.getConnection();
            PreparedStatement stmt = conn.prepareStatement(
                    "SELECT invoice_date, invoice_total FROM invoice WHERE invoice_id = ?");
            stmt.setString(1, invoiceId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return new String[]{rs.getString("invoice_date"), rs.getString("invoice_total")};
            }
        } catch (SQLException e) {
            System.out.println("\nError retrieving invoice: " + e.getMessage());
        }
        return null;
    }
}
