<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>

<!DOCTYPE html>

<html>
<head>
<meta charset="UTF-8">
<title>Edit Student Form</title>

<style>

/* BODY */

body{
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg,#667eea,#764ba2);
    margin:0;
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

/* FORM */

.form-container{
    width:420px;
    margin:40px auto;
    background:white;
    padding:25px;
    border-radius:8px;
    box-shadow:0px 10px 25px rgba(0,0,0,0.8);
}

.title{
    text-align:center;
    margin-bottom:20px;
}

table{
    width:100%;
}

td{
    padding:8px;
}

input[type=text], select{
    width:100%;
    padding:6px;
    border:1px solid #ccc;
    border-radius:4px;
}

input[type=submit]{
    width:100%;
    background:#007BFF;
    color:white;
    border:none;
    padding:10px;
    border-radius:5px;
    cursor:pointer;
}

input[type=submit]:hover{
    background:#0056b3;
}

.success{
    color:green;
    font-weight:bold;
    text-align:center;
}

</style>

</head>

<body>

<!-- NAVBAR -->

<div class="navbar">
<ul>
<li><a href="/">Home</a></li>
<li><a href="/enrollment-form">Enroll Student</a></li>
<li><a href="/student-list">Student List</a></li>
<li><a href="/about">About</a>
</ul>
</div>

<!-- FORM -->

<div class="form-container">

<h3 style="color:green;text-align:center">${msg}</h3>
<h2>Edit Student Form</h2>

<h2 class="title">Student Enrollment Form</h2>

<form:form action="update" modelAttribute="student" method="post">

<table>
<tr>
<td>Enter ID :</td>
<td><form:input path="id"/></td>
</tr>


<tr>
<td>Name :</td>
<td><form:input path="name"/></td>
</tr>

<tr>
<td>Email :</td>
<td><form:input path="email"/></td>
</tr>

<tr>
<td>Qualification :</td>
<td>
<form:select path="qualification">
<form:option value="BCA">BCA</form:option>
<form:option value="BCS">BCS</form:option>
<form:option value="MCA">MCA</form:option>
<form:option value="MCS">MCS</form:option>
<form:option value="BTECH">BTECH</form:option>
<form:option value="BSC">BSC</form:option>
<form:option value="BE">BE</form:option>
</form:select>
</td>
</tr>

<tr>
<td>Gender :</td>
<td>
<form:radiobutton path="gender" value="Male"/> Male
<form:radiobutton path="gender" value="Female"/> Female
</td>
</tr>

<tr>
<td>Course :</td>
<td>
<form:select path="course">
<form:option value="Full Stack Java">Full Stack Java</form:option>
<form:option value="Full Stack Python">Full Stack Python</form:option>
<form:option value="Spring Boot Microservices">Spring Boot Microservices</form:option>
<form:option value="Core Java">Core Java</form:option>
<form:option value="Python With Sql">Python With Sql</form:option>
<form:option value="Core Python">Core Python</form:option>
<form:option value="Web Development">Web Development</form:option>
</form:select>
</td>
</tr>

<tr>
<td>Timing :</td>
<td>
<form:checkbox path="timings" value="Morning"/> Morning
<form:checkbox path="timings" value="Afternoon"/> Afternoon
<form:checkbox path="timings" value="Evening"/> Evening
</td>
</tr>

<tr>
<td>Address :</td>
<td><form:input path="address"/></td>
</tr>

<tr>
<td>Mobile :</td>
<td><form:input path="mobileNo"/></td>
</tr>

</table>

<br>

<input type="submit" value="Update Student">

</form:form>

</div>

</body>
</html>
