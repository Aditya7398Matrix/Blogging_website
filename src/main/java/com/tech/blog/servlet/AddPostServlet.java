package com.tech.blog.servlet;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.tech.blog.dao.PostDao;
import com.tech.blog.entities.Post;
import com.tech.blog.entities.User;
import com.tech.blog.helper.Connectionprovide;
import com.tech.blog.helper.Helper;

@MultipartConfig
@WebServlet("/AddPostServlet")
public class AddPostServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        try (PrintWriter out = response.getWriter()) {

            int cid = Integer.parseInt(request.getParameter("cid"));
            String pTitle = request.getParameter("postTitle");
            String pContent = request.getParameter("pContent");
            String pCode = request.getParameter("pCode");
            Part part = request.getPart("pic");
            HttpSession session = request.getSession();
            User user = (User) session.getAttribute("currentUser");

            if (user == null) {
                out.println("User not logged in!");
                return;
            }

            
            Post p = new Post(pTitle, pContent, pCode, part.getSubmittedFileName(), cid, user.getId());

          
            PostDao dao = new PostDao(Connectionprovide.getConnection());
            boolean isSaved = dao.savePost(p);

            if (isSaved) {
                String appPath = request.getServletContext().getRealPath("");
                String saveDir = "blog_pics";
                File fileSaveDir = new File(appPath + File.separator + saveDir);

                if (!fileSaveDir.exists()) {
                    fileSaveDir.mkdir();
                }

                String filePath = fileSaveDir.getAbsolutePath() + File.separator + part.getSubmittedFileName();
                Helper.saveFile(part.getInputStream(), filePath);
                out.println("done");
                System.out.println(" Post added successfully with image: " + filePath);

            } else {
                out.println("error");
                System.out.println("Failed to save post in database.");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
