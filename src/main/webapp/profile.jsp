<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="com.tech.blog.entities.User" %>
<%@ page import="com.tech.blog.entities.Category" %>
<%@ page import="com.tech.blog.dao.PostDao" %>
<%@ page import="com.tech.blog.helper.Connectionprovide" %>

<%
User user = (User) session.getAttribute("currentUser");
if (user == null) {
    response.sendRedirect("index.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Profile</title>

<!-- Bootstrap & FontAwesome -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css" crossorigin="anonymous">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">

<!-- Custom CSS -->
<link rel="stylesheet" href="css/Navbarstyle.css">

<style>
  .modal-body img {
    width: 120px;
    height: 120px;
    border-radius: 50%;
    margin-bottom: 15px;
  }
</style>
</head>

<body>
<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark">
  <a class="navbar-brand" href="#"><span class="fa fa-asterisk"></span> TechInfo Blog</a>
  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarContent"
    aria-controls="navbarContent" aria-expanded="false" aria-label="Toggle navigation">
    <span class="navbar-toggler-icon"></span>
  </button>

  <div class="collapse navbar-collapse" id="navbarContent">
    <ul class="navbar-nav mr-auto">
      <li class="nav-item active">
        <a class="nav-link" href="#"><span class="fa fa-desktop"></span> Learn Code</a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="#"><span class="fa fa-phone"></span> Contact Us</a>
      </li>
      <li class="nav-item dropdown">
        <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-toggle="dropdown"
          aria-haspopup="true" aria-expanded="false">
          <span class="fa fa-server"></span> Categories
        </a>
        <div class="dropdown-menu" aria-labelledby="navbarDropdown">
          <a class="dropdown-item" href="#"><span class="fa fa-language"></span> Programming Language</a>
          <a class="dropdown-item" href="#"><span class="fa fa-leaf"></span> Project</a>
          <div class="dropdown-divider"></div>
          <a class="dropdown-item" href="#"><span class="fa fa-line-chart"></span> DSA</a>
        </div>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="#" data-toggle="modal" data-target="#add-post-modal"><span class="fa fa-info-circle"></span> DoPost</a>
      </li>
    </ul>    
    
    <ul class="navbar-nav ml-auto">
      <li class="nav-item">
        <a class="nav-link" href="#" data-toggle="modal" data-target="#profile-modal">
          <span class="fa fa-user-circle"></span> <%= user.getName() %>
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="Logoutservlet"><span class="fa fa-sign-out"></span> Log Out</a>
      </li>
    </ul>
  </div>
</nav>
<!-- End of Navbar -->

<!-- Start Main Body of the page -->

<main>
  <div class="container mt-4">
    <div class="row mt-4">
      
      <!-- First Column: Categories -->
      <div class="col-md-4">
        <div class="list-group">
          <a href="#" class="list-group-item list-group-item-action active">
            All Posts
          </a>
          
          <!-- Dynamic Categories -->
          <%
            PostDao postd23 = new PostDao(Connectionprovide.getConnection());
            List<Category> list2 = postd23.getAllCategories();
            for(Category c3 : list2) {
          %>
              <a href="#" onclick="getPost(<%= c3.getCid() %>)" class="list-group-item list-group-item-action">
                <%= c3.getName() %>
              </a>
          <%
            }
          %>
        </div>
      </div>
      
      <!-- Second Column: Posts -->
      <div class="col-md-8">
        <!-- Post content will go here -->
        <div class="container text-center" id="loader">
          <i class="fa fa-refresh fa-5x fa-spin"></i>
          <h3 class="mt-4">Loading.....</h3>
        </div>

        <div class="container-fluid" id="post-container">
          <!-- Posts will be loaded here via AJAX -->
        </div>
      </div>
    </div>
  </div>
</main>
<!-- End Main Body -->

<!-- Profile Modal -->
<div class="modal fade" id="profile-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog" role="document">
    <div class="modal-content">
      <div class="modal-header bg-primary text-white text-center">
        <h5 class="modal-title" id="exampleModalLabel">Welcome</h5>
        <button type="button" class="close text-white" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>

      <div class="modal-body text-center">
        <img src="Profilepic/<%= user.getProfile() %>?t=<%= System.currentTimeMillis() %>" alt="Profile Picture">
        <h5 class="modal-title">Welcome <%= user.getName() %></h5>

        <!-- View Profile -->
        <div id="profiledetail"> 
          <table class="table table-dark">
            <tbody>
              <tr><th>ID</th><td><%= user.getId() %></td></tr>
              <tr><th>Email</th><td><%= user.getEmail() %></td></tr>
              <tr><th>Gender</th><td><%= user.getGender() %></td></tr>
              <tr><th>Status</th><td><%= user.getAbout() %></td></tr>
            </tbody>
          </table>
        </div>

        <!-- Edit Profile -->
        <div id="profile-details" style="display:none">
          <h3 class="mt-2">Edit Carefully</h3>
          <form action="Editservlet" method="post" enctype="multipart/form-data">
            <table class="table">
              <tr><td>ID:</td><td><%= user.getId() %></td></tr>
              <tr><td>Email:</td><td><input type="email" class="form-control" name="user_email" value="<%= user.getEmail() %>" /></td></tr>
              <tr><td>Name:</td><td><input type="text" class="form-control" name="user_name" value="<%= user.getName() %>" /></td></tr>
              <tr><td>Password:</td><td><input type="password" class="form-control" name="user_password" value="<%= user.getPassword() %>" /></td></tr>
              <tr><td>Gender:</td><td><input type="text" class="form-control" name="user_gender" value="<%= user.getGender() %>" /></td></tr>
              <tr><td>About:</td><td><input type="text" class="form-control" name="user_about" value="<%= user.getAbout() %>" /></td></tr>
              <tr><td>New Profile Pic:</td><td><input type="file" class="form-control" name="image" /></td></tr>
            </table>
            <button type="submit" class="btn btn-primary">Save Changes</button>
          </form>
        </div>
      </div>

      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
        <button type="button" class="btn btn-primary" id="edit-profile-button">Edit</button>
      </div>
    </div>
  </div>
</div>
<!-- End Profile Modal -->

<!-- Add Post Modal -->
<div class="modal fade" id="add-post-modal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-lg modal-dialog-centered">
    <div class="modal-content shadow-lg border-0 rounded-4">

      <!-- Header -->
      <div class="modal-header bg-primary text-white rounded-top-4 d-flex justify-content-between align-items-center">
        <h5 class="modal-title fw-semibold" id="exampleModalLabel">
          <i class="fa fa-pencil-square"></i> Provide the Post Details
        </h5>
        <button type="button" class="btn btn-outline-light" data-dismiss="modal">
          <i class="fa fa-times-circle"></i> Cancel
        </button>
      </div>

      <!-- Body -->
      <div class="modal-body bg-light">
        <form action="AddPostServlet" id="add-post-form" method="post" enctype="multipart/form-data" class="p-2">

          <!-- Category -->
          <div class="mb-3">
            <label class="form-label fw-semibold">Category</label>
            <select class="form-select form-control" name="cid" required>
              <option selected disabled>Select category</option>
              <%
                PostDao postd = new PostDao(Connectionprovide.getConnection()); 
                List<Category> list = postd.getAllCategories();
                for(Category c : list){
              %>
                <option value="<%= c.getCid() %>"><%= c.getName() %></option>
              <%
                }
              %>
            </select>
          </div>

          <!-- Title -->
          <div class="mb-3">
            <label for="post_title" class="form-label fw-semibold">Post Title</label>
            <input type="text" name="postTitle" id="post_title" class="form-control form-control-lg" placeholder="Enter your post title" required>
          </div>

          <!-- Content -->
          <div class="mb-3">
            <label for="post_content" class="form-label fw-semibold">Post Content</label>
            <textarea name="pContent" id="post_content" class="form-control" rows="5" placeholder="Write your content here..." required></textarea>
          </div>

          <!-- Code -->
          <div class="mb-3">
            <label for="post_code" class="form-label fw-semibold">Program Code (optional)</label>
            <textarea name="pCode" id="post_code" class="form-control font-monospace bg-light" rows="5" placeholder="Enter your program code if any"></textarea>
          </div>

          <!-- Image -->
          <div class="mb-4">
            <label for="pic" class="form-label fw-semibold">Select Your Picture</label>
            <input type="file" name="pic" id="pict" class="form-control" accept="image/*">
          </div>

          <!-- Buttons -->
          <div class="d-flex justify-content-end mt-3">
            <button type="submit" class="btn btn-success px-4 shadow-sm mx-3">
              <i class="fa fa-save"></i> Save Post
            </button>
            <button type="button" class="btn btn-outline-primary mx-3" data-dismiss="modal">
              <i class="fa fa-times-circle"></i> Cancel
            </button>
          </div>

        </form>
      </div>

    </div>
  </div>
</div>
<!-- End Post Modal -->

<!-- Scripts -->
<script src="https://code.jquery.com/jquery-3.7.1.min.js" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js" crossorigin="anonymous"></script>
<script src="JS/Myjs.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/2.1.2/sweetalert.min.js"></script>

<script>
$(document).ready(function(){
    let editStatus = false;
    $('#edit-profile-button').click(function(){
        if(editStatus === false){
            $("#profiledetail").hide();
            $("#profile-details").show();
            $("#edit-profile-button").text("Back");
            editStatus = true;
        } else {
            $("#profiledetail").show();
            $("#profile-details").hide();
            $("#edit-profile-button").text("Edit");
            editStatus = false;
        }
    });
});
</script>

<!-- Add Post AJAX -->
<script>
$(document).ready(function() {
  $("#add-post-form").on("submit", function(event) {
    event.preventDefault();

    let form = new FormData(this);

    $.ajax({
      url: "AddPostServlet",
      type: "POST",
      data: form,
      processData: false,
      contentType: false,
      success: function(data) {
        console.log("Post saved successfully!");
        console.log(data);

        if (data.trim() === "done") {
          swal({
            title: "Post",
            text: "Saved successfully!",
            icon: "success",
            button: "OK",
          });
        } else {
          swal({
            title: "Error!",
            text: "Something went wrong!",
            icon: "error",
            button: "Try again!",
          });
        }
        $("#add-post-modal").modal("hide");
      },
      error: function(jqXHR, textStatus, errorThrown) {
        console.error("Error:", errorThrown);
        swal({
          title: "Error!",
          text: "Something went wrong!",
          icon: "error",
          button: "Try again!",
        });
      }
    });
  });
});
</script>

<!-- Load Posts AJAX -->
<script>
function getPost(catId){
  $("#loader").show();
  $("#post-container").html("");

  $.ajax({
    url: "Load_post.jsp",
    type: "GET",
    data: { cid: catId },
    success: function(data, textStatus, jqXHR){
      console.log("Data loaded successfully");
      $("#loader").hide();
      $("#post-container").html(data);
    },
    error: function(jqXHR, textStatus, errorThrown){
      console.error("Error:", errorThrown);
      $("#loader").hide();
      $("#post-container").html("<h3 class='text-danger'>Failed to load posts. Please try again later.</h3>");
    }
  });
}
</script>

</body>
</html>
