package com.jairequan;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;

public class JdbcDemo {
  
    public static void main(String[] arg){
        String pass = System.getenv("DB_PASSWORD");
        String ALL_MEMBERS = "SELECT * FROM members";
        String ACTIVE_LOANS_FOR_MEMBER_N = "SELECT * FROM loans WHERE member_id = ?";



        try (Connection conn = DriverManager.getConnection("jdbc:postgresql://localhost:5432/library", 
            "postgres", pass);
            PreparedStatement stmt1 = conn.prepareStatement(ALL_MEMBERS);
            PreparedStatement stmt2 = conn.prepareStatement(ACTIVE_LOANS_FOR_MEMBER_N)){
                
                //stmt1.setString(1, "Bob");

                try (ResultSet rs = stmt1.executeQuery()){
                    System.out.println("All members");
                    while (rs.next()){
                        Integer id = rs.getInt("member_id");
                        String name = rs.getString("first_name") + " " + rs.getString("last_name");
                        String email = rs.getString("email");

                        System.out.printf("|%-4d|%-16s|%s%n",id, name, email);

                    }
                    System.out.println("");
                }

                stmt2.setInt(1, 17);
                try (ResultSet rs = stmt2.executeQuery()){
                    System.out.println("All book loans for member_id: 17");
                    while(rs.next()){
                        Integer loan_id = rs.getInt("loan_id");
                        Integer book_id = rs.getInt("book_id");
                        LocalDate start_date = rs.getObject("start_date", LocalDate.class);
                        LocalDate due_date = rs.getObject("due_date", LocalDate.class);
                        LocalDate return_date = rs.getObject("return_date", LocalDate.class);

                        System.out.printf("|%-4s|%-4s|%-12tF|%-12tF|%tF%n", 
                        loan_id, book_id, start_date, due_date, return_date);
                    }
                    System.out.println("");
                }


        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
