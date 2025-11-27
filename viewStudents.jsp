<%@ page import="java.sql.*, studentregistration.DBConnection" %>

<html>
<body>
<h2>All Students</h2>
<a href="index.jsp">Home</a><br><br>

<table border="1" cellpadding="10">
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Email</th>
    <th>Password</th>
    <th>Delete</th>
</tr>

<%
Connection con = DBConnection.getCon();
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM students");

while(rs.next()){  
%>

<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("email") %></td>
    <td><%= rs.getString("password") %></td>
    <td><a href="viewStudents.jsp?del=<%= rs.getInt("id") %>">Delete</a></td>
</tr>

<%
}
%>
</table>

<%
if(request.getParameter("del") != null){
    int id = Integer.parseInt(request.getParameter("del"));
    PreparedStatement pst = con.prepareStatement("DELETE FROM students WHERE id=?");
    pst.setInt(1, id);
    pst.executeUpdate();
    response.sendRedirect("viewStudents.jsp");
}
%>

</body>
</html>
