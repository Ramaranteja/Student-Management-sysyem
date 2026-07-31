<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
String username = (String)session.getAttribute("username");

if(username == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Course Enrollment</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
    background:#f4f7fa;
}

.navbar{
    background:linear-gradient(90deg,#0d6efd,#6610f2);
}

.navbar-brand{
    color:white !important;
    font-size:28px;
    font-weight:bold;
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
    border-radius:15px;
    margin-top:30px;
    margin-bottom:30px;
    text-align:center;
    box-shadow:0px 5px 15px rgba(0,0,0,.3);
}

.card{
    border:none;
    border-radius:15px;
    box-shadow:0px 5px 15px rgba(0,0,0,.2);
}

.btn-primary{
    width:100%;
    font-size:18px;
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

<nav class="navbar navbar-expand-lg">

<div class="container">

<a class="navbar-brand" href="#">Student Portal</a>

<button class="navbar-toggler bg-light"
type="button"
data-bs-toggle="collapse"
data-bs-target="#menu">

<span class="navbar-toggler-icon"></span>

</button>

<div class="collapse navbar-collapse" id="menu">

<ul class="navbar-nav ms-auto">

<li class="nav-item">
<a class="nav-link" href="home.jsp">Home</a>
</li>

<li class="nav-item">
<a class="nav-link" href="profile.jsp">Profile</a>
</li>

<li class="nav-item">
<a class="nav-link active" href="enroll.jsp">Enroll</a>
</li>

<li class="nav-item">
<a class="nav-link" href="results.jsp">Results</a>
</li>

<li class="nav-item">
<a class="nav-link text-warning" href="LogoutServlet">Logout</a>
</li>

</ul>

</div>

</div>

</nav>

<div class="container">

<div class="hero">

<h2>Course Registration</h2>

<p>Enroll in your preferred course and start learning.</p>

</div>

<div class="row justify-content-center">

<div class="col-md-8">

<div class="card">

<div class="card-header bg-primary text-white">

<h3 class="text-center">Enroll Course</h3>

</div>

<div class="card-body">

<form action="EnrollServlet" method="post">

<div class="mb-3">

<label class="form-label">Username</label>

<input type="text"
name="username"
class="form-control"
value="<%=username%>"
readonly>

</div>

<div class="mb-3">

<label class="form-label">Student Name</label>

<input type="text"
name="studentname"
class="form-control"
placeholder="Enter Student Name"
required>

</div>

<div class="mb-3">

<label class="form-label">Email</label>

<input type="email"
name="email"
class="form-control"
placeholder="Enter Email"
required>

</div>

<div class="mb-3">

<label class="form-label">Phone Number</label>

<input type="text"
name="phone"
class="form-control"
placeholder="Enter Phone Number"
required>

</div>

<div class="mb-3">

<label class="form-label">Course</label>

<select class="form-select" name="course" required>

<option value="">Select Course</option>

<option>Java Full Stack</option>
<option>Python Full Stack</option>
<option>Data Science</option>
<option>Artificial Intelligence</option>
<option>Machine Learning</option>
<option>Cloud Computing</option>

</select>

</div>

<div class="mb-3">

<label class="form-label">Batch</label>

<select class="form-select" name="batch">

<option>Morning</option>
<option>Afternoon</option>
<option>Evening</option>

</select>

</div>

<div class="mb-3">

<label class="form-label">Mode</label>

<div class="form-check">

<input class="form-check-input"
type="radio"
name="mode"
value="Online"
checked>

<label class="form-check-label">

Online

</label>

</div>

<div class="form-check">

<input class="form-check-input"
type="radio"
name="mode"
value="Offline">

<label class="form-check-label">

Offline

</label>

</div>

</div>

<button class="btn btn-primary">

Enroll Now

</button>

</form>

</div>

</div>

</div>

</div>

</div>

<div class="footer">

<h5>Student Management System</h5>

<p>© 2026 All Rights Reserved.</p>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>