<%@ page import="java.sql.*, studentregistration.DBConnection" %>

<%
String msg = "";

if(.getParameter("submit") != null){  
    String name = rerequestquest.getParameter("name");
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    Connection con = DBConnection.getCon();
    PreparedStatement pst = con.prepareStatement(
        "INSERT INTO students(name,email,password) VALUES (?,?,?)"
    );
    pst.setString(1, name);
    pst.setString(2, email);
    pst.setString(3, password);
    pst.executeUpdate();

    msg = "Student Added Successfully!";
}
%>

<html>
<body>
<h2>Add Student</h2>

<p style="color:green;"><%= msg %></p>

<form>
    Name: <input type="text" name="name" required><br><br>
    Email: <input type="text" name="email" required><br><br>
    Password: <input type="password" name="password" required><br><br>
    <input type="submit" name="submit" value="Add Student">
</form>

<br>
<a href="index.jsp">Back</a>

</body>
</html>
