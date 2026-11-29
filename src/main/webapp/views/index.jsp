<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Welcome</title>
</head>
<body>
<h1>${msg}</h1>
<h3>Student Registration Form</h3>

<form:form action="save" modelAttribute="student" method="post">

    <table>
<%--        Name--%>
        <tr>
            <td>Name:</td>
            <td><form:input path="name"/></td>
        </tr>
<%--        Email--%>
        <tr>
            <td>Email:</td>
            <td><form:input path="email"/></td>
        </tr>
<%--        Gender--%>
        <tr>
            <td>Gender:</td>
            <td>
                <form:radiobutton path="gender" value="Male"/> Male
                <form:radiobutton path="gender" value="Female"/> Female
            </td>
        </tr>
<%--      Course--%>
        <tr>
            <td>Course:</td>
            <td>
                <form:select path="course">
                    <form:option value="">-Select-</form:option>
                    <form:options items="${course}"/>
                </form:select>
            </td>
        </tr>
<%--        Timings--%>
        <tr>
            <td>Timings:</td>
            <td>
                <form:checkboxes items="${time}" path="timings"/>
            </td>
        </tr>
<%--        Input--%>
        <tr>
            <td></td>
            <td>
                <input type="submit" value="Save"/>
            </td>
        </tr>

    </table>
</form:form>
<a href="viewStudents">View Students</a>
</body>
</html>

