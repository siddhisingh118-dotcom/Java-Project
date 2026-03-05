<%@ page import="java.sql.*" %>

<%
if(session.getAttribute("user") == null){
    response.sendRedirect("login.jsp");
}

String search = request.getParameter("search");
%>

<html>
<head>
<title>View Students</title>
<link rel="stylesheet" href="main.css">
</head>

<body>

<div class="container">

<h2>Student List</h2>

<a href="dashboard.jsp" class="button"> Back to Dashboard</a>
<a href="addStudent.jsp" class="button">+ Add Student</a>

<br><br>

<form method="get">
    <input type="text" name="search" placeholder="Search by name"
    value="<%= (search!=null)?search:"" %>">
    <input type="submit" value="Search">
</form>

<br>

<table>
<tr>
<th>ID</th>
<th>Name</th>
<th>Department</th>
<th>Semester</th>
<th>CGPA</th>
<th>Status</th>
<th>Action</th>
</tr>

<%
try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/college","root","root");

    String query = "SELECT s.student_id, s.name, d.dept_name, " +
                   "sem.semester, r.cgpa, r.status " +
                   "FROM students s " +
                   "LEFT JOIN departments d ON s.dept_id=d.dept_id " +
                   "LEFT JOIN results r ON s.student_id=r.student_id " +
                   "LEFT JOIN semesters sem ON r.sem_id=sem.sem_id";

    PreparedStatement ps;

    if(search != null && !search.trim().isEmpty()){
        query += " WHERE s.name LIKE ?";
        ps = con.prepareStatement(query);
        ps.setString(1, "%" + search + "%");
    } else {
        ps = con.prepareStatement(query);
    }

    ResultSet rs = ps.executeQuery();

    while(rs.next()){
%>

<tr>
<td><%= rs.getInt("student_id") %></td>
<td><%= rs.getString("name") %></td>
<td><%= (rs.getString("dept_name")!=null)?rs.getString("dept_name"):"N/A" %></td>
<td><%= (rs.getString("semester")!=null)?rs.getString("semester"):"N/A" %></td>
<td>
<%= (rs.getObject("cgpa")!=null)?rs.getDouble("cgpa"):"N/A" %>
</td>
<td><%= (rs.getString("status")!=null)?rs.getString("status"):"N/A" %></td>
<td>
<a class="button" href="editStudent.jsp?id=<%= rs.getInt("student_id") %>">Edit</a>
<a class="button delete" href="deleteStudent.jsp?id=<%= rs.getInt("student_id") %>">Delete</a>
</td>
</tr>

<%
    }

    con.close();
}catch(Exception e){
    out.println("Error: " + e.getMessage());
}
%>

</table>

</div>

</body>
</html>
