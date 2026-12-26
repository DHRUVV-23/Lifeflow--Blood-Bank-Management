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
String bloodgroup = request.getParameter("bloodgroup");
String indec = request.getParameter("incdec");
String units = request.getParameter("units");
try
{
    int units1 = Integer.parseInt(units);
    if (units1 <= 0
            || !java.util.Arrays.asList("A+", "A-", "B+", "B-", "O+", "O-", "AB+", "AB-").contains(bloodgroup)
            || !("inc".equals(indec) || "dec".equals(indec))) {
        response.sendRedirect("manageStock.jsp?msg=invalid");
        return;
    }
    Connection con = ConnectionProvider.getCon();
    if (con == null) {
        response.sendRedirect("manageStock.jsp?msg=db_error");
        return;
    }
    String sql = "inc".equals(indec)
        ? "UPDATE stock SET units = units + ? WHERE bloodgroup = ?"
        : "UPDATE stock SET units = units - ? WHERE bloodgroup = ? AND units >= ?";
    PreparedStatement ps = con.prepareStatement(sql);
    ps.setInt(1, units1);
    ps.setString(2, bloodgroup);
    if ("dec".equals(indec)) {
        ps.setInt(3, units1);
    }
    if (ps.executeUpdate() != 1) {
        response.sendRedirect("manageStock.jsp?msg=insufficient");
        return;
    }
    response.sendRedirect("manageStock.jsp?msg=valid");
}
catch(Exception e)
{
    e.printStackTrace();
    response.sendRedirect("manageStock.jsp?msg=invalid");
}
%>