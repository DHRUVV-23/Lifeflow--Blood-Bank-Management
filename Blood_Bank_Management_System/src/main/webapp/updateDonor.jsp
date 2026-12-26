<%@ page import="java.sql.*" %>
<%@ page import="Project.ConnectionProvider" %>
<%@include file="adminAuth.jspf"%>
<%@include file="html.jspf"%>
<%
String idParam = request.getParameter("id");
if (idParam == null || idParam.trim().isEmpty()) {
    response.sendRedirect("viewDonors.jsp");
    return;
}

int id = 0;
try {
    id = Integer.parseInt(idParam);
} catch (Exception e) {
    response.sendRedirect("viewDonors.jsp");
    return;
}

Connection con = ConnectionProvider.getCon();
if (con == null) {
    response.sendRedirect("viewDonors.jsp");
    return;
}

PreparedStatement ps = con.prepareStatement("SELECT * FROM donor WHERE id=?");
ps.setInt(1, id);
ResultSet rs = ps.executeQuery();
if (!rs.next()) {
    response.sendRedirect("viewDonors.jsp");
    return;
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Update Donor #<%= id %> - LifeFlow Blood Bank</title>
  <link rel="stylesheet" href="style.css" type="text/css">
</head>
<body>

<%@include file="header.html"%>

<main class="main-wrapper">
  <div class="container" style="padding-top: 32px; padding-bottom: 48px;">

    <div class="page-header">
      <h1>Update Donor Record</h1>
      <p>Modify contact details, address, or demographic information for Donor #<%= id %></p>
    </div>

    <div class="container-narrow">
      <div class="form-card" style="margin-top: 0;">
        <form action="updateDonorAction.jsp" method="post" id="updateDonorForm">
          <input type="hidden" name="csrfToken" value="<%= session.getAttribute("csrfToken") %>">
          <input type="hidden" name="id" value="<%= rs.getInt("id") %>">

          <div class="form-grid">
            <!-- Full Name -->
            <div class="form-group">
              <label for="donorName">Full Name <span class="required">*</span></label>
              <input type="text" id="donorName" name="name" value="<%= escapeHtml(rs.getString("name")) %>" required>
            </div>

            <!-- Mobile Number -->
            <div class="form-group">
              <label for="donorMobile">Mobile Number <span class="required">*</span></label>
              <input type="tel" id="donorMobile" name="mobilenumber" value="<%= escapeHtml(rs.getString("mobilenumber")) %>" pattern="[0-9]{10}" title="10 digit phone number" required>
            </div>

            <!-- Father Name -->
            <div class="form-group">
              <label for="donorFather">Father's Name <span class="required">*</span></label>
              <input type="text" id="donorFather" name="father" value="<%= escapeHtml(rs.getString("father")) %>" required>
            </div>

            <!-- Mother Name -->
            <div class="form-group">
              <label for="donorMother">Mother's Name <span class="required">*</span></label>
              <input type="text" id="donorMother" name="mother" value="<%= escapeHtml(rs.getString("mother")) %>" required>
            </div>

            <!-- Gender -->
            <div class="form-group">
              <label for="donorGender">Gender <span class="required">*</span></label>
              <select id="donorGender" name="gender" required>
                <option value="Male" <%= "Male".equals(rs.getString("gender")) ? "selected" : "" %>>Male</option>
                <option value="Female" <%= "Female".equals(rs.getString("gender")) ? "selected" : "" %>>Female</option>
                <option value="Other" <%= "Other".equals(rs.getString("gender")) ? "selected" : "" %>>Other</option>
              </select>
            </div>

            <!-- Blood Group -->
            <div class="form-group">
              <label for="donorBloodGroup">Blood Group <span class="required">*</span></label>
              <select id="donorBloodGroup" name="bloodgroup" required>
                <option value="A+" <%= "A+".equals(rs.getString("bloodgroup")) ? "selected" : "" %>>A+</option>
                <option value="A-" <%= "A-".equals(rs.getString("bloodgroup")) ? "selected" : "" %>>A-</option>
                <option value="B+" <%= "B+".equals(rs.getString("bloodgroup")) ? "selected" : "" %>>B+</option>
                <option value="B-" <%= "B-".equals(rs.getString("bloodgroup")) ? "selected" : "" %>>B-</option>
                <option value="O+" <%= "O+".equals(rs.getString("bloodgroup")) ? "selected" : "" %>>O+</option>
                <option value="O-" <%= "O-".equals(rs.getString("bloodgroup")) ? "selected" : "" %>>O-</option>
                <option value="AB+" <%= "AB+".equals(rs.getString("bloodgroup")) ? "selected" : "" %>>AB+</option>
                <option value="AB-" <%= "AB-".equals(rs.getString("bloodgroup")) ? "selected" : "" %>>AB-</option>
              </select>
            </div>

            <!-- Email -->
            <div class="form-group form-grid-full">
              <label for="donorEmail">Email Address <span class="required">*</span></label>
              <input type="email" id="donorEmail" name="email" value="<%= escapeHtml(rs.getString("email")) %>" required>
            </div>

            <!-- Address -->
            <div class="form-group form-grid-full">
              <label for="donorAddress">Residential Address <span class="required">*</span></label>
              <textarea id="donorAddress" name="address" required><%= escapeHtml(rs.getString("address")) %></textarea>
            </div>
          </div>

          <div class="form-actions">
            <a href="viewDonors.jsp" class="btn btn-secondary">Cancel &amp; Return</a>
            <button type="submit" class="btn btn-primary">
              <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"></path><polyline points="17 21 17 13 7 13 7 21"></polyline><polyline points="7 3 7 8 15 8"></polyline></svg>
              Save Changes
            </button>
          </div>
        </form>
      </div>
    </div>

  </div>
</main>

<footer class="site-footer">
  <div class="footer-bottom" style="margin: 0;">
    &copy; 2026 LifeFlow Blood Bank System. All rights reserved.
  </div>
</footer>

</body>
</html>
