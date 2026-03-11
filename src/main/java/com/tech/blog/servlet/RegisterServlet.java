package com.tech.blog.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.tech.blog.dao.UserDao;
import com.tech.blog.entities.User;
import com.tech.blog.helper.Connectionprovide;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
///this servlet for new user registration
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Get form data
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String about = request.getParameter("about");

        // 2. Create User object
        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);
        user.setAbout(about);

        // 3. Save user using UserDao
        UserDao userDao = new UserDao(Connectionprovide.getConnection());
        boolean result = userDao.saveUser(user);

        // 4. Redirect or show error
        if (result) {
            // Registration successful
            response.sendRedirect("LoginFirst.jsp"); // Redirect to login page
        } else {
            // Registration failed
            response.getWriter().println("Error: Unable to create account. Please try again.");
        }
    }
}
