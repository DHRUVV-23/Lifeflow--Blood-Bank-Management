<%@ page import="java.sql.*" %>
<%@ page import="Project.ConnectionProvider" %>
<%@include file="adminAuth.jspf"%>
<%@include file="html.jspf"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Donor Directory - LifeFlow Blood Bank</title>
  <link rel="stylesheet" href="style.css" type="text/css">
</head>
<body>

<%@include file="header.html"%>

<main class="main-wrapper">
  <div class="container" style="padding-top: 32px; padding-bottom: 48px;">

    <div style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:16px; margin-bottom: 28px;">
      <div>
        <h1 style="font-size:2rem; margin-bottom:4px;">Donor Directory</h1>
        <p style="color:var(--slate-500); margin:0;">Complete registry of volunteer blood donors. Search, view, update, or remove records.</p>
      </div>
      <div>
        <a href="addNewDonor.jsp" class="btn btn-primary">
          <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
          Register New Donor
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
          <input type="text" id="donorSearchInput" placeholder="Search by name, phone, email, address..." onkeyup="filterDonors()">
        </div>

        <div style="display:flex; align-items:center; gap:12px; flex-wrap:wrap;">
          <select id="bgFilter" onchange="filterDonors()" style="width:auto; min-width:160px; padding:10px 36px 10px 14px; font-size:0.9rem;">
            <option value="">All Blood Groups</option>
            <option value="A+">A+</option>
            <option value="A-">A-</option>
            <option value="B+">B+</option>
            <option value="B-">B-</option>
            <option value="O+">O+</option>
            <option value="O-">O-</option>
            <option value="AB+">AB+</option>
            <option value="AB-">AB-</option>
          </select>
          <span class="badge badge-slate" id="matchBadge" style="padding:6px 14px; font-size:0.85rem;">
            Loading donors...
          </span>
        </div>
      </div>

      <!-- Responsive Donors Table -->
      <div class="table-responsive">
        <table class="modern-table" id="donorsTable">
          <thead>
            <tr>
              <th>ID</th>
              <th>Donor Name</th>
              <th>Parents</th>
              <th>Contact Phone</th>
              <th>Gender</th>
              <th>Email</th>
              <th>Blood Type</th>
              <th>Address</th>
              <th style="text-align:center;">Actions</th>
            </tr>
          </thead>
          <tbody>
            <%
            int count = 0;
            try {
                Connection con = ConnectionProvider.getCon();
                if (con != null) {
                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM donor ORDER BY id DESC");
                    while(rs.next()) {
                        count++;
                        String bg = rs.getString("bloodgroup");
                        String gender = rs.getString("gender");
            %>
              <tr class="donor-row" data-bg="<%= escapeHtml(bg) %>">
                <td><span style="font-weight:700; color:var(--slate-500);">#<%= rs.getInt("id") %></span></td>
                <td>
                  <strong style="color:var(--slate-900);"><%= escapeHtml(rs.getString("name")) %></strong>
                </td>
                <td style="font-size:0.85rem; color:var(--slate-600);">
                  <div>F: <%= escapeHtml(rs.getString("father")) %></div>
                  <div>M: <%= escapeHtml(rs.getString("mother")) %></div>
                </td>
                <td>
                  <a href="tel:<%= escapeHtml(rs.getString("mobilenumber")) %>" style="color:var(--slate-800); font-weight:600;">
                    <%= escapeHtml(rs.getString("mobilenumber")) %>
                  </a>
                </td>
                <td>
                  <span class="badge badge-slate"><%= escapeHtml(gender) %></span>
                </td>
                <td>
                  <a href="mailto:<%= escapeHtml(rs.getString("email")) %>" style="color:var(--slate-600); font-size:0.9rem;">
                    <%= escapeHtml(rs.getString("email")) %>
                  </a>
                </td>
                <td>
                  <span class="badge badge-blood"><%= escapeHtml(bg) %></span>
                </td>
                <td style="max-width:200px; font-size:0.875rem; color:var(--slate-600);">
                  <%= escapeHtml(rs.getString("address")) %>
                </td>
                <td style="text-align:center;">
                  <div class="table-actions" style="justify-content:center;">
                    <a href="updateDonor.jsp?id=<%= rs.getInt("id") %>" class="btn btn-secondary btn-sm" title="Edit Donor Details">
                      <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path></svg>
                      Edit
                    </a>
                    <form action="deleteDonor.jsp" method="post" onsubmit="return confirm('Are you sure you want to permanently delete this donor?');" style="display:inline;">
                      <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
                      <input type="hidden" name="csrfToken" value="<%= session.getAttribute("csrfToken") %>">
                      <button type="submit" class="btn btn-danger btn-sm" title="Delete Donor">
                        <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path></svg>
                        Delete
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
            if (count == 0) {
            %>
              <tr id="initialEmptyRow">
                <td colspan="9">
                  <div class="empty-state">
                    <svg class="empty-state-icon" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"></path></svg>
                    <h3>No Donors Found</h3>
                    <p>No registered blood donors were found in the database. Click "Register New Donor" to add one.</p>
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
  function filterDonors() {
    var search = document.getElementById('donorSearchInput').value.toLowerCase().trim();
    var bgFilter = document.getElementById('bgFilter').value.toUpperCase().trim();
    var rows = document.querySelectorAll('.donor-row');
    var visibleCount = 0;

    rows.forEach(function(row) {
      var rowText = row.textContent.toLowerCase();
      var rowBg = (row.getAttribute('data-bg') || '').toUpperCase().trim();

      var matchesSearch = search === "" || rowText.indexOf(search) !== -1;
      var matchesBg = bgFilter === "" || rowBg === bgFilter;

      if (matchesSearch && matchesBg) {
        row.style.display = "";
        visibleCount++;
      } else {
        row.style.display = "none";
      }
    });

    var badge = document.getElementById('matchBadge');
    if (badge) {
      badge.textContent = visibleCount + " Donor" + (visibleCount === 1 ? "" : "s") + " Found";
    }
  }

  // Initial count
  document.addEventListener('DOMContentLoaded', function() {
    filterDonors();
  });
</script>

</body>
</html>
