<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
    String username = (String) session.getAttribute("username");

    if(username == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Student Portal</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
    background:#f4f7fc;
}

/* Navbar */

.navbar{
    background:linear-gradient(90deg,#0d6efd,#6610f2);
}

/* Hero */

.hero{

height:350px;

background:
linear-gradient(rgba(0,0,0,.5),rgba(0,0,0,.5)),
url("https://images.unsplash.com/photo-1523050854058-8df90110c9f1?auto=format&fit=crop&w=1600&q=80");

background-size:cover;
background-position:center;

display:flex;
justify-content:center;
align-items:center;

color:white;
text-align:center;

}

/* Cards */

.card{

transition:.3s;

}

.card:hover{

transform:translateY(-8px);

}

/* Footer */

footer{

background:linear-gradient(90deg,#0d6efd,#6610f2);

color:white;

padding:20px;

margin-top:40px;

}

</style>

</head>

<body>
<%
String msg = (String)request.getAttribute("msg");

if(msg != null){
%>

<script>

alert("<%=msg%>");

</script>

<%
}
%>

<!-- Navbar -->

<nav class="navbar navbar-expand-lg navbar-dark">

<div class="container">

<a class="navbar-brand fw-bold" href="#">

🎓 Student Portal

</a>

<button class="navbar-toggler"
data-bs-toggle="collapse"
data-bs-target="#menu">

<span class="navbar-toggler-icon"></span>

</button>

<div class="collapse navbar-collapse" id="menu">

<ul class="navbar-nav ms-auto">

<li class="nav-item">
<a class="nav-link" href="#">Home</a>
</li>

<li class="nav-item">
<a class="nav-link" href="./profile.jsp">Profile</a>
</li>

<li class="nav-item">
<a class="nav-link" href="./course.jsp">Courses</a>
</li>

<li class="nav-item">
<a class="nav-link" href="#">Results</a>
</li>

<li class="nav-item">
<a class="nav-link" href="./Logoutservlet">Logout</a>
</li>

</ul>

</div>

</div>

</nav>

<!-- Hero -->

<section class="hero">

<div>

<h1>Welcome <%= username %></h1>

<p>Student Management Portal</p>

</div>

</section>

<!-- Carousel -->

<div class="container mt-5">

<div id="collegeCarousel"
class="carousel slide"
data-bs-ride="carousel">

<div class="carousel-inner">

<div class="carousel-item active">

<img src="https://images.unsplash.com/photo-1562774053-701939374585?auto=format&fit=crop&w=1200&q=80"
class="d-block w-100 rounded"
height="400">

</div>

<div class="carousel-item">

<img src="https://images.unsplash.com/photo-1523240795612-9a054b0db644?auto=format&fit=crop&w=1200&q=80"
class="d-block w-100 rounded"
height="400">

</div>

<div class="carousel-item">

<img src="https://images.unsplash.com/photo-1541339907198-e08756dedf3f?auto=format&fit=crop&w=1200&q=80"
class="d-block w-100 rounded"
height="400">

</div>

</div>

<button class="carousel-control-prev"
type="button"
data-bs-target="#collegeCarousel"
data-bs-slide="prev">

<span class="carousel-control-prev-icon"></span>

</button>

<button class="carousel-control-next"
type="button"
data-bs-target="#collegeCarousel"
data-bs-slide="next">

<span class="carousel-control-next-icon"></span>

</button>

</div>

</div>

<!-- Cards -->

<div class="container mt-5">

<div class="row g-4">

<div class="col-md-4">

<div class="card shadow">

<div class="card-body text-center">

<h4>👤 Profile</h4>

<p>View your profile details.</p>

<a href="./profile.jsp"><button class="btn btn-primary">
Open
</button></a>

</div>

</div>

</div>

<div class="col-md-4">

<div class="card shadow">

<div class="card-body text-center">

<h4>📚 Courses</h4>

<p>View enrolled courses.</p>

<a href="./course.jsp"><button class="btn btn-success">
Open
</button></a>

</div>

</div>

</div>

<div class="col-md-4">

<div class="card shadow">

<div class="card-body text-center">

<h4>📊 Results</h4>

<p>Check semester results.</p>

<button class="btn btn-warning">
Open
</button>

</div>

</div>

</div>

<div class="col-md-4">

<div class="card shadow">

<div class="card-body text-center">

<h4>📅 Attendance</h4>

<p>View attendance details.</p>

<button class="btn btn-info">
Open
</button>

</div>

</div>

</div>

<div class="col-md-4">

<div class="card shadow">

<div class="card-body text-center">

<h4>📖 Library</h4>

<p>Check library books.</p>

<button class="btn btn-secondary">
Open
</button>

</div>

</div>

</div>

<div class="col-md-4">

<div class="card shadow">

<div class="card-body text-center">

<h4>💳 Fees</h4>

<p>Pay your semester fees.</p>

<button class="btn btn-danger">
Open
</button>

</div>

</div>

</div>

</div>

</div>

<!-- Footer -->

<footer class="text-center">

<h5>Student Portal</h5>

<p>

Welcome to the College Student Management System

</p>

<p>

© 2026 All Rights Reserved

</p>

</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>