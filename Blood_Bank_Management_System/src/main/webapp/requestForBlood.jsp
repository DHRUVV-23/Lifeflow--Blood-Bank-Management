<%@page import="Project.ConnectionProvider"%>
<%@page import="java.sql.*"%>
<%@include file="adminAuth.jspf"%>
<%@include file="html.jspf"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Pending Blood Requests - LifeFlow Blood Bank</title>
  <link rel="stylesheet" href="style.css" type="text/css">
</head>
<body>

<%@include file="header.html"%>

<main class="main-wrapper">
  <div class="container" style="padding-top: 32px; padding-bottom: 48px;">

    <div style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:16px; margin-bottom: 28px;">
      <div>
        <h1 style="font-size:2rem; margin-bottom:4px;">Pending Blood Requests</h1>
        <p style="color:var(--slate-500); margin:0;">Urgent requests received through the public portal awaiting hospital dispatch or coordination.</p>
      </div>
      <div>
        <a href="requestCompleted.jsp" class="btn btn-secondary">
          <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path><polyline points="22 4 12 14.01 9 11.01"></polyline></svg>
          View Completed Requests &rarr;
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
          <input type="text" id="reqSearchInput" placeholder="Search by recipient name, phone, or email..." onkeyup="filterRequests()">
        </div>

        <div style="display:flex; align-items:center; gap:12px;">
          <span class="badge badge-warning" id="reqCountBadge" style="padding:6px 14px; font-size:0.85rem;">
            Loading requests...
          </span>
        </div>
      </div>

      <div class="table-responsive">
        <table class="modern-table" id="reqTable">
          <thead>
            <tr>
              <th>Patient / Recipient</th>
              <th>Contact Phone</th>
              <th>Email Address</th>
              <th>Required Group</th>
              <th>Status</th>
              <th style="text-align:center;">Action Options</th>
            </tr>
          </thead>
          <tbody>
            <%
            int reqCount = 0;
            try {
                Connection con = ConnectionProvider.getCon();
                if (con != null) {
                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM bloodrequest WHERE status='pending'");
                    while (rs.next()) {
                        reqCount++;
                        String email = rs.getString("email");
            %>
              <tr class="request-row">
                <td><strong style="color:var(--slate-900);"><%= escapeHtml(rs.getString("name")) %></strong></td>
                <td>
                  <a href="tel:<%= escapeHtml(rs.getString("mobilenumber")) %>" style="color:var(--slate-800); font-weight:600;">
                    <%= escapeHtml(rs.getString("mobilenumber")) %>
                  </a>
                </td>
                <td>
                  <a href="mailto:<%= escapeHtml(email) %>" style="color:var(--slate-600); font-size:0.9rem;">
                    <%= escapeHtml(email) %>
                  </a>
                </td>
                <td>
                  <span class="badge badge-blood"><%= escapeHtml(rs.getString("bloodgroup")) %></span>
                </td>
                <td>
                  <span class="badge badge-warning">Pending Review</span>
                </td>
                <td style="text-align:center;">
                  <div class="table-actions" style="justify-content:center;">
                    <!-- Mark as Done Form -->
                    <form action="requestForBloodDone.jsp" method="post" style="display:inline;">
                      <input type="hidden" name="email" value="<%= escapeHtml(email) %>">
                      <input type="hidden" name="csrfToken" value="<%= session.getAttribute("csrfToken") %>">
                      <button type="submit" class="btn btn-success btn-sm" title="Mark as Fulfilled">
                        <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"></polyline></svg>
                        Fulfill
                      </button>
                    </form>

                    <!-- Delete Request Form -->
                    <form action="requestForBloodDelete.jsp" method="post" onsubmit="return confirm('Are you sure you want to dismiss this blood request?');" style="display:inline;">
                      <input type="hidden" name="email" value="<%= escapeHtml(email) %>">
                      <input type="hidden" name="csrfToken" value="<%= session.getAttribute("csrfToken") %>">
                      <button type="submit" class="btn btn-danger btn-sm" title="Dismiss Request">
                        <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path></svg>
                        Dismiss
                      </button>
                    </form>
                  </div>
                </td>
              </tr>
            <%
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            if (reqCount == 0) {
            %>
              <tr>
                <td colspan="6">
                  <div class="empty-state">
                    <svg class="empty-state-icon" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
                    <h3>No Pending Requests</h3>
                    <p>All incoming blood requests have been fulfilled or dismissed. New requests submitted via the portal will appear here.</p>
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
  function filterRequests() {
    var query = document.getElementById('reqSearchInput').value.toLowerCase().trim();
    var rows = document.querySelectorAll('.request-row');
    var visible = 0;

    rows.forEach(function(row) {
      var text = row.textContent.toLowerCase();
      if (query === "" || text.indexOf(query) !== -1) {
        row.style.display = "";
        visible++;
      } else {
        row.style.display = "none";
      }
    });

    var badge = document.getElementById('reqCountBadge');
    if (badge) {
      badge.textContent = visible + " Pending Request" + (visible === 1 ? "" : "s");
    }
  }

  document.addEventListener('DOMContentLoaded', function() {
    filterRequests();
  });
</script>

</body>
</html>
