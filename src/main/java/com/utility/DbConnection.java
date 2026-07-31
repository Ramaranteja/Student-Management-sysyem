package com.utility;

import java.sql.Connection;
import java.sql.DriverManager;

public class DbConnection {

    public static Connection getconnection() {

        Connection con = null;

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/mysqlpractise",
                    "root",
                    "root");

           

        } catch (Exception e) {

            e.printStackTrace();

        }

        return con;
    }
}