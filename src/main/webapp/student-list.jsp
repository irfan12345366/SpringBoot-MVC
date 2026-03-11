<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student List</title>
<script type="text/javascript">
 	function deleteConfirm(){
 		return confirm("Are you sure !! want to delete it?")
 	}


</script>

<style>

body{
    margin:0;
    font-family: Arial, sans-serif;
    background-color:#eef2f7;
}

/* Navbar */

.navbar{
    background-color:#2c3e50;
    padding:15px;
}

.navbar a{
    color:white;
    text-decoration:none;
    margin-right:25px;
    font-size:18px;
    font-weight:bold;
}

.navbar a:hover{
    color:#f1c40f;
}

/* Page Title */

h2{
    text-align:center;
    margin-top:30px;
}

/* Table */

table{
    width:90%;
    margin:30px auto;
    border-collapse:collapse;
    background:white;
    box-shadow:0px 0px 10px gray;
}

th{
    background-color:#34495e;
    color:white;
    padding:12px;
}

td{
    padding:10px;
    text-align:center;
}

tr:nth-child(even){
    background-color:#f2f2f2;
}

tr:hover{
    background-color:#e6e6e6;
}

/* Buttons */

.update-btn, .delete-btn{
    display:inline-block;
    padding:6px 12px;
    text-decoration:none;
    border-radius:4px;
    color:white;
    margin:2px;
}

.update-btn{
    background-color:#3498db;
}

.update-btn:hover{
    background-color:#2980b9;
}

.delete-btn{
    background-color:#e74c3c;
}

.delete-btn:hover{
    background-color:#c0392b;
}
</style>

</head>

<body>

<!-- Navbar -->

<div class="navbar">
    <a href="/">Home</a>
    <a href="/enrollment-form">Enroll Student</a>
    <a href="/Student-list">Student List</a>
</div>

<h2>All Enrolled Students</h2>

<table>

<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Email</th>
    <th>Qualification</th>
    <th>Course</th>
    <th>Gender</th>
    <th>Timings</th>
    <th>Address</th>
    <th>Course Duration</th>
    <th>Mobile Number</th>
    <th>Action</th>
</tr>

<c:forEach var="student" items="${students}">
<tr>
    <td>${student.id}</td>
    <td>${student.name}</td>
    <td>${student.email}</td>
    <td>${student.qualification}</td>
    <td>${student.course}</td>
    <td>${student.gender}</td>
    <td>${student.timings}</td>
    <td>${student.address}</td>
    <td>${student.courseDuration}</td>
    <td>${student.mobileNo}</td>

    <td>
        <a href="edit?id=${student.id}" class="update-btn">Update</a>
        <a href="delete?id=${student.id}" class="delete-btn" onclick="return deleteConfirm()">Delete</a>
    </td>

</tr>
</c:forEach>
<tr>
<c:if test="${students==null or students.isEmpty()}">
<td style="text-align:center" colspan="11"> No Student Found</td>
</c:if>
</tr>

</table>

</body>
</html>