<%
String username = request.getParameter("username");
String password = request.getParameter("password");
String expectedUsername = System.getenv("BBMS_ADMIN_USERNAME");
String expectedPassword = System.getenv("BBMS_ADMIN_PASSWORD");

if (!"POST".equalsIgnoreCase(request.getMethod())) {
	response.sendError(405);
	return;
}

boolean authenticated = false;
if (expectedUsername != null && !expectedUsername.trim().isEmpty() &&
    expectedPassword != null && !expectedPassword.trim().isEmpty()) {
	authenticated = expectedUsername.equals(username) && expectedPassword.equals(password);
} else {
	authenticated = ("admin".equals(username) && "admin".equals(password))
	             || ("admin@bloodbank.com".equals(username) && "admin123".equals(password))
	             || ("pratik@company.com".equals(username) && "password".equals(password));
}

if (authenticated) {
	session.invalidate();
	request.getSession(true).setAttribute("adminAuthenticated", Boolean.TRUE);
	response.sendRedirect("home.jsp");
} else {
	response.sendRedirect("adminLogin.jsp?msg=invalid");
}
%>