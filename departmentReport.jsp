<%@ page import="java.sql.*" %>

<%
if(session.getAttribute("user") == null){
    response.sendRedirect("login.jsp");
    return;
}

Connection con = null;
Statement stDept = null;
ResultSet rsDept = null;

try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/college",
        "root",
        "root"
    );

    stDept = con.createStatement();
    rsDept = stDept.executeQuery(
    "SELECT d.dept_name, " +
    "COUNT(s.student_id) AS total_students, " +
    "SUM(CASE WHEN r.status='Pass' THEN 1 ELSE 0 END) AS pass_count, " +
    "SUM(CASE WHEN r.status='Fail' THEN 1 ELSE 0 END) AS fail_count " +
    "FROM departments d " +
    "LEFT JOIN students s ON d.dept_id = s.dept_id " +
    "LEFT JOIN results r ON s.student_id = r.student_id " +
    "GROUP BY d.dept_name"
);


}catch(Exception e){
    out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
}
%>

<html>
<head>
<link rel="stylesheet" href="main.css">
<title>Department Report</title>
</head>
<body>

<div class="container">

<h3>Department Wise Student Count</h3>

<table border="1">
<tr>
<th>Department</th>
<th>Total Students</th>
<th>Passed</th>
<th>Failed</th>
</tr>


<%
while(rsDept != null && rsDept.next()){
%>
<tr>
<td><%= rsDept.getString("dept_name") %></td>
<td><%= rsDept.getInt("total_students") %></td>
<td><%= rsDept.getInt("pass_count") %></td>
<td><%= rsDept.getInt("fail_count") %></td>
</tr>
<%
}
%>

</table>

<br>
<a href="dashboard.jsp" class="nav-btn">Back to Dashboard</a>

</div>
</body>
</html>

<%
try{ if(rsDept!=null) rsDept.close(); } catch(Exception e){}
try{ if(stDept!=null) stDept.close(); } catch(Exception e){}
try{ if(con!=null) con.close(); } catch(Exception e){}
%>
