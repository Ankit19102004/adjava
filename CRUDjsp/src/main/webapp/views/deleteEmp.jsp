<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.app.dao.EmployeeDAO,com.app.bean.Employee" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<% 
int id=Integer.parseInt(request.getParameter("id"));
Employee ei= EmployeeDAO.getEmployeebyId(id);

boolean ans=EmployeeDAO.deleteEmp(ei);
if(ans){
	response.sendRedirect("viewEmployee.jsp");
}
%>
</body>
</html>
