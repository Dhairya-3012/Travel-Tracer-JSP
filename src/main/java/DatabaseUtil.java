import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseUtil {
    // Your connection details from solution.js
    private static final String URL = "jdbc:postgresql://localhost:5432/world";
    private static final String USER = "dhairyasinhparmar";
    private static final String PASSWORD = ""; // Your password

    // Load the driver once
    static {
        try {
            Class.forName("org.postgresql.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            throw new RuntimeException("PostgreSQL JDBC Driver not found!", e);
        }
    }

    // A static method to get a new connection
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}