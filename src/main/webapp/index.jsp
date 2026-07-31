<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Student Registration</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
background:#f4f4f4;
font-family:Arial,sans-serif;
}

.hero{
height:300px;
background:linear-gradient(rgba(0,0,0,.6),rgba(0,0,0,.6)),
url("https://images.unsplash.com/photo-1523050854058-8df90110c9f1?auto=format&fit=crop&w=1600&q=80");
background-size:cover;
display:flex;
justify-content:center;
align-items:center;
color:white;
text-align:center;
}

.registration{
background:linear-gradient(rgba(0,0,0,.6),rgba(0,0,0,.6)),
url("https://images.unsplash.com/photo-1541339907198-e08756dedf3f?auto=format&fit=crop&w=1600&q=80");
background-size:cover;
padding:60px 0;
}

.card{
background:rgba(255,255,255,.95);
border-radius:15px;
}
</style>

</head>
<body>

<!-- Navbar -->

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">

<div class="container">

<a class="navbar-brand" href="#">
🎓 Student Portal
</a>

<button class="navbar-toggler"
data-bs-toggle="collapse"
data-bs-target="#menu">

<span class="navbar-toggler-icon"></span>

</button>

<div class="collapse navbar-collapse" id="menu">

<ul class="navbar-nav ms-auto">

<li class="nav-item"><a class="nav-link" href="#">Home</a></li>

<li class="nav-item"><a class="nav-link" href="#">About</a></li>

<li class="nav-item"><a class="nav-link" href="#">Contact</a></li>

</ul>

</div>

</div>

</nav>

<!-- Hero -->

<section class="hero">

<div>

<h1>Student Registration Portal</h1>

<p>Welcome to the Admission System</p>

</div>

</section>

<!-- Registration -->

<section class="registration">

<div class="container">

<div class="row justify-content-center">

<div class="col-md-6">

<div class="card shadow">

<div class="card-header bg-primary text-white text-center">

<h3>Student Registration</h3>

</div>

<div class="card-body">

<form action="Registartionservelt" method="post">

<input
type="text"
name="username"
class="form-control mb-3"
placeholder="Username"
required>

<input
type="text"
name="firstname"
class="form-control mb-3"
placeholder="First Name"
required>

<input
type="text"
name="lastname"
class="form-control mb-3"
placeholder="Last Name"
required>

<input
type="password"
name="password"
class="form-control mb-3"
placeholder="Password"
required>

<input
type="password"
name="confirmpassword"
class="form-control mb-3"
placeholder="Confirm Password"
required>

<button
type="submit"
class="btn btn-primary w-100">

Register

</button>
<a href="./login.jsp">Already Registered</a>

</form>

</div>

</div>

</div>

</div>

</div>

</section>

<!-- Footer -->

<footer class="bg-primary text-white text-center p-3">

© 2026 Student Registration Portal | All Rights Reserved

</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>