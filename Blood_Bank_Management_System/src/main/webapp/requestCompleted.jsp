<%@ page import="java.sql.*" %>
<%@ page import="Project.ConnectionProvider" %>
<%@include file="adminAuth.jspf"%>
<%@include file="html.jspf"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Completed Blood Requests - LifeFlow Blood Bank</title>
  <link rel="stylesheet" href="style.css" type="text/css">
</head>
<body>

<%@include file="header.html"%>

<main class="main-wrapper">
  <div class="container" style="padding-top: 32px; padding-bottom: 48px;">

    <div style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:16px; margin-bottom: 28px;">
      <div>
        <h1 style="font-size:2rem; margin-bottom:4px;">Completed Blood Dispatches</h1>
        <p style="color:var(--slate-500); margin:0;">Historical record of all blood requests that were successfully fulfilled and dispatched.</p>
      </div>
      <div>
        <a href="requestForBlood.jsp" class="btn btn-secondary">
          &larr; Back to Pending Requests
        </a>
      </div>
    </div>

    <div class="table-card">
      <!-- Search & Filter Toolbar -->
      <div class="table-toolbar">
        <div class="search-box">
          <svg class="search-box-icon" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
            <circle cx="11" cy="11" r="8"></circle>
            <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
          </svg>
          <input type="text" id="compSearchInput" placeholder="Search fulfilled requests..." onkeyup="filterCompleted()">
        </div>

        <div style="display:flex; align-items:center; gap:12px;">
          <span class="badge badge-success" id="compCountBadge" style="padding:6px 14px; font-size:0.85rem;">
            Loading records...
          </span>
        </div>
      </div>

      <div class="table-responsive">
        <table class="modern-table" id="compTable">
          <thead>
            <tr>
              <th>Recipient Name</th>
              <th>Contact Phone</th>
              <th>Email Address</th>
              <th>Blood Type</th>
              <th>Status</th>
            </tr>
          </thead>
          <tbody>
            <%
            int compCount = 0;
            try {
                Connection con = ConnectionProvider.getCon();
                if (con != null) {
                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM bloodrequest WHERE status='completed'");
                    while(rs.next()) {
                        compCount++;
            %>
              <tr class="completed-row">
                <td><strong style="color:var(--slate-900);"><%= escapeHtml(rs.getString("name")) %></strong></td>
                <td>
                  <a href="tel:<%= escapeHtml(rs.getString("mobilenumber")) %>" style="color:var(--slate-800); font-weight:600;">
                    <%= escapeHtml(rs.getString("mobilenumber")) %>
                  </a>
                </td>
                <td>
                  <a href="mailto:<%= escapeHtml(rs.getString("email")) %>" style="color:var(--slate-600); font-size:0.9rem;">
                    <%= escapeHtml(rs.getString("email")) %>
                  </a>
                </td>
                <td>
                  <span class="badge badge-blood"><%= escapeHtml(rs.getString("bloodgroup")) %></span>
                </td>
                <td>
                  <span class="badge badge-success">
                    <svg width="12" height="12" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"></polyline></svg>
                    Dispatched / Fulfilled
                  </span>
                </td>
              </tr>
            <%
                    }
                }
            } catch(Exception e) {
                e.printStackTrace();
            }
            if (compCount == 0) {
            %>
              <tr>
                <td colspan="5">
                  <div class="empty-state">
                    <svg class="empty-state-icon" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
                    <h3>No Completed Requests Yet</h3>
                    <p>When pending blood requests are marked as fulfilled, they will be archived here.</p>
                  </div>
                </td>
              </tr>
            <% } %>
          </tbody>
        </table>
      </div>
    </div>

  </div>
</main>

<footer class="site-footer">
  <div class="footer-bottom" style="margin: 0;">
    &copy; 2026 LifeFlow Blood Bank System. All rights reserved.
  </div>
</footer>

<script>
  function filterCompleted() {
    var q = document.getElementById('compSearchInput').value.toLowerCase().trim();
    var rows = document.querySelectorAll('.completed-row');
    var visible = 0;

    rows.forEach(function(row) {
      var text = row.textContent.toLowerCase();
      if (q === "" || text.indexOf(q) !== -1) {
        row.style.display = "";
        visible++;
      } else {
        row.style.display = "none";
      }
    });

    var badge = document.getElementById('compCountBadge');
    if (badge) {
      badge.textContent = visible + " Completed Request" + (visible === 1 ? "" : "s");
    }
  }

  document.addEventListener('DOMContentLoaded', function() {
    filterCompleted();
  });
</script>

</body>
</html>
