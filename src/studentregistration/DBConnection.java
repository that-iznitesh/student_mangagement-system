package studentregistration;

import java.sql.*;

public class DBConnection {

    static String url = "jdbc:mysql://localhost:3306/studentdb";
    static String user = "root";
    static String pass = "root123"; // Your MySQL password

    public static Connection getCon() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver"); // load krne ke liye
            return DriverManager.getConnection(url, user, pass);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
