<%@ page import="java.sql.*" %>

<%
if(request.getMethod().equalsIgnoreCase("POST")){

    String name = request.getParameter("name");
    int deptId = Integer.parseInt(request.getParameter("dept_id"));
    int semId = Integer.parseInt(request.getParameter("sem_id"));
    double cgpa = Double.parseDouble(request.getParameter("cgpa"));
    String status = request.getParameter("status");

    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/college","root","root");

        // Insert into students
        String sql1 = "INSERT INTO students(name, dept_id) VALUES(?,?)";
        PreparedStatement ps1 = con.prepareStatement(sql1, Statement.RETURN_GENERATED_KEYS);
        ps1.setString(1, name);
        ps1.setInt(2, deptId);
        ps1.executeUpdate();

        ResultSet rs = ps1.getGeneratedKeys();
        int studentId = 0;
        if(rs.next()){
            studentId = rs.getInt(1);
        }

        // Insert into results
        String sql2 = "INSERT INTO results(student_id, sem_id, cgpa, status) VALUES(?,?,?,?)";
        PreparedStatement ps2 = con.prepareStatement(sql2);
        ps2.setInt(1, studentId);
        ps2.setInt(2, semId);
        ps2.setDouble(3, cgpa);
        ps2.setString(4, status);
        ps2.executeUpdate();

        con.close();

        response.sendRedirect("viewStudents.jsp");

    }catch(Exception e){
        out.println(e);
    }
}
%>

<html>
<head>
<title>Add Student</title>
<link rel="stylesheet" href="main.css">
</head>
<body>

<div class="container">
<h2>Add Student</h2>

<form method="post">

Name:
<input type="text" name="name" required><br><br>
Email:
<input type="email" name="email" required><br><br> 

Department:
<select name="dept_id">
<option value="1">Computer Science</option>
<option value="2">IT</option>
<option value="3">Mechanical</option>
<option value="4">Civil</option>
</select><br><br>

Semester:
<select name="sem_id">
<option value="1">SEM 1</option>
<option value="2">SEM 2</option>
<option value="3">SEM 3</option>
<option value="4">SEM 4</option>
<option value="5">SEM 5</option>
<option value="6">SEM 6</option>
<option value="7">SEM 7</option>
<option value="8">SEM 8</option>
</select><br><br>

CGPA:
<input type="number" step="0.01" name="cgpa" required><br><br>

Status:
<select name="status">
<option>Pass</option>
<option>Fail</option>
</select><br><br>

<input type="submit" value="Add Student">

</form>
</div>

</body>
</html>
