import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConnection {
    private static final String HOST = "jdbc:mysql://localhost:3306/cafe_invoice_db";
    private static final String USER = "root"; // Default MySQL username.
    private static Connection connection = null;

    public static void connect(String password) throws SQLException {
        connection = DriverManager.getConnection(HOST, USER, password);
    }

    public static Connection getConnection() {
        return connection;
    }

    public static void closeConnection() {
        if (connection != null) {
            try {
                connection.close();
            } catch (SQLException e) {
                System.out.println("Error closing connection: " + e.getMessage());
            }
        }
    }
}
