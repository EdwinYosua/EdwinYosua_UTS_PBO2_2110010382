/**
 *
 * @author EdwinYosua
 */

//import com.mysql.jdbc.*;
import db_pckg.DbCRUD;
import java.sql.*;

public class Main {

    public static void main(String[] args) throws SQLException{
        DbCRUD crud = new DbCRUD();
    
        Statement stmt = crud.getConnection().createStatement();
//        
//        String sqlJenis = "INSERT INTO jenis_wisata (id_jenis, jenis_wisata) "
//                        + "VALUES ('1', 'Wisata Pantai')";
//        
//        int i = stmt.executeUpdate(sqlJenis);
//        
//        System.out.println("Jumlah Jenis Wisata Yang Disimpan saat ini : " + i);
    }
}
