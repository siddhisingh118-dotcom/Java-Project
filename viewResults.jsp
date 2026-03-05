<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Semester Results</title>
    <style>
        body { font-family: Arial; background: #f4f6f9; }
        table {
            width: 80%;
            margin: 30px auto;
            border-collapse: collapse;
            background: white;
            box-shadow: 0 3px 8px rgba(0,0,0,0.1);
        }
        th, td {
            padding: 10px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        th {
            background: #007bff;
            color: white;
        }
        h2 { text-align: center; }
    </style>
</head>
<body>

<h2>Student Results</h2>

<table>
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Department</th>
    <th>Semester</th>
    <th>CGPA</th>
    <th>Status</th>
</tr>

<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/college",
        "root",
        "root"
    );

    String query =
        "SELECT s.student_id, s.name, d.dept_name, sem.semester, r.cgpa, r.status " +
        "FROM students s " +
        "JOIN departments d ON s.dept_id = d.dept_id " +
        "JOIN results r ON s.student_id = r.student_id " +
        "JOIN semesters sem ON r.sem_id = sem.sem_id";

    PreparedStatement ps = con.prepareStatement(query);
    ResultSet rs = ps.executeQuery();

    while(rs.next()) {
%>
<tr>
    <td><%= rs.getInt("student_id") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("dept_name") %></td>
    <td><%= rs.getString("semester") %></td>
    <td><%= rs.getBigDecimal("cgpa") %></td>
    <td><%= rs.getString("status") %></td>
</tr>
<%
    }
    con.close();
} catch(Exception e) {
    out.println("Error: " + e.getMessage());
}
%>

</table>

</body>
</html>
