<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>

<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<h1>Add Book Details ^-^</h1>
<form action="addBook.jsp" method="post">
<table border="1">
<tr>
<td>Enter Book Name:</td>
<td><input type="text" name="bookName"></td>
</tr>
<tr>
<td>Enter Book Author:</td>
<td><input type="text" name="bookAuthor"></td>
</tr>
<tr>
<td>Enter Book Price:</td>
<td><input type="text" name="bookPrice"></td>
</tr>
<tr>

<td><input type="submit" value="Registration"></td>
</tr>
</table>

</form>
</body>
</html>