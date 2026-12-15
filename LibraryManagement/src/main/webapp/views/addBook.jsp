<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="com.app.dao.BookDAO" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<jsp:useBean id="book" class="com.app.model.Book"/>
<jsp:setProperty property="*" name="book"/>

<%
	int i = BookDAO.saveBook(book);
	if(i>0)
		response.sendRedirect("viewBook.jsp");
%>
</body>
</html>