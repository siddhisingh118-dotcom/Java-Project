<%@ page import="java.sql.*" %>
<%
int id = Integer.parseInt(request.getParameter("id"));

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/college","root","root");

PreparedStatement ps = con.prepareStatement(
"DELETE FROM students WHERE student_id=?");

ps.setInt(1,id);
ps.executeUpdate();

response.sendRedirect("dashboard.jsp");
%>
