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
	<h1>CRM</h1>
	<hr>
	<form:form action="saveCustomer" modelAttribute="theCustomer" method="post">
	<table>
	<tr>
	<form:hidden path="id"/>
	</tr>
	
	<tr>
	<td>Enter FirstName: </td>
	<td><form:input path="firstName"/></td>
	</tr>
	
	<tr>
	<td>Enter LastName:</td>
	<td><form:input path="lastName"/></td>
	</tr>
	
	<tr>
	<td>Enter your Email</td>
	<td><form:input path="email"/></td>
	</tr>
	
	<tr>
	<td></td>
	<td><form:button value="submit">Submit</form:button></td>
	</tr>
	</table>
	</form:form>
</body>
</html>