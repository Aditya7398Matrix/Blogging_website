<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="java.sql.*"  %>
   <%@ page import="com.tech.blog.helper.Connectionprovide" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<% 
Connection con=Connectionprovide.getConnection();
%>
<h1> <%=con%></h1>
</body>
</html>