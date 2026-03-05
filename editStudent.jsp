<%@ page import="java.sql.*" %>
<%
String id = request.getParameter("id");

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

String name = "";
String email = "";
int deptId = 0;
int semId = 0;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/college","root","root");

    // 🔹 Fetch student + semester using JOIN
    String query =
        "SELECT s.name, s.email, s.dept_id, r.sem_id " +
        "FROM students s " +
        "LEFT JOIN results r ON s.student_id = r.student_id " +
        "WHERE s.student_id=?";

    ps = con.prepareStatement(query);
    ps.setInt(1, Integer.parseInt(id));
    rs = ps.executeQuery();

    if(rs.next()){
        name = rs.getString("name");
        email = rs.getString("email");
        deptId = rs.getInt("dept_id");
        semId = rs.getInt("sem_id");
    }
%>

<h2>Edit Student</h2>

<form action="UpdateStudent.jsp" method="post">

<input type="hidden" name="student_id" value="<%=id%>">

Name:
<input type="text" name="name" value="<%=name%>" required><br><br>

Email:
<input type="email" name="email" value="<%=email%>" required><br><br>

Department:
<select name="dept_id" required>
<%
Statement deptStmt = con.createStatement();
ResultSet deptRs = deptStmt.executeQuery("SELECT * FROM departments");

while(deptRs.next()){
%>
<option value="<%=deptRs.getInt("dept_id")%>"
<%= (deptId == deptRs.getInt("dept_id") ? "selected" : "") %>>
<%=deptRs.getString("dept_name")%>
</option>
<%
}
%>
</select>
<br><br>

Semester:
<select name="sem_id">
<%
Statement semStmt = con.createStatement();
ResultSet semRs = semStmt.executeQuery("SELECT * FROM semesters");

while(semRs.next()){
%>
<option value="<%=semRs.getInt("sem_id")%>"
<%= (semId == semRs.getInt("sem_id") ? "selected" : "") %>>
<%=semRs.getString("semester")%>
</option>
<%
}
%>
</select>
<br><br>

<input type="submit" value="Update">

</form>

<%
} catch(Exception e){
    out.println(e);
} finally{
    if(rs!=null) rs.close();
    if(ps!=null) ps.close();
    if(con!=null) con.close();
}
%>
