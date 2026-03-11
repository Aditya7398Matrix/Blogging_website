<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import ="java.sql.*" %>
<%@ page import="com.tech.blog.helper.Connectionprovide" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>TechInfo Blog - Home</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css" crossorigin="anonymous">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">

<style>
body {
  font-family: 'Roboto', sans-serif;
  background-color: #f8f9fb;
}

/* Navbar */
.navbar {
  background: linear-gradient(135deg, #667eea, #764ba2);
  box-shadow: 0 4px 12px rgba(0,0,0,0.1);
}

.navbar a.nav-link, .navbar-brand {
  color: #fff !important;
  font-weight: 500;
  transition: 0.3s;
}

.navbar a.nav-link:hover {
  color: #ffd700 !important;
}

/* Banner / Jumbotron */
.banner-background {
  min-height: 90vh;
  display: flex;
  align-items: center;
  justify-content: center;
  text-align: center;
  position: relative;
  overflow: hidden;
  color: white;
  background: linear-gradient(135deg, #667eea, #764ba2);
}

.banner-background::before {
  content: '';
  position: absolute;
  width: 400px;
  height: 400px;
  background: rgba(255,255,255,0.1);
  border-radius: 50%;
  top: -200px;
  right: -100px;
  animation: float 8s ease-in-out infinite;
}

@keyframes float {
  0%, 100% { transform: translateY(0px); }
  50% { transform: translateY(30px); }
}

.banner-content h1 {
  font-size: 3rem;
  font-weight: 700;
  text-shadow: 2px 2px 6px rgba(0,0,0,0.3);
  margin-bottom: 20px;
}

.banner-content p {
  font-size: 1.2rem;
  line-height: 1.8;
  text-shadow: 1px 1px 2px rgba(0,0,0,0.2);
  margin-bottom: 15px;
}

.banner-content .btn {
  margin: 10px;
  padding: 12px 35px;
  font-weight: 600;
  border-radius: 30px;
  background: linear-gradient(135deg, #ffd700, #ff8c00);
  color: #fff;
  border: none;
  box-shadow: 0 5px 15px rgba(0,0,0,0.2);
  transition: all 0.3s ease;
}

.banner-content .btn:hover {
  transform: translateY(-3px);
  box-shadow: 0 8px 25px rgba(0,0,0,0.3);
}

/* Cards */
.card {
  border: none;
  border-radius: 15px;
  box-shadow: 0 5px 20px rgba(0,0,0,0.08);
  transition: all 0.3s ease;
  overflow: hidden;
  margin-bottom: 30px;
}

.card:hover {
  transform: translateY(-10px);
  box-shadow: 0 15px 40px rgba(0,0,0,0.15);
}

.card-title {
  color: #667eea;
  font-weight: 600;
  margin-bottom: 15px;
}

.card-text {
  color: #555;
  line-height: 1.6;
}

.card .btn-primary {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  border: none;
  border-radius: 25px;
  padding: 8px 25px;
  transition: all 0.3s ease;
}

.card .btn-primary:hover {
  transform: scale(1.05);
  box-shadow: 0 5px 15px rgba(102,126,234,0.4);
}

.container > .row {
  margin-top: 50px;
}

.fa {
  margin-right: 8px;
}
</style>
</head>

<body>
<!--Navbar section-->
<%@include file="Normal_navbar.jsp"%>

<!-- Banner -->
<div class="banner-background">
  <div class="banner-content container">
    <h1>Welcome to TechInfo Blog</h1>
    <p><span class="fa fa-terminal"></span>Talk is cheap. Show me the code. Innovation comes from building and experimenting. – Linus Torvalds</p>
    <p><span class="fa fa-terminal"></span>Your most unhappy customers are your greatest source of learning. – Bill Gates</p>
    <div>
      <button class="btn">Start! It's Free</button>
      <a href="LoginFirst.jsp" class="btn">Login <span class="fa fa-user-circle-o fa-spin"></span></a>
    </div>
  </div>
</div>

<!-- Cards Section -->
<div class="container">
  <div class="row">
    <div class="col-md-4">
      <div class="card">
        <div class="card-body">
          <h5 class="card-title">Java Programming</h5>
          <p class="card-text">Learn the fundamentals of Java programming with practical examples and exercises.</p>
          <a href="#" class="btn btn-primary">Read More</a>
        </div>
      </div>
    </div>
    <div class="col-md-4">
      <div class="card">
        <div class="card-body">
          <h5 class="card-title">Web Development</h5>
          <p class="card-text">Explore HTML, CSS, and JavaScript to create stunning websites from scratch.</p>
          <a href="#" class="btn btn-primary">Read More</a>
        </div>
      </div>
    </div>
    <div class="col-md-4">
      <div class="card">
        <div class="card-body">
          <h5 class="card-title">Spring Boot</h5>
          <p class="card-text">Build robust and scalable backend applications with Spring Boot and Java.</p>
          <a href="#" class="btn btn-primary">Read More</a>
        </div>
      </div>
    </div>
  </div>
</div>

<!-- Scripts -->
<script src="https://code.jquery.com/jquery-3.7.1.min.js" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js" crossorigin="anonymous"></script>
<script src="JS/Myjs.js"></script>
</body>
</html>
