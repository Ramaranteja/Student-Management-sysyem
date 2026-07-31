<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>


<%@ page import="java.util.List"%>
<%@ page import="com.Model.Student"%>

<%
List<Student> students=(List<Student>)request.getAttribute("students");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
background:#f4f7fc;
font-family:Arial,Helvetica,sans-serif;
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
margin-right:15px;
}

.hero{
background:linear-gradient(135deg,#0d6efd,#6f42c1);
color:white;
padding:40px;
border-radius:15px;
margin-top:25px;
box-shadow:0 5px 15px rgba(0,0,0,.3);
}

.card{
border:none;
border-radius:15px;
transition:.3s;
}

.card:hover{
transform:translateY(-8px);
}

.card h2{
font-weight:bold;
}

.table{
margin-bottom:0;
}

.footer{
background:#212529;
color:white;
padding:20px;
margin-top:40px;
text-align:center;
}

</style>

</head>
<body>

<!-- Navbar -->

<nav class="navbar navbar-expand-lg">

<div class="container">

<a class="navbar-brand" href="#">
Student Management System
</a>

<button class="navbar-toggler bg-light"
type="button"
data-bs-toggle="collapse"
data-bs-target="#menu">

<span class="navbar-toggler-icon"></span>

</button>

<div class="collapse navbar-collapse" id="menu">

<ul class="navbar-nav ms-auto">

<li class="nav-item">
<a class="nav-link" href="adminhome.jsp">Home</a>
</li>

<li class="nav-item">
<a class="nav-link" href="AddCourse.jsp">Add Course</a>
</li>

<li class="nav-item">
<a class="nav-link" href="ViewEnrollmentServlet">Enrollments</a>
</li>

<li class="nav-item">
<a class="nav-link" href="UploadResult.jsp">Results</a>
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

<h1>Welcome Admin</h1>

<p class="lead">

Manage Students, Courses, Enrollments and Results

</p>

</div>

</div>

<!-- Dashboard Cards -->

<div class="container mt-4">

<div class="row g-4">

<div class="col-md-3">

<div class="card bg-primary text-white shadow">

<div class="card-body text-center">

<h2><%= students!=null?students.size():0 %></h2>

<h5>Total Students</h5>

</div>

</div>

</div>

<!--<div class="col-md-3">

<div class="card bg-success text-white shadow">

<div class="card-body text-center">

<h2>10</h2>

<h5>Total Courses</h5>

</div>

</div>

</div>

<div class="col-md-3">

<div class="card bg-warning text-dark shadow">

<div class="card-body text-center">

<h2>35</h2>

<h5>Enrollments</h5>

</div>

</div>

</div>

<div class="col-md-3">

<div class="card bg-danger text-white shadow">

<div class="card-body text-center">

<h2>98%</h2>

<h5>Pass Rate</h5>

</div>

</div>

</div>

</div>

</div> -->

<!-- Student Table -->

<div class="container mt-5">

<div class="card shadow-lg">

<div class="card-header bg-dark text-white">

<h3 class="text-center">

Registered Students

</h3>

</div>

<div class="card-body">

<table class="table table-bordered table-hover">

<thead class="table-primary">

<tr>


<th>Username</th>
<th>First Name</th>
<th>Last Name</th>
<th>Actions</th>

</tr>

</thead>


<tbody>

<%
if(students!=null){

for(Student s:students){
%>

<tr>

<td><%=s.getUsername()%></td>
<td><%=s.getFirstname()%></td>
<td><%=s.getLastname()%></td>
<td>

<a href="EditStudentServlet?username=<%=s.getUsername()%>"
class="btn btn-warning btn-sm">
Edit
</a>

<a href="DeleteStudentServlet?username=<%=s.getUsername()%>"
class="btn btn-danger btn-sm"
onclick="return confirm('Are you sure you want to delete this student?');">
Delete
</a>

</td>

</tr>

<%
}

}
%>



</tbody>