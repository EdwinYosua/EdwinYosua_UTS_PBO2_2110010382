package db_pckg;

/**
 *
 * @author EdwinYosua
 */

import java.sql.*;

public class DbCRUD {
    String jdbcURL = "jdbc:mysql://localhost:3306/pariwisata_2110010382";
    String username= "root";

    public DbCRUD() {
        try(Connection Koneksi = DriverManager.getConnection(jdbcURL, username, "")) {
            Driver mysqlDriver = new com.mysql.jdbc.Driver();
            DriverManager.registerDriver(mysqlDriver);
            
            System.out.println("Connected");
        } catch (SQLException error) {
            System.err.println(error.toString());
        }
    }

}
