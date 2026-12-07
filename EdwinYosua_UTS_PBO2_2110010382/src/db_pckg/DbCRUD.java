package db_pckg;

/**
 *
 * @author EdwinYosua
 */

import java.sql.*;

public class DbCRUD {
    String jdbcURL = "jdbc:mysql://localhost:3306/pariwisata_2110010382";
    String username= "root";

    public DbCRUD() {}
    
    public DbCRUD(String url, String user, String pass) {
        try(Connection db_Connection = DriverManager.getConnection(url,user,pass)) {
            Driver mysqlDriver = new com.mysql.jdbc.Driver();
            DriverManager.registerDriver(mysqlDriver);
            System.out.println("Berhasil");
        } catch ( SQLException e) {
            System.err.println(e.toString());
        } 
    }
    
    public Connection getConnection() throws SQLException {
        try {
            Driver mysqlDriver = new com.mysql.jdbc.Driver();
            DriverManager.registerDriver(mysqlDriver);
        } catch (SQLException e ) {
            System.err.println(e.toString());
        } return DriverManager.getConnection(this.jdbcURL, this.username, "");
    }
}
