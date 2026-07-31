<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
String username = (String) session.getAttribute("username");

if(username == null){
    response.sendRedirect("login.jsp");
    return;
}

String firstname = (String) session.getAttribute("firstname");
String lastname = (String) session.getAttribute("lastname");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>My Profile</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{

background:linear-gradient(135deg,#4e73df,#224abe);

min-height:100vh;

font-family:Segoe UI,sans-serif;

}

.profile-card{

margin-top:70px;

background:white;

border-radius:20px;

padding:40px;

box-shadow:0 15px 35px rgba(0,0,0,.2);

}

.profile-img{

width:140px;

height:140px;

border-radius:50%;

border:5px solid #0d6efd;

object-fit:cover;

}

.info{

font-size:18px;

padding:12px 0;

border-bottom:1px solid #e9ecef;

}

.label{

font-weight:bold;

color:#0d6efd;

}

.btn-custom{

border-radius:30px;

padding:10px 25px;

}

</style>

</head>

<body>

<nav class="navbar navbar-dark bg-dark">

<div class="container">

<a class="navbar-brand fw-bold" href="home.jsp">

🎓 Student Portal

</a>

<a href="Logoutservlet" class="btn btn-danger">

Logout

</a>

</div>

</nav>

<div class="container">

<div class="row justify-content-center">

<div class="col-md-7">

<div class="profile-card">

<div class="text-center">

<img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png"
class="profile-img">

<h2 class="mt-3">

<%= username %>

</h2>

<p class="text-muted">

Student Account

</p>

</div>

<hr>

<div class="info">

<span class="label">Username :</span>

<%= username %>

</div>

<div class="info">

<span class="label">First Name :</span>

<%= firstname!=null?firstname:"Not Available" %>

</div>

<div class="info">

<span class="label">Last Name :</span>

<%= lastname!=null?lastname:"Not Available" %>

</div>

<div class="info">

<span class="label">Status :</span>

<span class="badge bg-success">

Active

</span>

</div>

<div class="text-center mt-4">

<a href="home.jsp" class="btn btn-primary btn-custom">

Home

</a>

<a href="Logoutservlet" class="btn btn-danger btn-custom">

Logout

</a>

</div>

</div>

</div>

</div>

</div>

</body>

</html>