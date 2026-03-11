<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="com.tech.blog.entities.*" %>
<%@ page import="com.tech.blog.dao.PostDao" %>
<%@ page import="com.tech.blog.helper.Connectionprovide" %>
<%@ page errorPage="Error_page.jsp" %>

<%
User user = (User) session.getAttribute("currentUser");
if (user == null) {
    response.sendRedirect("index.jsp");
    return;
}

int postid = 0;
Post p = null;
try {
    postid = Integer.parseInt(request.getParameter("post_id"));
    PostDao postDao = new PostDao(Connectionprovide.getConnection());
    p = postDao.getPostByPostId(postid);
    if (p == null) {
        response.sendRedirect("index.jsp");
        return;
    }
} catch (Exception e) {
    response.sendRedirect("index.jsp");
    return;
}

PostDao categoryDao = new PostDao(Connectionprovide.getConnection());
List<Category> categories = categoryDao.getAllCategories();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title><%= p.getpTitle() %> | TechBlog</title>

<!-- Bootstrap & FontAwesome -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">

<link rel="stylesheet" href="css/Navbarstyle.css">
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
  <a class="navbar-brand" href="#"><span class="fa fa-asterisk"></span> TechInfo Blog</a>
  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarContent">
    <span class="navbar-toggler-icon"></span>
  </button>

  <div class="collapse navbar-collapse" id="navbarContent">
    <ul class="navbar-nav mr-auto">
      <li class="nav-item active"><a class="nav-link" href="#"><span class="fa fa-desktop"></span> Learn Code</a></li>
      <li class="nav-item"><a class="nav-link" href="#"><span class="fa fa-phone"></span> Contact Us</a></li>
      <li class="nav-item dropdown">
        <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" data-toggle="dropdown">
          <span class="fa fa-server"></span> Categories
        </a>
        <div class="dropdown-menu shadow">
          <% for (Category c : categories) { %>
            <a class="dropdown-item" href="#" onclick="getPost(<%= c.getCid() %>)"><%= c.getName() %></a>
          <% } %>
        </div>
      </li>
      <li class="nav-item"><a class="nav-link" href="#" data-toggle="modal" data-target="#add-post-modal"><span class="fa fa-pencil"></span> DoPost</a></li>
    </ul>
    
    <ul class="navbar-nav ml-auto">
      <li class="nav-item">
        <a class="nav-link" href="#" data-toggle="modal" data-target="#profile-modal">
          <span class="fa fa-user-circle"></span> <%= user.getName() %>
        </a>
      </li>
      <li class="nav-item"><a class="nav-link text-danger" href="Logoutservlet"><span class="fa fa-sign-out"></span> Log Out</a></li>
    </ul>
  </div>
</nav>

<!-- Main Content -->
<div class="container my-5">
  <div class="row justify-content-center">
    <div class="col-md-9">
      <div class="card shadow">
        <div class="card-header bg-primary text-white">
          <h4 class="post-title mb-0"><%= p.getpTitle() %></h4>
        </div>
        <div class="card-body">

          <% if (p.getpPic() != null && !p.getpPic().trim().isEmpty()) { %>
            <img src="blog_pics/<%= p.getpPic() %>?t=<%= System.currentTimeMillis() %>" 
                 class="img-fluid rounded mb-3 shadow-sm" alt="Post Image">
          <% } %>

          <small class="text-muted">Posted on: <%= p.getpDate() %></small>
          <div class="post-content mt-3"><%= p.getpContent() %></div>

          <% if (p.getpCode() != null && !p.getpCode().trim().isEmpty()) { %>
            <div class="post-code mt-4">
              <pre><code><%= p.getpCode() %></code></pre>
            </div>
          <% } %>

        </div>
        <div class="card-footer d-flex justify-content-around">
          <a href="#!" class="btn btn-outline-primary btn-sm"><i class="fa fa-thumbs-o-up"></i> Like (4)</a>
          <a href="#!" class="btn btn-outline-primary btn-sm"><i class="fa fa-commenting-o"></i> Comment (20)</a>
        </div>
      </div>
    </div>
  </div>
</div>

<!-- Profile Modal -->
<div class="modal fade" id="profile-modal" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header bg-primary text-white">
        <h5 class="modal-title">Profile</h5>
        <button type="button" class="close text-white" data-dismiss="modal">&times;</button>
      </div>
      <div class="modal-body text-center">

        <% if (user.getProfile() != null && !user.getProfile().trim().isEmpty()) { %>
          <img src="Profilepic/<%= user.getProfile() %>?t=<%= System.currentTimeMillis() %>" 
               class="rounded-circle mb-3" alt="Profile Image">
        <% } %>

        <h5 class="mb-3">Welcome <%= user.getName() %></h5>

        <div id="profiledetail">
          <table class="table table-dark table-striped rounded">
            <tbody>
              <tr><th>ID</th><td><%= user.getId() %></td></tr>
              <tr><th>Email</th><td><%= user.getEmail() %></td></tr>
              <tr><th>Gender</th><td><%= user.getGender() %></td></tr>
              <tr><th>Status</th><td><%= user.getAbout() %></td></tr>
            </tbody>
          </table>
        </div>

        <div id="profile-details" style="display:none;">
          <form action="Editservlet" method="post" enctype="multipart/form-data">
            <table class="table">
              <tr><td>Email:</td><td><input type="email" class="form-control" name="user_email" value="<%= user.getEmail() %>"></td></tr>
              <tr><td>Name:</td><td><input type="text" class="form-control" name="user_name" value="<%= user.getName() %>"></td></tr>
              <tr><td>Password:</td><td><input type="password" class="form-control" name="user_password" value="<%= user.getPassword() %>"></td></tr>
              <tr><td>Gender:</td><td><input type="text" class="form-control" name="user_gender" value="<%= user.getGender() %>"></td></tr>
              <tr><td>About:</td><td><textarea class="form-control" name="user_about"><%= user.getAbout() %></textarea></td></tr>
              <tr><td>Profile Pic:</td><td><input type="file" class="form-control" name="image"></td></tr>
            </table>
            <button type="submit" class="btn btn-primary w-100">Save Changes</button>
          </form>
        </div>
      </div>
      <div class="modal-footer d-flex justify-content-between">
        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
        <button type="button" class="btn btn-primary" id="edit-profile-button">Edit</button>
      </div>
    </div>
  </div>
</div>

<!-- Scripts -->
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
$(document).ready(function(){
    let editStatus = false;
    $('#edit-profile-button').click(function(){
        if(!editStatus){
            $("#profiledetail").hide();
            $("#profile-details").show();
            $(this).text("Back");
            editStatus = true;
        } else {
            $("#profiledetail").show();
            $("#profile-details").hide();
            $(this).text("Edit");
            editStatus = false;
        }
    });
});
</script>

</body>
</html>
