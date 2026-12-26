<%@ page import="Project.ConnectionProvider" %>
<%@ page import="java.sql.*" %>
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
    response.sendRedirect("addNewDonor.jsp?msg=invalid");
    return;
}

try {
    Connection con = ConnectionProvider.getCon();
    if (con == null) {
        throw new SQLException("Database connection unavailable");
    }

    // ✅ Updated with column names
    String sql = "INSERT INTO donor (name, father, mother, mobilenumber, gender, email, bloodgroup, address) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
    PreparedStatement ps = con.prepareStatement(sql);

    ps.setString(1, name);
    ps.setString(2, father);
    ps.setString(3, mother);
    ps.setString(4, mobilenumber);
    ps.setString(5, gender);
    ps.setString(6, email);
    ps.setString(7, bloodgroup);
    ps.setString(8, address);

    ps.executeUpdate();

    response.sendRedirect("addNewDonor.jsp?msg=valid");

} catch (Exception e) {
    // ✅ Print the actual error to server logs
    e.printStackTrace();

    // Optional: Show error message in debug mode (not recommended in production)
    // out.println("Error: " + e.getMessage());

    response.sendRedirect("addNewDonor.jsp?msg=invalid");
}
%>
