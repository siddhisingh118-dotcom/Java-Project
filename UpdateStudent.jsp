<%@ page import="java.sql.*" %>
<%
String student_id = request.getParameter("student_id");
String name = request.getParameter("name");
String email = request.getParameter("email");
String dept_id = request.getParameter("dept_id");
String sem_id = request.getParameter("sem_id");

Connection con = null;
PreparedStatement ps1 = null;
PreparedStatement ps2 = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/college","root","root");

    // 🔹 1️⃣ Update students table
    String updateStudent =
        "UPDATE students SET name=?, email=?, dept_id=? WHERE student_id=?";

    ps1 = con.prepareStatement(updateStudent);
    ps1.setString(1, name);
    ps1.setString(2, email);
    ps1.setInt(3, Integer.parseInt(dept_id));
    ps1.setInt(4, Integer.parseInt(student_id));
    ps1.executeUpdate();

    // 🔹 2 Update semester in results table
    String updateResult =
        "UPDATE results SET sem_id=? WHERE student_id=?";

    ps2 = con.prepareStatement(updateResult);
    ps2.setInt(1, Integer.parseInt(sem_id));
    ps2.setInt(2, Integer.parseInt(student_id));
    ps2.executeUpdate();

    response.sendRedirect("dashboard.jsp?msg=updated");

} catch(Exception e){
    out.println(e);
} finally{
    try{ if(ps1!=null) ps1.close(); }catch(Exception e){}
    try{ if(ps2!=null) ps2.close(); }catch(Exception e){}
    try{ if(con!=null) con.close(); }catch(Exception e){}
}
%>
