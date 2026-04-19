<%@ page import="java.sql.*" %>

<%
String id = request.getParameter("id");

try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/complaindb","root","root"
    );

    PreparedStatement ps = con.prepareStatement(
        "UPDATE complaint SET status='Solved' WHERE id=?"
    );

    ps.setInt(1,Integer.parseInt(id));
    ps.executeUpdate();

    response.sendRedirect("NewFile111.jsp");

}catch(Exception e){
    out.println("Error");
}
%>