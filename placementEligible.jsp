<%@ page import="java.sql.*" %>
<%
String url = "jdbc:mysql://localhost:3306/college";
String user = "root";
String password = "root";

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

int totalEligible = 0;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection(url, user, password);

    String query = "SELECT s.student_id, s.name, d.dept_name, " +
                   "ROUND(AVG(r.cgpa),2) AS avg_cgpa " +
                   "FROM students s " +
                   "JOIN results r ON s.student_id = r.student_id " +
                   "JOIN departments d ON s.dept_id = d.dept_id " +
                   "GROUP BY s.student_id " +
                   "HAVING avg_cgpa >= 7.00 " +
                   "AND SUM(CASE WHEN r.status='Fail' THEN 1 ELSE 0 END)=0 " +
                   "ORDER BY avg_cgpa DESC";

    ps = con.prepareStatement(query);
    rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Placement Eligible Students</title>
    <link rel="stylesheet" href="main.css">
</head>
<body>

<div class="container">
    <h2 class="placement-title">Placement Eligible Students</h2>

    <table class="placement-table">
        <tr>
            <th>Student ID</th>
            <th>Name</th>
            <th>Department</th>
            <th>Average CGPA</th>
        </tr>

        <%
        while(rs.next()){
            totalEligible++;
        %>
        <tr>
            <td><%= rs.getInt("student_id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("dept_name") %></td>
            <td class="cgpa-highlight">
                <%= rs.getDouble("avg_cgpa") %>
            </td>
        </tr>
        <%
        }
        %>
    </table>
    <div class="placement-summary">
        Total Eligible Students: 
        <strong><%= totalEligible %></strong>
    </div>

    <br>
    <a class="back-btn" href="dashboard.jsp">Back to Dashboard</a>

</div>

</body>
</html>

<%
} catch(Exception e){
    out.println("Error: " + e.getMessage());
} finally {
    if(rs!=null) rs.close();
    if(ps!=null) ps.close();
    if(con!=null) con.close();
}
%>
