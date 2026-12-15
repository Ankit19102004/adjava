package com.app.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.app.bean.Employee;

public class EmployeeDAO {
	public static Connection getConnection() throws ClassNotFoundException, SQLException {
		Class.forName("com.mysql.cj.jdbc.Driver");
		System.out.println("Driver Found");
		Connection con = DriverManager.getConnection("jdbc:mysql://127.0.0.1:3306/mydb1", "root", "root");
		System.out.println("Connection Established!!");
		return con;

	}

	public static int saveEmployee(Employee e) throws ClassNotFoundException, SQLException {
		Connection con = getConnection();
		PreparedStatement pstmt = con.prepareStatement(
				"insert into employee(empName, empPassword, empEmail, gender, agegroup)values(?,?,?,?,?)");
		pstmt.setString(1, e.getEmpName());
		pstmt.setString(2, e.getEmpPassword());
		pstmt.setString(3, e.getEmpEmail());
		pstmt.setString(4, e.getGender());
		pstmt.setString(5, e.getAgeGroup());
		int i = pstmt.executeUpdate();
		return i;
	}

	public static List<Employee> getAllEmployee() throws ClassNotFoundException, SQLException {
		Employee e = null;
		List<Employee> list = new ArrayList<Employee>();
		Connection con = getConnection();
		PreparedStatement pstmt = con.prepareStatement("select * from employee");
		ResultSet rs = pstmt.executeQuery();
		while (rs.next()) {
			e = new Employee();
			e.setEmpId(rs.getInt(1));
			e.setEmpName(rs.getString(2));
			e.setEmpPassword(rs.getString(3));
			e.setEmpEmail(rs.getString(4));
			e.setGender(rs.getString(5));
			e.setAgeGroup(rs.getString(6));

			list.add(e);
		}
		System.out.println(list);
		return list;

	}

	public static Employee getEmployeebyId(int id) throws ClassNotFoundException, SQLException {
		Connection con = getConnection();
		PreparedStatement pstmt = con.prepareStatement("Select * from employee where empId=?");
		pstmt.setInt(1, id);
		ResultSet rs= pstmt.executeQuery();
		if(rs.next()) {
			Employee e = new Employee();
			e.setEmpId(rs.getInt(1));
			e.setEmpName(rs.getString(2));
			e.setEmpPassword(rs.getString(3));
			e.setEmpEmail(rs.getString(4));
			e.setGender(rs.getString(5));
			e.setAgeGroup(rs.getString(6));
			return e;
		}

		return null;
	}
	public static boolean updateEmployee(Employee e) throws SQLException, ClassNotFoundException {
		Connection con = getConnection();
		PreparedStatement pstmt = con.prepareStatement("Update employee set empName=?, empPassword=?, empEmail=?, gender=? ,agegroup=? where empId=? ");
		pstmt.setString(1, e.getEmpName());
		pstmt.setString(2, e.getEmpPassword());
		pstmt.setString(3, e.getEmpEmail());
		pstmt.setString(4, e.getGender());
		pstmt.setString(5, e.getAgeGroup());
		pstmt.setInt(6, e.getEmpId());
		int i = pstmt.executeUpdate();
		if(i==1) {
			return true;
		}
		else 
			return false;
		
	}
	
	public static boolean deleteEmp(Employee e) throws ClassNotFoundException, SQLException {
		Connection con = getConnection();
		PreparedStatement pstmt = con.prepareStatement("delete from employee where empid=?");
		pstmt.setInt(1, e.getEmpId());
		 int i = pstmt.executeUpdate();

		    if (i > 0) {
		        return true;
		    } else {
		        return false;
		    }
	}
}


