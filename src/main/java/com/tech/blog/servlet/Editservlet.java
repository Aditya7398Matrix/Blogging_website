package com.tech.blog.servlet;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.tech.blog.dao.UserDao;
import com.tech.blog.entities.User;
import com.tech.blog.helper.Connectionprovide;

@WebServlet("/Editservlet")
@MultipartConfig
public class Editservlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        try {
            // 1️⃣ Get form data
            String userEmail = request.getParameter("user_email");
            String userName = request.getParameter("user_name");
            String userPassword = request.getParameter("user_password");
            String userGender = request.getParameter("user_gender");
            String userAbout = request.getParameter("user_about");

            Part part = request.getPart("image");
            String imageName = (part != null) ? part.getSubmittedFileName() : null;

            // 2️⃣ Get current session user
            HttpSession session = request.getSession();
            User user = (User) session.getAttribute("currentUser");
            if (user == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            // 3️⃣ Old profile pic name
            String oldFileName = user.getProfile();

            // 4️⃣ Update user fields
            user.setEmail(userEmail);
            user.setName(userName);
            user.setPassword(userPassword);
            user.setGender(userGender);
            user.setAbout(userAbout);

            // Update profile pic in object if new image uploaded
            if (imageName != null && !imageName.trim().isEmpty()) {
                user.setProfile(imageName);
            }

            // 5️⃣ Update database
            UserDao dao = new UserDao(Connectionprovide.getConnection());
            boolean updated = dao.updateUser(user);

            if (updated) {
                // 6️⃣ Handle image saving
                if (imageName != null && !imageName.trim().isEmpty()) {
                    String folderPath = request.getServletContext().getRealPath("/") + "Profilepic";
                    File folder = new File(folderPath);
                    if (!folder.exists()) folder.mkdirs();

                    // Delete old image if exists and not default
                    if (oldFileName != null && !oldFileName.equals("default.png")) {
                        File oldFile = new File(folder, oldFileName);
                        if (oldFile.exists()) oldFile.delete();
                    }

                    // Save new image
                    File newFile = new File(folder, imageName);
                    try (InputStream is = part.getInputStream()) {
                        Files.copy(is, newFile.toPath(), StandardCopyOption.REPLACE_EXISTING);
                    }
                }

                // 7️⃣ Update session user
                session.setAttribute("currentUser", user);

                // 8️⃣ Redirect to profile page with cache-busting
                response.sendRedirect("profile.jsp?t=" + System.currentTimeMillis());
            } else {
                response.getWriter().println("❌ Failed to update user in database.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
