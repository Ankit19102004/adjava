<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
	<button value="addCustomer" onclick="window.location.href='showForm'">Add Customer</button>
	<br><br>
	Customer Details:
	<hr>
	<table border="1">
	<tr>
	<th>ID</th>
	<th>FirstName</th>
	<th>LastName</th>
	<th>Email</th>
	<th>Edit</th>
	<th>Delete</th>
	</tr>
	
	<c:forEach var="t" items="${theCustList}">
	<c:url var="updateCustomer" value="/customer/updateCustomer">
	<c:param name="id" value="${t.id}"></c:param>
	</c:url>
	<c:url var="deleteCustomer" value="/customer/deleteCustomer">
	<c:param name="id" value="${t.id}"></c:param>
	</c:url>
	
	<tr>
	<td>${t.id}</td>
	<td>${t.firstName}</td>
	<td>${t.lastName}</td>
	<td>${t.email}</td>
	<td><a href="${updateCustomer}">Edit</a></td>
	<td> <a href="${deleteCustomer}">Delete</a></td>
	</tr>
	
	</c:forEach>
	</table>
</body>
</html>