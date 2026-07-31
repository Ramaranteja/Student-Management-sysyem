<%@page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@page import="com.Model.Student"%>

<%
Student s=(Student)request.getAttribute("student");

if(s==null){
    response.sendRedirect("Adminhome");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Edit Student</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

body{
background:#f4f7fc;
font-family:Arial,sans-serif;
}

.navbar{
background:linear-gradient(90deg,#0d6efd,#6610f2);
}

.navbar-brand{
font-size:28px;
font-weight:bold;
color:white !important;
}

.nav-link{
color:white !important;
font-weight:bold;
margin-left:15px;
}

.hero{
background:linear-gradient(135deg,#0d6efd,#6f42c1);
color:white;
padding:40px;
margin-top:25px;
border-radius:15px;
box-shadow:0px 5px 15px rgba(0,0,0,.3);
}

.card{
margin-top:30px;
border:none;
border-radius:15px;
box-shadow:0px 5px 15px rgba(0,0,0,.2);
}

.card-header{
background:#ffc107;
font-size:24px;
font-weight:bold;
text-align:center;
}

.form-label{
font-weight:bold;
}

.btn{
width:150px;
}

.footer{
background:#212529;
color:white;
padding:20px;
margin-top:50px;
text-align:center;
}

</style>

</head>

<body>

<!-- Navbar -->

<nav class="navbar navbar-expand-lg">

<div class="container">

<a class="navbar-brand" href="#">Student Management System</a>

<button class="navbar-toggler bg-light"
type="button"
data-bs-toggle="collapse"
data-bs-target="#menu">

<span class="navbar-toggler-icon"></span>

</button>

<div class="collapse navbar-collapse" id="menu">

<ul class="navbar-nav ms-auto">

<li class="nav-item">
<a class="nav-link" href="Adminhome">Home</a>
</li>

<li class="nav-item">
<a class="nav-link" href="Adminhome">Students</a>
</li>

<li class="nav-item">
<a class="nav-link" href="#">Courses</a>
</li>

<li class="nav-item">
<a class="nav-link" href="#">Results</a>
</li>

<li class="nav-item">
<a class="nav-link text-warning" href="AdminLogoutServlet">
Logout
</a>
</li>

</ul>

</div>

</div>

</nav>

<!-- Hero -->

<div class="container">

<div class="hero text-center">

<h2><i class="bi bi-pencil-square"></i> Edit Student Details</h2>

<p>Update the student information below.</p>

</div>

</div>

<!-- Form -->

<div class="container">

<div class="row justify-content-center">

<div class="col-lg-7">

<div class="card">

<div class="card-header">

Edit Student

</div>

<div class="card-body">

<form action="UpdateStudentServlet" method="post">

<div class="mb-3">

<label class="form-label">

<i class="bi bi-person-fill"></i>

Username

</label>

<input
type="text"
class="form-control"
name="username"
value="<%=s.getUsername()%>"
readonly>

</div>

<div class="mb-3">

<label class="form-label">

<i class="bi bi-person"></i>

First Name

</label>

<input
type="text"
class="form-control"
name="firstname"
value="<%=s.getFirstname()%>"
required>

</div>

<div class="mb-3">

<label class="form-label">

<i class="bi bi-person"></i>

Last Name

</label>

<input
type="text"
class="form-control"
name="lastname"
value="<%=s.getLastname()%>"
required>

</div>

<div class="mb-3">

<label class="form-label">

<i class="bi bi-lock-fill"></i>

Password

</label>

<input
type="password"
class="form-control"
name="password"
value="<%=s.getPassword()%>"
required>

</div>

<div class="text-center">

<button
type="submit"
class="btn btn-success">

<i class="bi bi-check-circle"></i>

Update

</button>

<a
href="Adminhome"
class="btn btn-secondary">

<i class="bi bi-arrow-left"></i>

Cancel

</a>

</div>

</form>

</div>

</div>

</div>

</div>

</div>

<!-- Footer -->

<div class="footer">

<h5>Student Management System</h5>

<p>© 2026 All Rights Reserved.</p>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>