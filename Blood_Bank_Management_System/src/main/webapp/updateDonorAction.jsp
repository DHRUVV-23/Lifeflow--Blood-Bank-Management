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

int id = 0;
try {
    id = Integer.parseInt(request.getParameter("id"));
} catch (Exception e) {
    response.sendRedirect("viewDonors.jsp");
    return;
}

String name = request.getParameter("name");
String father = request.getParameter("father");
String mother = request.getParameter("mother");
String mobilenumber = request.getParameter("mobilenumber");
String gender = request.getParameter("gender");
String email = request.getParameter("email");
String bloodgroup = request.getParameter("bloodgroup");
String address = request.getParameter("address");

if (name == null || name.trim().isEmpty() || father == null || father.trim().isEmpty()
        || mother == null || mother.trim().isEmpty() || mobilenumber == null || mobilenumber.trim().isEmpty()
        || email == null || email.trim().isEmpty() || address == null || address.trim().isEmpty()
        || !java.util.Arrays.asList("Male", "Female", "Other").contains(gender)
        || !java.util.Arrays.asList("A+", "A-", "B+", "B-", "O+", "O-", "AB+", "AB-").contains(bloodgroup)) {
    response.sendRedirect("viewDonors.jsp");
    return;
}

try {
    Connection con = ConnectionProvider.getCon();
    if (con != null) {
        PreparedStatement ps = con.prepareStatement(
            "UPDATE donor SET name=?, father=?, mother=?, mobilenumber=?, gender=?, email=?, bloodgroup=?, address=? WHERE id=?"
        );
        ps.setString(1, name.trim());
        ps.setString(2, father.trim());
        ps.setString(3, mother.trim());
        ps.setString(4, mobilenumber.trim());
        ps.setString(5, gender);
        ps.setString(6, email.trim());
        ps.setString(7, bloodgroup);
        ps.setString(8, address.trim());
        ps.setInt(9, id);
        ps.executeUpdate();
    }
} catch (Exception e) {
    e.printStackTrace();
}
response.sendRedirect("viewDonors.jsp");
%>
