<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Semester Wise Top 3 Toppers</title>
    <link rel="stylesheet" href="main.css">
</head>
<body>

<div class="container">
    <h2>Semester Wise Top 3 Toppers</h2>

<%
Connection con = null;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/college",
        "root",
        "root"
    );
%>

    <!-- ================= SEMESTER DROPDOWN ================= -->
    <form method="get">
        <label>Select Semester:</label>
        <select name="sem_id" required>
            <option value="">--Select Semester--</option>

<%
        Statement st = con.createStatement();
        ResultSet rsSem = st.executeQuery("SELECT * FROM semesters");

        while(rsSem.next()) {
%>
            <option value="<%= rsSem.getInt("sem_id") %>">
                <%= rsSem.getString("semester") %>
            </option>
<%
        }
%>
        </select>

        <button type="submit">Show Toppers</button>
    </form>

    <hr>

<%
    String semId = request.getParameter("sem_id");

    if(semId != null && !semId.isEmpty()) {

        PreparedStatement ps = con.prepareStatement(
            "SELECT s.student_id, s.name, d.dept_name, sem.semester, r.cgpa " +
            "FROM students s " +
            "JOIN departments d ON s.dept_id = d.dept_id " +
            "JOIN results r ON s.student_id = r.student_id " +
            "JOIN semesters sem ON r.sem_id = sem.sem_id " +
            "WHERE r.sem_id = ? " +
            "ORDER BY r.cgpa DESC LIMIT 3"
        );

        ps.setInt(1, Integer.parseInt(semId));
        ResultSet rs = ps.executeQuery();
%>

        <h3>Top 3 Students</h3>

        <table>
            <tr>
                <th>Rank</th>
                <th>Student ID</th>
                <th>Name</th>
                <th>Department</th>
                <th>Semester</th>
                <th>CGPA</th>
            </tr>

<%
        int rank = 1;
        while(rs.next()) {
%>
            <tr>
                <td><%= rank++ %></td>
                <td><%= rs.getInt("student_id") %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("dept_name") %></td>
                <td><%= rs.getString("semester") %></td>
                <td><%= rs.getBigDecimal("cgpa") %></td>
            </tr>
<%
        }
%>
        </table>

<%
    }

    con.close();

} catch(Exception e) {
%>
    <p class="error">Error: <%= e.getMessage() %></p>
<%
}
%>

    <br>
    <div style="text-align:center;">
        <a href="dashboard.jsp" class="dashboard-btn">
            Back to Dashboard
        </a>
    </div>

</div>

</body>
</html>
