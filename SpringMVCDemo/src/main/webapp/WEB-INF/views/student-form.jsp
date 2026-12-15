<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<h1>Student Form</h1>
<hr>
<form:form action="process" modelAttribute="theStudent" method="post">
<table>
<tr>
<td>Enter FirstName: </td>
<td><form:input path="firstName"/></td>
</tr>

<tr>
<td>Enter LastName: </td>
<td><form:input path="lastName"/></td>
</tr>

<tr>
<td>Select Country: </td>
<td><form:select path="country">
<form:options items="${theStudent.countryOptions}"/>
</form:select>
</td>
</tr>

<tr>
<td>Select Language: </td>
<td><form:radiobutton path="language" value="java"/>Java
<form:radiobutton path="language" value="Spring"/>Spring
<form:radiobutton path="language" value="SB"/>SpringBoot
</td>
</tr>

<tr>
<td>Select Operating System: </td>
<td>
<form:checkbox path="operatingSystems" value="windows"/>windows
<form:checkbox path="operatingSystems" value="Mac"/>Mac
<form:checkbox path="operatingSystems" value="Linux"/>Linux
</td>
</tr>

<tr>
<td></td>
<td><form:button value="Submit">Submit</form:button>
</td>
</tr>
</table>
</form:form>
</body>
</html>