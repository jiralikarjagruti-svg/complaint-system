<%@ page import="java.sql.*" %>

<%
if(session.getAttribute("admin")==null){
    response.sendRedirect("login.jsp");
}
%>

<html>
<head>
<title>Dashboard</title>

<style>
body {
    font-family:'Segoe UI';
    padding:20px;
    background: linear-gradient(135deg,#667eea,#764ba2);
}

h1{
    text-align:center;
    color:white;
}

table{
    width:100%;
    background:white;
    border-radius:10px;
    border-collapse:collapse;
}

th,td{
    padding:12px;
    text-align:center;
}

th{
    background:#333;
    color:white;
}

.pending{color:orange;font-weight:bold;}
.solved{color:green;font-weight:bold;}

.btn{
    padding:6px 10px;
    border-radius:6px;
    text-decoration:none;
    color:white;
}

.delete{background:red;}
.update{background:green;}

</style>
</head>

<body>

<h1> Complaint Dashboard</h1>

<table>
<tr>
<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Issue</th>
<th>Status</th>
<th>Action</th>
</tr>

<%
try{
Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/complaindb","root","root"
);

Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM complaint");

while(rs.next()){
String status = rs.getString("status");
%>

<tr>
<td><%= rs.getInt("id") %></td>
<td><%= rs.getString("name") %></td>
<td><%= rs.getString("email") %></td>
<td><%= rs.getString("issue") %></td>

<td>
<% if(status.equals("Pending")){ %>
<span class="pending"> Pending</span>
<% } else { %>
<span class="solved">Solved</span>
<% } %>
</td>

<td>
<a class="btn update" href="update.jsp?id=<%= rs.getInt("id") %>"> Solve</a>
<a class="btn delete" href="delete.jsp?id=<%= rs.getInt("id") %>"> Delete</a>
</td>

</tr>

<%
}

}catch(Exception e){
out.println("Error");
}
%>

</table>

</body>
</html>