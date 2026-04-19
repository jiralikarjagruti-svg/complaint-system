<%@ page import="java.sql.*" %>

<html>
<head>
<title>Delete</title>

<style>
body {
    font-family: 'Segoe UI';
    background: linear-gradient(135deg, #ff416c, #ff4b2b);
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}

.box{
    background:white;
    padding:30px;
    border-radius:15px;
    text-align:center;
    box-shadow:0 20px 40px rgba(0,0,0,0.3);
}

h2{
    color:#ff416c;
}

a{
    display:inline-block;
    margin-top:15px;
    padding:10px 15px;
    text-decoration:none;
    background:#ff416c;
    color:white;
    border-radius:8px;
}
</style>

</head>

<body>

<div class="box">

<%
String id = request.getParameter("id");

try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/complaindb",
        "root",
        "root"
    );

    PreparedStatement ps = con.prepareStatement(
        "DELETE FROM complaint WHERE id=?"
    );

    ps.setInt(1,Integer.parseInt(id));
    ps.executeUpdate();
%>

<h2>Complaint Deleted Successfully</h2>
<a href="NewFile111.jsp">⬅ Back to Dashboard</a>

<%

}catch(Exception e){
%>

<h2> Error while deleting</h2>

<pre>
<%
e.printStackTrace(new java.io.PrintWriter(out));
%>
</pre>

<a href="NewFile111.jsp">⬅ Back</a>

<%
}
%>

</div>

</body>
</html>