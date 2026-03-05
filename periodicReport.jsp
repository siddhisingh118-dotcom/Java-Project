<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Periodic Report</title>
    <link rel="stylesheet" href="main.css">
</head>
<body>

<div class="container">
    <h2>Periodic Report</h2>

    <form method="get">
        <label>Report Type:</label>
        <select name="type" required>
            <option value="">--Select--</option>
            <option value="student">Student Report</option>
            <option value="result">Result Report</option>
        </select>

        <br><br>

        <label>From Date:</label>
        <input type="date" name="fromDate" required>

        <label>To Date:</label>
        <input type="date" name="toDate" required>

        <br><br>

        <button type="submit">Generate Report</button>
    </form>

    <hr>

<%
String type = request.getParameter("type");
String fromDate = request.getParameter("fromDate");
String toDate = request.getParameter("toDate");

if(type != null && fromDate != null && toDate != null){

    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/college",
            "root",
            "root"
        );

        // ================= STUDENT REPORT =================
        if(type.equals("student")){

            String sql = "SELECT student_id, name, email, created_at " +
                         "FROM students " +
                         "WHERE created_at BETWEEN ? AND ?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setDate(1, java.sql.Date.valueOf(fromDate));
            ps.setDate(2, java.sql.Date.valueOf(toDate));

            ResultSet rs = ps.executeQuery();
%>

<h3>Student Report</h3>

<table>
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Email</th>
    <th>Created Date</th>
</tr>

<%
            while(rs.next()){
%>
<tr>
    <td><%= rs.getInt("student_id") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("email") %></td>
    <td><%= rs.getDate("created_at") %></td>
</tr>
<%
            }
        }

        // ================= RESULT REPORT =================
        else if(type.equals("result")){

            String sql = "SELECT r.student_id, s.name, r.cgpa, r.status, r.result_date " +
                         "FROM results r " +
                         "JOIN students s ON r.student_id = s.student_id " +
                         "WHERE DATE(r.result_date) BETWEEN ? AND ?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setDate(1, java.sql.Date.valueOf(fromDate));
            ps.setDate(2, java.sql.Date.valueOf(toDate));

            ResultSet rs = ps.executeQuery();
%>

<h3>Result Report</h3>

<table>
<tr>
    <th>Student ID</th>
    <th>Name</th>
    <th>CGPA</th>
    <th>Status</th>
    <th>Result Date</th>
</tr>

<%
            while(rs.next()){
%>
<tr>
    <td><%= rs.getInt("student_id") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getDouble("cgpa") %></td>
    <td><%= rs.getString("status") %></td>
    <td><%= rs.getTimestamp("result_date") %></td>
</tr>
<%
            }
        }

        con.close();

    }catch(Exception e){
%>
<p style="color:red;"><%= e.getMessage() %></p>
<%
    }
}
%>

<br><br>
<div style="text-align:center;">
    <a href="dashboard.jsp" class="button"> Back to Dashboard</a>
</div>

</div>
</body>
</html>
