<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
if ("POST".equals(request.getMethod())) {
    System.out.println(request.getParameter("id"));
    System.out.println(request.getParameter("bookName"));
    System.out.println(request.getParameter("bookAuthor"));
    System.out.println(request.getParameter("bookPrice"));
}
%>
<!DOCTYPE html>
<html>
<head>
<title>Edit Book</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/views/style.css">
</head>
<body>

<div class="container">

    <h1>Edit Book</h1>

    <form action="editBook.jsp${pageContext.request.contextPath}/views/editBook.jsp" method="post">

        <input type="hidden" name="id" value="${param.id}">

        <label>Book Name</label>
        <input type="text" name="bookName" required>

        <label>Book Author</label>
        <input type="text" name="bookAuthor" required>

        <label>Book Price</label>
        <input type="number" name="bookPrice" step="0.01" required>

        <button type="submit">Update Book</button>

    </form>

    <a href="${pageContext.request.contextPath}/serv1">Back to Books</a>

</div>

</body>
</html>
