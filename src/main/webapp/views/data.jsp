<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Students Form Details</title>
</head>
<body>
<a href="/">Add Students</a>
<table border="1">
<%--    heading--%>
    <thead>
    <tr>
        <td>S.no</td>
        <td>Name</td>
        <td>Email</td>
        <td>Gender</td>
        <td>Course</td>
        <td>Timings</td>
    </tr>
    </thead>
    <tbody>
       <c:forEach items="${students}" var="student" varStatus="index">
        <tr>
            <td>${index.count}</td>
            <td>${student.name}</td>
            <td>${student.email}</td>
            <td>${student.gender}</td>
            <td>${student.course}</td>
            <td>${student.timings}</td>
        </tr>
       </c:forEach>
    </tbody>
</table>
</body>
</html>
