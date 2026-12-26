<%@page import="Project.ConnectionProvider" %>
<%@page import="java.sql.*" %>
<%@include file="adminAuth.jspf"%>
<%
if (!"POST".equalsIgnoreCase(request.getMethod())) {
    response.sendError(405);
    return;
}
if (!session.getAttribute("csrfToken").equals(request.getParameter("csrfToken"))) {
    response.sendError(403);
    return;
}
String email = request.getParameter("email");
try
{
    Connection con=ConnectionProvider.getCon();
    PreparedStatement ps=con.prepareStatement("update bloodrequest set status='completed' where email=? and status='pending'");
    ps.setString(1, email);
    ps.executeUpdate();
    response.sendRedirect("requestForBlood.jsp");
}
catch(Exception e)
{
    response.sendRedirect("requestForBlood.jsp");
}
%>