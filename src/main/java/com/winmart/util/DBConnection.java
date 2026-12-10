package com.winmart.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    // Đường dẫn kết nối tới database winmart_db vừa tạo
    private static final String URL = "jdbc:mysql://localhost:3306/winmart_db?useSSL=false&characterEncoding=UTF-8";
    // Mặc định của XAMPP user là root
    private static final String USER = "root";
    // Mặc định của XAMPP password để trống
    private static final String PASSWORD = ""; 

    public static Connection getConnection() {
        Connection connection = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("Kết nối XAMPP MySQL thành công!");
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            System.out.println("Lỗi kết nối CSDL XAMPP!");
        }
        return connection;
    }
}