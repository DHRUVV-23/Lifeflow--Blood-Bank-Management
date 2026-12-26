<%@page import="Project.ConnectionProvider"%>
<%@page import="java.sql.*"%>
<%
String name = request.getParameter("name");
String mobilenumber = request.getParameter("mobilenumber");
String email = request.getParameter("email");
String bloodgroup = request.getParameter("bloodgroup");
String status = "pending";

if (name == null || name.trim().isEmpty() || mobilenumber == null || mobilenumber.trim().isEmpty()
		|| email == null || email.trim().isEmpty()
		|| !java.util.Arrays.asList("A+", "A-", "B+", "B-", "O+", "O-", "AB+", "AB-").contains(bloodgroup)) {
	response.sendRedirect("index.jsp?msg=invalid#request-blood");
	return;
}

try {
	Connection con = ConnectionProvider.getCon();
	if (con == null) {
		throw new SQLException("Database connection unavailable");
	}
	PreparedStatement ps = con.prepareStatement("insert into bloodrequest (name, mobilenumber, email, bloodgroup, status) values(?,?,?,?,?)");
	ps.setString(1, name.trim());
	ps.setString(2, mobilenumber.trim());
	ps.setString(3, email.trim());
	ps.setString(4, bloodgroup.trim());
	ps.setString(5, status);
	ps.executeUpdate();
	response.sendRedirect("index.jsp?msg=valid#request-blood");
} catch(Exception e) {
	e.printStackTrace();
	response.sendRedirect("index.jsp?msg=invalid#request-blood");
}
%>