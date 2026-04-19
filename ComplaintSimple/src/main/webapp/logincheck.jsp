<%
String u = request.getParameter("username");
String p = request.getParameter("password");

if(u.equals("admin") && p.equals("1234")){
    session.setAttribute("admin","true");
    response.sendRedirect("NewFile111.jsp");
}else{
    out.println("<h3>❌ Invalid Login</h3>");
}
%>