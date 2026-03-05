<%@ page import="java.sql.*" %>

<%
if(session.getAttribute("user") == null){
    response.sendRedirect("login.jsp");
    return;
}

String search = request.getParameter("search");

// ===== VARIABLES =====
int total = 0;
int pass = 0;
int fail = 0;

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

Statement stCount = null;
ResultSet rsCount = null;

try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/college","root","root");

    stCount = con.createStatement();
    rsCount = stCount.executeQuery(
        "SELECT " +
        "(SELECT COUNT(*) FROM students) AS total_students, " +
        "SUM(CASE WHEN status='Pass' THEN 1 ELSE 0 END) AS pass_count, " +
        "SUM(CASE WHEN status='Fail' THEN 1 ELSE 0 END) AS fail_count " +
        "FROM results"
    );

    if(rsCount.next()){
        total = rsCount.getInt("total_students");
        pass = rsCount.getInt("pass_count");
        fail = rsCount.getInt("fail_count");
    }

}catch(Exception e){
    out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
}
%>

<html>
<head>
<link rel="stylesheet" href="main.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<title>Dashboard</title>
</head>
<body>

<div class="container">

<h3>Welcome, <%= session.getAttribute("user") %></h3>

<div class="nav-bar">
<a class="nav-btn" href="addStudent.jsp">
    <i class="fas fa-user-plus"></i> Add Student
</a>

<a class="nav-btn" href="semToppers.jsp">
    <i class="fas fa-trophy"></i> Semester Toppers
</a>

<a class="nav-btn" href="departmentReport.jsp">
    <i class="fas fa-building"></i> Department Report
</a>

<a class="nav-btn" href="placementEligible.jsp">
    <i class="fas fa-briefcase"></i> Placement Eligibility
</a>

<a class="nav-btn" href="periodicReport.jsp">
    <i class="fas fa-chart-line"></i> Periodic Report
</a>

<a class="nav-btn" href="logout.jsp">
    <i class="fas fa-sign-out-alt"></i> Logout
</a>

</div>

<br>

<form method="get" class="search-box">
    <input type="text" name="search" placeholder="Search by name"
           value="<%= (search!=null)?search:"" %>">
</form>

<br>

<!-- ================= STUDENT TABLE ================= -->
<table border="1">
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

    String query =
        "SELECT s.student_id, s.name, d.dept_name, " +
        "IFNULL(sem.semester,'Not Assigned') AS semester, " +
        "IFNULL(r.cgpa,0.00) AS cgpa, " +
        "IFNULL(r.status,'Pending') AS status " +
        "FROM students s " +
        "JOIN departments d ON s.dept_id = d.dept_id " +
        "LEFT JOIN results r ON s.student_id = r.student_id " +
        "LEFT JOIN semesters sem ON r.sem_id = sem.sem_id ";

    if(search != null && !search.trim().isEmpty()){
        query += " WHERE s.name LIKE ?";
    }

    ps = con.prepareStatement(query);

    if(search != null && !search.trim().isEmpty()){
        ps.setString(1, "%" + search + "%");
    }

    rs = ps.executeQuery();

    while(rs.next()){
%>

<tr>
<td><%= rs.getInt("student_id") %></td>
<td><%= rs.getString("name") %></td>
<td><%= rs.getString("dept_name") %></td>
<td><%= rs.getString("semester") %></td>
<td><%= rs.getDouble("cgpa") %></td>
<td><%= rs.getString("status") %></td>
<td>
<a class="button" href="editStudent.jsp?id=<%= rs.getInt("student_id") %>">Edit</a>
<a class="button delete" href="deleteStudent.jsp?id=<%= rs.getInt("student_id") %>">Delete</a>
</td>
</tr>

<%
    }

}catch(Exception e){
    out.println("<tr><td colspan='7'>Error: "+e.getMessage()+"</td></tr>");
}
%>

</table>

<br><br>

<!-- ================= CARDS ================= -->
<div class="card-container">
    <div class="card">
        <h4>Total Students</h4>
        <p><%= total %></p>
    </div>

    <div class="card">
        <h4>Pass Students</h4>
        <p><%= pass %></p>
    </div>

    <div class="card">
        <h4>Fail Students</h4>
        <p><%= fail %></p>
    </div>
</div>

</div>
</body>
</html>

<%
try{ if(rs!=null) rs.close(); } catch(Exception e){}
try{ if(ps!=null) ps.close(); } catch(Exception e){}
try{ if(rsCount!=null) rsCount.close(); } catch(Exception e){}
try{ if(stCount!=null) stCount.close(); } catch(Exception e){}
try{ if(con!=null) con.close(); } catch(Exception e){}
%>
