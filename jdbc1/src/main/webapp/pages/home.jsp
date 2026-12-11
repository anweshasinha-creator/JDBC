<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JDBC | Home Page</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #f5f5f5;
}

.container {
    width: 90%;
    min-height: 90vh;
    margin: 30px auto;
    background: white;
    border: 1px solid #333;
}

.header {
    height: 100px;
    display: flex;
    justify-content: center;
    align-items: center;
    border-bottom: 1px solid #333;
    background: #243b55;
    color: white;
}

.header h1 {
    font-size: 30px;
}

.header h1 span{
	font-size: 20px;
}

.main {
    display: flex;
    min-height: 450px;
}

.sidebar {
    width: 200px;
    border-right: 1px solid #333;
    padding: 30px 20px;
}

.sidebar a {
    display: block;
    text-decoration: none;
    color: #222;
    font-size: 20px;
    padding: 15px 10px;
    margin-bottom: 5px;
    border-bottom: 1px solid #ddd;
}

.sidebar a:hover {
    background: #243b55;
    color: white;
}

.content {
    flex: 1;
    padding: 40px;
}

.content h2 {
    margin-bottom: 25px;
    color: #243b55;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th,td {
    border: 1px solid #555;
    padding: 15px;
    text-align: center;
}

th {
    background: #243b55;
    color: white;
}

tr:nth-child(even) {
    background: #f2f2f2;
}

.footer {
    height: 70px;
    border-top: 1px solid #333;
    display: flex;
    justify-content: center;
    align-items: center;
    background: #243b55;
    color: white;
}

</style>
</head>

<body>

	<div class="container">
	    <div class="header">
	        <h1>Welcome to DBCON - <span>Employee Management System</span></h1>
	    </div>
	    <div class="main">
	        <div class="sidebar">
	            <a href="home.jsp">Home</a>
	            <a href="insert.jsp">Insert</a>
	            <a href="delete.jsp">Delete</a>
	            <a href="search.jsp">Search</a>
	        </div>
	        <div class="content">
	            <h2>Employee Details</h2>
	            <table>
	                <tr>
	                    <th>Empno</th>
	                    <th>Ename</th>
	                    <th>Job</th>
	                    <th>Sal</th>
	                </tr>
	                
<%
	Connection con=null;
	Statement stmt=null;
	ResultSet rs=null;
	
	try
	{
		String driver="oracle.jdbc.driver.OracleDriver";
		Class.forName(driver);
		
		String url="jdbc:oracle:thin:@localhost:1521:xe";
		String userid="system";
		String password="shreya";
		
		con=DriverManager.getConnection(url,userid,password);
		
		stmt=con.createStatement();
		
		String query="SELECT EMPNO,ENAME,JOB,SAL FROM EMP1";
		
		rs=stmt.executeQuery(query);
		
		while(rs.next())
		{
%>
			<tr>
				<td><%=rs.getInt("EMPNO") %>
				<td><%=rs.getString("ENAME") %>
				<td><%=rs.getString("JOB") %>
				<td><%=rs.getDouble("SAL") %>
			</tr>
<%			
		}
		con.close();
		
	}
	catch(Exception e)
	{
		System.out.println(e);
	}
%>	                
	                           
	            </table>
	        </div>
	    </div>
	    <div class="footer">
	        <p>© 2026 Employee Management System</p>
	    </div>
	</div>

</body>
</html>