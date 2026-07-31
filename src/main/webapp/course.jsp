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
<title>Courses</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
background:#f5f7fa;
font-family:'Segoe UI',sans-serif;
}

.hero{
height:300px;
background:linear-gradient(rgba(0,0,0,.65),rgba(0,0,0,.65)),
url("https://images.unsplash.com/photo-1522202176988-66273c2fd55f?auto=format&fit=crop&w=1600&q=80");
background-size:cover;
background-position:center;
display:flex;
align-items:center;
justify-content:center;
color:white;
text-align:center;
}

.course-card{
border:none;
border-radius:18px;
overflow:hidden;
transition:.4s;
box-shadow:0 8px 20px rgba(0,0,0,.12);
}

.course-card:hover{
transform:translateY(-8px);
box-shadow:0 15px 30px rgba(0,0,0,.18);
}

.course-card img{
height:200px;
object-fit:cover;
}

.badge-course{
background:#0d6efd;
font-size:14px;
}

.btn-enroll{
border-radius:25px;
}

.section-title{
font-weight:bold;
color:#0d6efd;
margin-bottom:40px;
}

</style>

</head>

<body>
<%
String msg = (String)request.getAttribute("msg");

if(msg != null){
%>

<div class="container mt-3">

<div class="alert alert-success alert-dismissible fade show">

<strong><%=msg %></strong>

<button type="button"
class="btn-close"
data-bs-dismiss="alert"></button>

</div>

</div>

<%
}
%>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">

<div class="container">

<a class="navbar-brand fw-bold" href="home.jsp">
🎓 Student Portal
</a>

<button class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#menu">
<span class="navbar-toggler-icon"></span>
</button>

<div class="collapse navbar-collapse" id="menu">

<ul class="navbar-nav ms-auto">

<li class="nav-item">
<a class="nav-link" href="home.jsp">Home</a>
</li>

<li class="nav-item">
<a class="nav-link active" href="courses.jsp">Courses</a>
</li>

<li class="nav-item">
<a class="nav-link" href="profile.jsp">Profile</a>
</li>

<li class="nav-item">
<a class="nav-link" href="Logoutservlet">Logout</a>
</li>

</ul>

</div>

</div>

</nav>

<!-- Hero -->

<section class="hero">

<div>

<h1>Explore Our Professional Courses</h1>

<p>Upskill yourself and build your dream career.</p>

</div>

</section>

<!-- Courses -->

<div class="container py-5">

<h2 class="text-center section-title">
Popular Courses
</h2>

<div class="row g-4">

<!-- Java -->

<div class="col-md-3">

<div class="card course-card">

<img src="https://images.unsplash.com/photo-1515879218367-8466d910aaa4?auto=format&fit=crop&w=800&q=80">

<div class="card-body">

<h5>Java Full Stack</h5>

<span class="badge badge-course mb-2">
6 Months
</span>

<p>
Learn Core Java, Advanced Java, Spring Boot, Hibernate, REST APIs and MySQL.
</p>

<p><b>Trainer:</b> Expert Faculty</p>

<p><b>Fee:</b> ₹25,000</p>

<a href="enroll.jsp" class="btn btn-primary btn-enroll w-100">
Enroll Now
</a>

</div>

</div>

</div>

<!-- Python -->

<div class="col-md-3">

<div class="card course-card">

<img src="https://images.unsplash.com/photo-1526379095098-d400fd0bf935?auto=format&fit=crop&w=800&q=80">

<div class="card-body">

<h5>Python Full Stack</h5>

<span class="badge badge-course mb-2">
5 Months
</span>

<p>
Master Python, Django, REST APIs, Bootstrap and PostgreSQL.
</p>

<p><b>Trainer:</b> Senior Mentor</p>

<p><b>Fee:</b> ₹22,000</p>

<a href="enroll.jsp" class="btn btn-success btn-enroll w-100">
Enroll Now
</a>

</div>

</div>

</div>

<!-- Data Science -->

<div class="col-md-3">

<div class="card course-card">

<img src="https://images.unsplash.com/photo-1551288049-bebda4e38f71?auto=format&fit=crop&w=800&q=80">

<div class="card-body">

<h5>Data Science</h5>

<span class="badge badge-course mb-2">
7 Months
</span>

<p>
Python, Machine Learning, Deep Learning and Power BI.
</p>

<p><b>Trainer:</b> Industry Expert</p>

<p><b>Fee:</b> ₹30,000</p>

<a href="enroll.jsp" class="btn btn-warning w-100">
Enroll Now
</a>

</div>

</div>

</div>

<!-- AI -->

<div class="col-md-3">

<div class="card course-card">

<img src="https://images.unsplash.com/photo-1677442136019-21780ecad995?auto=format&fit=crop&w=800&q=80">

<div class="card-body">

<h5>Artificial Intelligence</h5>

<span class="badge badge-course mb-2">
8 Months
</span>

<p>
Learn AI, Neural Networks, NLP and Generative AI.
</p>

<p><b>Trainer:</b> AI Specialist</p>

<p><b>Fee:</b> ₹35,000</p>

<a href="enroll.jsp" class="btn btn-danger w-100">
Enroll Now
</a>

</div>

</div>

</div>

<!-- Cloud -->

<div class="col-md-3">

<div class="card course-card">

<img src="https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=800&q=80">

<div class="card-body">

<h5>AWS Cloud</h5>

<span class="badge badge-course mb-2">
4 Months
</span>

<p>
AWS EC2, S3, Lambda, IAM and Cloud Deployment.
</p>

<p><b>Trainer:</b> AWS Certified</p>

<p><b>Fee:</b> ₹18,000</p>

<a href="enroll.jsp" class="btn btn-primary w-100">
Enroll Now
</a>

</div>

</div>

</div>

<!-- React -->

<div class="col-md-3">

<div class="card course-card">

<img src="https://images.unsplash.com/photo-1633356122544-f134324a6cee?auto=format&fit=crop&w=800&q=80">

<div class="card-body">

<h5>React JS</h5>

<span class="badge badge-course mb-2">
3 Months
</span>

<p>
Modern frontend development using React and Redux.
</p>

<p><b>Trainer:</b> Frontend Expert</p>

<p><b>Fee:</b> ₹15,000</p>

<a href="enroll.jsp" class="btn btn-success w-100">
Enroll Now
</a>

</div>

</div>

</div>

<!-- DevOps -->

<div class="col-md-3">

<div class="card course-card">

<img src="https://images.unsplash.com/photo-1558494949-ef010cbdcc31?auto=format&fit=crop&w=800&q=80">

<div class="card-body">

<h5>DevOps</h5>

<span class="badge badge-course mb-2">
5 Months
</span>

<p>
Docker, Kubernetes, Jenkins, GitHub Actions and CI/CD.
</p>

<p><b>Trainer:</b> DevOps Engineer</p>

<p><b>Fee:</b> ₹24,000</p>

<a href="enroll.jsp" class="btn btn-dark w-100">
Enroll Now
</a>

</div>

</div>

</div>

<!-- Cyber Security -->

<div class="col-md-3">

<div class="card course-card">

<img src="https://images.unsplash.com/photo-1510511459019-5dda7724fd87?auto=format&fit=crop&w=800&q=80">

<div class="card-body">

<h5>Cyber Security</h5>

<span class="badge badge-course mb-2">
6 Months
</span>

<p>
Ethical Hacking, Network Security and Penetration Testing.
</p>

<p><b>Trainer:</b> Security Analyst</p>

<p><b>Fee:</b> ₹28,000</p>

<a href="enroll.jsp" class="btn btn-danger w-100">
Enroll Now
</a>

</div>

</div>

</div>

</div>

</div>

<!-- Footer -->

<footer class="bg-primary text-white text-center p-3">

© 2026 Student Portal | All Rights Reserved

</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>