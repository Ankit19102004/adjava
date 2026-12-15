<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/views/style.css">
</head>
<body>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
js
<div class="container">
   <h1>Available Books</h1>
<table border="1">
<tr>
<th>ID</th>
<th>NAME</th>
<th>AUTHOR</th>
<th>PRICE</th>
<th>EDIT</th>
<th>DELETE</th>
</tr>
<c:forEach var="t" items="${sessionScope.list}">
<tr>
<td>${t.getId()}</td>
<td>${t.getBookName()}</td>
<td>${t.getBookAuthor()}</td>
<td>${t.getBookPrice()}</td>
<td><a href="views/editBook.jsp?id=${t.getId()}">Edit</a></td>
<td><a href="views/deleteBook.jsp?id=${t.getId()}">Delete</a></td>


</tr>

 </c:forEach>
</table>
</div>
</body>
</html>