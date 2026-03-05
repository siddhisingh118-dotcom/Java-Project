<%@ page import="java.sql.*" %>
<%
String message = "";

if(request.getMethod().equalsIgnoreCase("POST")){

    String username = request.getParameter("username");
    String password = request.getParameter("password");

    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/college",
            "root",
            "root"
        );

        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM users WHERE username=? AND password=?");

        ps.setString(1, username);
        ps.setString(2, password);

        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            session.setAttribute("user", username);
            response.sendRedirect("dashboard.jsp");
        } else {
            message = "Invalid Credentials!";
        }

        con.close();
    } catch(Exception e){
        message = e.getMessage();
    }
}
%>

<html>
<head>
<link rel="stylesheet" href="main.css">
<title>Login</title>
</head>

<body class="login-body">

<div class="login-box">
    <h2>College Login</h2>

    <form method="post">
        <input type="text" name="username" placeholder="Username" required>
        <input type="password" name="password" placeholder="Password" required>
        <button type="submit">Login</button>
    </form>

    <p class="error"><%= message %></p>
</div>

</body>
</html>
