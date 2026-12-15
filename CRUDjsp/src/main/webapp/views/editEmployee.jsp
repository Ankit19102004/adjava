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
Employee e= EmployeeDAO.getEmployeebyId(id);

%>
<h1>Edit page</h1>
<hr>
<form action="editEmp.jsp" method="post">
<table border="1">
<tr><input hidden="hidden" name="empId" value="<%= e.getEmpId() %>"></tr>
<tr>
<td>Enter the Name:</td>
<td><input type="text" name="empName" value="<%= e.getEmpName() %>"></td>
</tr>
<tr>
<td>Enter the Password:</td>
<td><input type="password" name="empPassword" value="<%=e.getEmpPassword() %>"></td>
</tr>
<tr>
<td>Enter the EmailId:</td>
<td><input type="email" name="empEmail" value="<%=e.getEmpEmail() %>"></td>
</tr>
<tr>
<td>Choose Gender</td>
<%if(e.getGender().equals("Male")){ %>
<td><input type="radio" name="gender" value="Male" CHECKED>MALE
<input type="radio" name="gender" value="Female">FEMALE</td>
<%} %>
<%if(e.getGender().equals("Female")){ %>
<td><input type="radio" name="gender" value="Male" >MALE
<input type="radio" name="gender" value="Female" CHECKED>FEMALE</td>
<%} %>
</tr>
<tr>
<td>Select age group</td>
<td><select name="ageGroup">
<%if(e.getAgeGroup().equals("21-25")){%>

<option value="21-25" selected="selected">21-25</option>
<option value="26-30" >26-30</option>
<option value="31-35" >31-35</option>
<%} %>
<%if(e.getAgeGroup().equals("26-30")){%>

<option value="21-25" >21-25</option>
<option value="26-30" selected="selected">26-30</option>
<option value="31-35" >31-35</option>
<%} %>
<%if(e.getAgeGroup().equals("31-35")){%>

<option value="21-25" >21-25</option>
<option value="26-30" >26-30</option>
<option value="31-35" selected="selected">31-35</option>
<%} %>
</select></td>
</tr>
<tr>
<tr>
<td><input type="checkbox" name="agree"/></td>
<td>Agree on Term & Condition</td>
</tr>
<td></td>
<td><input type="submit" value="Edit"></td>
</tr>
</table>

</form>

</body>
</html>
