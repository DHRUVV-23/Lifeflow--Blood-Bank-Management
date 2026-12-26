package Project;
import java.sql.*;

public class ConnectionProvider {

	public static Connection getCon() {
		try {
			// Register MySQL JDBC Driver
			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
			} catch (ClassNotFoundException e) {
				Class.forName("com.mysql.jdbc.Driver");
			}

			String url = System.getenv("BBMS_DB_URL");
			String username = System.getenv("BBMS_DB_USERNAME");
			String password = System.getenv("BBMS_DB_PASSWORD");

			// Fallback defaults if environment variables are not set
			if (url == null || url.trim().isEmpty()) {
				url = "jdbc:mysql://localhost:3306/bloodbank?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
			}
			if (username == null || username.trim().isEmpty()) {
				username = "root";
			}

			// If specific password environment variable is provided, use it directly
			if (password != null) {
				return DriverManager.getConnection(url, username, password);
			}

			// Common local development fallbacks: "password", "root", or blank ""
			String[] candidatePasswords = new String[] { "password", "root", "" };
			SQLException lastEx = null;
			for (String candidate : candidatePasswords) {
				try {
					return DriverManager.getConnection(url, username, candidate);
				} catch (SQLException sqle) {
					lastEx = sqle;
				}
			}
			if (lastEx != null) {
				throw lastEx;
			}
			return DriverManager.getConnection(url, username, "");
		} catch (Exception e) {
			System.err.println("[BloodBank] ConnectionProvider error: " + e.getMessage());
			return null;
		}
	}
}
