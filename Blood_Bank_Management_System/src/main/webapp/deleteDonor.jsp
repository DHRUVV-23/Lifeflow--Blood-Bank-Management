<%@ page import="java.sql.*" %>
<%@ page import="Project.ConnectionProvider" %>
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

try {
    String idParam = request.getParameter("id");
    if (idParam != null && !idParam.trim().isEmpty()) {
        int id = Integer.parseInt(idParam);
        Connection con = ConnectionProvider.getCon();
        if (con != null) {
            PreparedStatement ps = con.prepareStatement("DELETE FROM donor WHERE id=?");
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
} catch (Exception e) {
    e.printStackTrace();
}
response.sendRedirect("viewDonors.jsp");
%>
