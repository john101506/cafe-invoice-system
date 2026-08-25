import java.sql.*;

public class LoginService {
   private String employeeEmail;
   private String employeeName;
   private int roleID;
   private String roleName;

   public boolean login(String email) {
       String query = "SELECT employee.employee_email, employee.employee_name, employee.role_id, role.role_name " +
               "FROM employee JOIN role ON employee.role_id = role.role_id " +
               "WHERE employee.employee_email = ?";

        try {
            Connection conn = DatabaseConnection.getConnection();
            PreparedStatement stmt = conn.prepareStatement(query);
            stmt.setString(1, email);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                this.employeeEmail = rs.getString("employee_email");
                this.employeeName = rs.getString("employee_name");
                this.roleID = rs.getInt("role_id");
                this.roleName = rs.getString("role_name");
                return true;
            } else {
                return false;
            }
        } catch (SQLException e) {
            System.out.println("Login error: " + e.getMessage());
            return false;
        }
   }

   public String getEmployeeEmail() {return employeeEmail;}
   public String getEmployeeName() {return employeeName;}
   public int getRoleID() {return roleID;}
   public String getRoleName() {return roleName;}
}
