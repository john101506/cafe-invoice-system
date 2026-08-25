import java.sql.*;

public class VendorService {

    public void viewVendor(String email, int vendorId) {
        try {
            Connection conn = DatabaseConnection.getConnection();
            CallableStatement stmt = conn.prepareCall("{CALL view_vendor(?, ?)}");
            stmt.setString(1, email);
            stmt.setInt(2, vendorId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                System.out.println("\n============Vendor Details=============");
                System.out.println("Vendor ID:         " + rs.getString("vendor_id"));
                System.out.println("Name:              " + rs.getString("vendor_name"));
                System.out.println("Email:             " + rs.getString("vendor_email"));
                System.out.println("Address:           " + rs.getString("vendor_address"));
                System.out.println("City:              " + rs.getString("city"));
                System.out.println("State:             " + rs.getString("state"));
                System.out.println("GL Account:        " + rs.getString("account_number"));
                System.out.println("Budget:            $" + rs.getString("budget_amount"));
                System.out.println("Active:            " + rs.getString("is_active"));
            }
        } catch (SQLException e) {
            System.out.println("\nError: " + e.getMessage());
        }
    }
}

