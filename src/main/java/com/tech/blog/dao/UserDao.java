package com.tech.blog.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import com.tech.blog.entities.User;

public class UserDao {

    private Connection con;

    // Constructor
    public UserDao(Connection con) {
        this.con = con;
    }

    // Save user into database
    public boolean saveUser(User user) {
        boolean f = false;
        try {
            // Set default values if not provided
            if (user.getGender() == null) {
                user.setGender(""); // default empty
            }
            if (user.getProfile() == null) {
                user.setProfile("default.png"); // default profile picture
            }

            String query = "INSERT INTO user(name, email, password, gender, about, profile) VALUES (?,?,?,?,?,?)";
            PreparedStatement pt = this.con.prepareStatement(query);
            pt.setString(1, user.getName());
            pt.setString(2, user.getEmail());
            pt.setString(3, user.getPassword());
            pt.setString(4, user.getGender());
            pt.setString(5, user.getAbout());
            pt.setString(6, user.getProfile());

            int rows = pt.executeUpdate();
            if (rows > 0) {
                f = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    // Get user by email and password
    public User getUserByEmailAndPassword(String email, String password) {
        User user = null;
        try {
            String query = "SELECT * FROM user WHERE email=? AND password=?";
            PreparedStatement pt = con.prepareStatement(query);
            pt.setString(1, email);
            pt.setString(2, password);

            ResultSet set = pt.executeQuery();
            if (set.next()) {
                user = new User();
                user.setId(set.getInt("id"));
                user.setName(set.getString("name"));
                user.setEmail(set.getString("email"));
                user.setPassword(set.getString("password"));
                user.setGender(set.getString("gender"));
                user.setAbout(set.getString("about"));
                user.setProfile(set.getString("profile"));
                user.setDatetime(set.getTimestamp("datetime"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }

    // Get user by email only
    public User getUserByEmail(String email) {
        User user = null;
        try {
            String query = "SELECT * FROM user WHERE email=?";
            PreparedStatement pt = con.prepareStatement(query);
            pt.setString(1, email);

            ResultSet set = pt.executeQuery();
            if (set.next()) {
                user = new User();
                user.setId(set.getInt("id"));
                user.setName(set.getString("name"));
                user.setEmail(set.getString("email"));
                user.setPassword(set.getString("password"));
                user.setGender(set.getString("gender"));
                user.setAbout(set.getString("about"));
                user.setProfile(set.getString("profile"));
                user.setDatetime(set.getTimestamp("datetime"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }

    // Update user details
    public boolean updateUser(User user) {
        boolean f = false;
        try {
            String query = "UPDATE user SET name=?, email=?, password=?, gender=?, about=?, profile=? WHERE id=?";
            PreparedStatement p = con.prepareStatement(query);
            p.setString(1, user.getName());
            p.setString(2, user.getEmail());
            p.setString(3, user.getPassword());
            p.setString(4, user.getGender());
            p.setString(5, user.getAbout());
            p.setString(6, user.getProfile());
            p.setInt(7, user.getId());

            int rows = p.executeUpdate();
            if (rows > 0) {
                f = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }
}
