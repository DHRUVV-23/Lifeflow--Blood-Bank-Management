<%@page import="Project.ConnectionProvider"%>
<%@page import="java.sql.*"%>
<%@include file="adminAuth.jspf"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Add New Donor - LifeFlow Blood Bank</title>
  <link rel="stylesheet" href="style.css" type="text/css">
</head>
<body>

<%@include file="header.html"%>

<main class="main-wrapper">
  <div class="container" style="padding-top: 32px; padding-bottom: 48px;">
    
    <div class="page-header">
      <h1>Register New Donor</h1>
      <p>Enter donor medical and contact details to enroll them into the central blood bank directory.</p>
    </div>

    <div class="container-narrow">
      <%
      String msg = request.getParameter("msg");
      if ("valid".equals(msg)) {
      %>
        <div class="alert alert-success">
          <svg class="alert-icon" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
          <div>
            <strong>Donor Saved Successfully!</strong> The new donor record has been registered in the database.
          </div>
        </div>
      <% } else if ("invalid".equals(msg)) { %>
        <div class="alert alert-danger">
          <svg class="alert-icon" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
          <div>
            <strong>Error Saving Donor:</strong> Please verify all required fields, mobile format, or check if the mobile number is already registered.
          </div>
        </div>
      <% } %>

      <div class="form-card" style="margin-top: 0;">
        <form action="addNewDonorAction.jsp" method="post" id="addDonorForm">
          <input type="hidden" name="csrfToken" value="<%= session.getAttribute("csrfToken") %>">

          <div class="form-grid">
            <!-- Full Name -->
            <div class="form-group">
              <label for="donorName">Full Name <span class="required">*</span></label>
              <input type="text" id="donorName" name="name" placeholder="Donor's Full Name" required autocomplete="name">
            </div>

            <!-- Mobile Number -->
            <div class="form-group">
              <label for="donorMobile">Mobile Number <span class="required">*</span></label>
              <input type="tel" id="donorMobile" name="mobilenumber" placeholder="10-digit Phone Number" pattern="[0-9]{10}" title="10 digit phone number" required autocomplete="tel">
              <div class="input-hint">Must be 10 digits and unique</div>
            </div>

            <!-- Father Name -->
            <div class="form-group">
              <label for="donorFather">Father's Name <span class="required">*</span></label>
              <input type="text" id="donorFather" name="father" placeholder="Father's Full Name" required>
            </div>

            <!-- Mother Name -->
            <div class="form-group">
              <label for="donorMother">Mother's Name <span class="required">*</span></label>
              <input type="text" id="donorMother" name="mother" placeholder="Mother's Full Name" required>
            </div>

            <!-- Gender -->
            <div class="form-group">
              <label for="donorGender">Gender <span class="required">*</span></label>
              <select id="donorGender" name="gender" required>
                <option value="Male" selected>Male</option>
                <option value="Female">Female</option>
                <option value="Other">Other</option>
              </select>
            </div>

            <!-- Blood Group -->
            <div class="form-group">
              <label for="donorBloodGroup">Blood Group <span class="required">*</span></label>
              <select id="donorBloodGroup" name="bloodgroup" required>
                <option value="A+">A+</option>
                <option value="A-">A-</option>
                <option value="B+">B+</option>
                <option value="B-">B-</option>
                <option value="O+" selected>O+</option>
                <option value="O-">O-</option>
                <option value="AB+">AB+</option>
                <option value="AB-">AB-</option>
              </select>
            </div>

            <!-- Email -->
            <div class="form-group form-grid-full">
              <label for="donorEmail">Email Address <span class="required">*</span></label>
              <input type="email" id="donorEmail" name="email" placeholder="donor@example.com" required autocomplete="email">
            </div>

            <!-- Address -->
            <div class="form-group form-grid-full">
              <label for="donorAddress">Residential Address <span class="required">*</span></label>
              <textarea id="donorAddress" name="address" placeholder="Enter complete residential address, city, and pin code" required></textarea>
            </div>
          </div>

          <div class="form-actions">
            <button type="reset" class="btn btn-secondary">Clear Form</button>
            <button type="submit" class="btn btn-primary">
              <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"></path><polyline points="17 21 17 13 7 13 7 21"></polyline><polyline points="7 3 7 8 15 8"></polyline></svg>
              Save Donor Details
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