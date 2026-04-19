<%@ page import="java.sql.*" %>

<html>
<head>
<title>Processing</title>

<style>
body {
    margin: 0;
    font-family: 'Segoe UI', sans-serif;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;

    background: linear-gradient(-45deg, #43e97b, #38f9d7, #667eea, #764ba2);
    background-size: 400% 400%;
    animation: bg 10s ease infinite;
}

@keyframes bg {
    0% {background-position: 0% 50%;}
    50% {background-position: 100% 50%;}
    100% {background-position: 0% 50%;}
}

.box {
    padding: 40px;
    border-radius: 20px;
    text-align: center;

    background: rgba(255,255,255,0.15);
    backdrop-filter: blur(15px);

    box-shadow: 0 20px 50px rgba(0,0,0,0.4);
    width: 350px;

    animation: pop 0.6s ease;
}

@keyframes pop {
    from {transform: scale(0.7); opacity: 0;}
    to {transform: scale(1); opacity: 1;}
}

.success {
    color: #00ffcc;
    font-size: 22px;
    text-shadow: 0 0 10px rgba(0,255,200,0.7);
}

.error {
    color: #ff4d4d;
    font-size: 20px;
}

a {
    display: block;
    margin-top: 20px;
    text-decoration: none;
    font-weight: bold;
    color: white;
    transition: 0.3s;
}

a:hover {
    text-shadow: 0 0 10px white;
}
</style>

</head>

<body>

<div class="box">

<%
String name = request.getParameter("name");
String email = request.getParameter("email");
String issue = request.getParameter("issue");

try {
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/complaindb",
        "root",
        "root"
    );

    PreparedStatement ps = con.prepareStatement(
        "INSERT INTO complaint VALUES(NULL,?,?,?,?)"
    );

    ps.setString(1, name);
    ps.setString(2, email);
    ps.setString(3, issue);
    ps.setString(4, "Pending");

    ps.executeUpdate();
%>

<h2 class="success"> Complaint Submitted Successfully</h2>
<a href="ADVJAVAindex.jsp">➕ Add Another</a>
<a href="NewFile111.jsp"> View Complaints</a>

<%

} catch(Exception e) {
%>

<h2 class="error">❌ Error Occurred</h2>

<pre style="text-align:left; font-size:12px; color:white;">
<%
e.printStackTrace(new java.io.PrintWriter(out));
%>
</pre>

<a href="ADVJAVAindex.jsp">⬅ Go Back</a>

<%
}
%>

</div>

</body>
</html>