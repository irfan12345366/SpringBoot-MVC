<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>
<head>
<meta charset="UTF-8">
<title>Home - Student Management System</title>

<style>

body{
font-family: Arial, sans-serif;
margin:0;
background: linear-gradient(135deg,#667eea,#764ba2);
}

/* NAVBAR */

.navbar{
background:#1e1e2f;
padding:15px;
}

.navbar ul{
list-style:none;
margin:0;
padding:0;
display:flex;
justify-content:center;
}

.navbar ul li{
margin:0 20px;
}

.navbar ul li a{
text-decoration:none;
color:white;
font-size:18px;
padding:8px 15px;
border-radius:5px;
}

.navbar ul li a:hover{
background:#007BFF;
}

/* HOME CONTENT */

.home-container{
text-align:center;
margin-top:120px;
color:white;
}

.home-container h1{
font-size:40px;
margin-bottom:20px;
}

.home-container p{
font-size:18px;
margin-bottom:30px;
}

.btn{
text-decoration:none;
background:#007BFF;
color:white;
padding:12px 25px;
margin:10px;
border-radius:6px;
font-size:16px;
display:inline-block;
}

.btn:hover{
background:#0056b3;
}

</style>

</head>

<body>

<!-- NAVBAR -->

<div class="navbar">
<ul>
<li><a href="/">Home</a></li>
<li><a href="/enrollment-form">Enroll Student</a></li>
<li><a href="/student-list">Students List</a></li>
<li><a href="about">About</a></li>
</ul>
</div>

<!-- HOME CONTENT -->

<div class="home-container">

<h1>Student Management System</h1>

<p>Welcome to the Student Enrollment Application</p>

<a href="enrollment-form" class="btn">Enroll New Student</a>



</div>

</body>
</html>
