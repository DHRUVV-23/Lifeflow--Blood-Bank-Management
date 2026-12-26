<%@page import="Project.ConnectionProvider"%>
<%@page import="java.sql.*"%>
<%@include file="adminAuth.jspf"%>
<%@include file="html.jspf"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin Dashboard - LifeFlow Blood Bank</title>
  <link rel="stylesheet" href="style.css" type="text/css">
</head>
<body>

<%@include file="header.html"%>

<%
int totalDonors = 0;
int totalUnits = 0;
int pendingRequests = 0;
int completedRequests = 0;
boolean dbConnected = true;

java.util.Map<String, Integer> stockMap = new java.util.LinkedHashMap<String, Integer>();
String[] groups = {"A+", "A-", "B+", "B-", "O+", "O-", "AB+", "AB-"};
for (String g : groups) {
    stockMap.put(g, 0);
}

try {
    Connection con = ConnectionProvider.getCon();
    if (con != null) {
        Statement st = con.createStatement();

        // 1. Total Donors
        ResultSet rsDonors = st.executeQuery("SELECT COUNT(*) FROM donor");
        if (rsDonors.next()) totalDonors = rsDonors.getInt(1);

        // 2. Total Blood Units & Breakdown
        ResultSet rsStock = st.executeQuery("SELECT bloodgroup, units FROM stock");
        while (rsStock.next()) {
            String bg = rsStock.getString("bloodgroup");
            int u = rsStock.getInt("units");
            stockMap.put(bg, u);
            totalUnits += u;
        }

        // 3. Pending Requests
        ResultSet rsPending = st.executeQuery("SELECT COUNT(*) FROM bloodrequest WHERE status='pending'");
        if (rsPending.next()) pendingRequests = rsPending.getInt(1);

        // 4. Completed Requests
        ResultSet rsCompleted = st.executeQuery("SELECT COUNT(*) FROM bloodrequest WHERE status='completed'");
        if (rsCompleted.next()) completedRequests = rsCompleted.getInt(1);
    } else {
        dbConnected = false;
    }
} catch (Exception e) {
    dbConnected = false;
    e.printStackTrace();
}
%>

<main class="main-wrapper">
  <div class="container" style="padding-top: 32px; padding-bottom: 48px;">
    
    <% if (!dbConnected) { %>
      <div class="alert alert-warning">
        <svg class="alert-icon" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z"/>
        </svg>
        <div>
          <strong>Database Notice:</strong> Unable to connect to MySQL database. Please make sure MySQL is running and configured as specified in <code>README.md</code>.
        </div>
      </div>
    <% } %>

    <!-- Header Section -->
    <div style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:16px; margin-bottom: 32px;">
      <div>
        <h1 style="font-size:2rem; margin-bottom:4px;">Operations Dashboard</h1>
        <p style="color:var(--slate-500); margin:0;">Live inventory metrics, donor tracking, and pending blood dispatches.</p>
      </div>
      <div style="display:flex; gap:10px;">
        <a href="addNewDonor.jsp" class="btn btn-primary btn-sm">
          <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
          Add Donor
        </a>
        <a href="manageStock.jsp" class="btn btn-secondary btn-sm">
          <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><polyline points="23 6 13.5 15.5 8.5 10.5 1 18"></polyline><polyline points="17 6 23 6 23 12"></polyline></svg>
          Manage Stock
        </a>
      </div>
    </div>

    <!-- 4 KPI Stat Cards -->
    <div class="dashboard-grid">
      <!-- Total Donors -->
      <div class="kpi-card">
        <div class="kpi-icon-wrap kpi-icon-red">
          <svg width="24" height="24" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
            <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
            <circle cx="9" cy="7" r="4"></circle>
            <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
            <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
          </svg>
        </div>
        <div>
          <div class="kpi-value"><%= totalDonors %></div>
          <div class="kpi-label">Registered Donors</div>
        </div>
      </div>

      <!-- Total Units in Stock -->
      <div class="kpi-card">
        <div class="kpi-icon-wrap kpi-icon-blue">
          <svg width="24" height="24" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
            <path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"></path>
          </svg>
        </div>
        <div>
          <div class="kpi-value"><%= totalUnits %> <span style="font-size:1rem; font-weight:500; color:var(--slate-500);">Units</span></div>
          <div class="kpi-label">Total Stock Available</div>
        </div>
      </div>

      <!-- Pending Requests -->
      <div class="kpi-card">
        <div class="kpi-icon-wrap kpi-icon-amber">
          <svg width="24" height="24" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
            <circle cx="12" cy="12" r="10"></circle>
            <polyline points="12 6 12 12 16 14"></polyline>
          </svg>
        </div>
        <div>
          <div class="kpi-value"><%= pendingRequests %></div>
          <div class="kpi-label">Pending Blood Requests</div>
        </div>
      </div>

      <!-- Fulfilled Requests -->
      <div class="kpi-card">
        <div class="kpi-icon-wrap kpi-icon-green">
          <svg width="24" height="24" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
            <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path>
            <polyline points="22 4 12 14.01 9 11.01"></polyline>
          </svg>
        </div>
        <div>
          <div class="kpi-value"><%= completedRequests %></div>
          <div class="kpi-label">Completed Dispatches</div>
        </div>
      </div>
    </div>

    <!-- Blood Stock Breakdown Grid -->
    <div class="card" style="margin-bottom: 32px;">
      <div class="card-header">
        <div>
          <h3 class="card-title">
            <svg width="20" height="20" fill="none" stroke="#dc2626" stroke-width="2" viewBox="0 0 24 24"><path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"></path></svg>
            Live Blood Group Stock Inventory
          </h3>
          <p class="card-subtitle">Real-time units stored by ABO and Rh phenotype</p>
        </div>
        <a href="manageStock.jsp" class="btn btn-outline btn-sm">Update Stock Inventory &rarr;</a>
      </div>

      <div class="stock-grid">
        <%
        for (String bg : groups) {
            int units = stockMap.containsKey(bg) ? stockMap.get(bg) : 0;
            String statusClass = units >= 50 ? "" : (units >= 15 ? "low" : "critical");
            String statusText = units >= 50 ? "Adequate" : (units >= 15 ? "Low" : "Critical");
            int percent = Math.min(100, Math.max(8, units));
        %>
          <div class="blood-card">
            <div class="blood-type"><%= bg %></div>
            <div class="blood-units"><%= units %></div>
            <div class="blood-label"><%= statusText %></div>
            <div class="stock-meter">
              <div class="stock-bar <%= statusClass %>" style="width: <%= percent %>%;"></div>
            </div>
          </div>
        <% } %>
      </div>
    </div>

    <!-- Recent Pending Requests Preview -->
    <div class="card">
      <div class="card-header">
        <div>
          <h3 class="card-title">
            <svg width="20" height="20" fill="none" stroke="#f59e0b" stroke-width="2" viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
            Recent Pending Requests
          </h3>
          <p class="card-subtitle">Requests awaiting admin review and fulfillment</p>
        </div>
        <a href="requestForBlood.jsp" class="btn btn-secondary btn-sm">View All Pending &rarr;</a>
      </div>

      <div class="table-responsive">
        <table class="modern-table">
          <thead>
            <tr>
              <th>Recipient Name</th>
              <th>Contact Phone</th>
              <th>Email</th>
              <th>Required Group</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>
            <%
            boolean hasPending = false;
            try {
                Connection con = ConnectionProvider.getCon();
                if (con != null) {
                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM bloodrequest WHERE status='pending' LIMIT 5");
                    while (rs.next()) {
                        hasPending = true;
            %>
              <tr>
                <td style="font-weight:600;"><%= escapeHtml(rs.getString("name")) %></td>
                <td><%= escapeHtml(rs.getString("mobilenumber")) %></td>
                <td><%= escapeHtml(rs.getString("email")) %></td>
                <td>
                  <span class="badge badge-blood"><%= escapeHtml(rs.getString("bloodgroup")) %></span>
                </td>
                <td>
                  <div class="table-actions">
                    <form action="requestForBloodDone.jsp" method="post" style="display:inline;">
                      <input type="hidden" name="email" value="<%= escapeHtml(rs.getString("email")) %>">
                      <input type="hidden" name="csrfToken" value="<%= session.getAttribute("csrfToken") %>">
                      <button type="submit" class="btn btn-success btn-sm">Fulfill</button>
                    </form>
                    <form action="requestForBloodDelete.jsp" method="post" onsubmit="return confirm('Delete this request?');" style="display:inline;">
                      <input type="hidden" name="email" value="<%= escapeHtml(rs.getString("email")) %>">
                      <input type="hidden" name="csrfToken" value="<%= session.getAttribute("csrfToken") %>">
                      <button type="submit" class="btn btn-danger btn-sm">Dismiss</button>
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
            if (!hasPending) {
            %>
              <tr>
                <td colspan="5">
                  <div class="empty-state">
                    <svg class="empty-state-icon" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
                    <h3>No pending requests</h3>
                    <p>All blood requests have been fulfilled or dismissed.</p>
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
  <div class="footer-inner">
    <div class="footer-brand">
      <svg width="24" height="24" viewBox="0 0 40 40" fill="none"><path d="M20 4 C20 4 6 20 6 28 C6 35.7 12.3 40 20 40 C27.7 40 34 35.7 34 28 C34 20 20 4 20 4 Z" fill="#ef4444"/></svg>
      <div class="footer-brand-text">Life<span>Flow</span> Blood Bank</div>
    </div>
    <ul class="footer-links">
      <li><a href="home.jsp">Dashboard</a></li>
      <li><a href="addNewDonor.jsp">Add Donor</a></li>
      <li><a href="viewDonors.jsp">Directory</a></li>
      <li><a href="manageStock.jsp">Stock</a></li>
      <li><a href="requestForBlood.jsp">Requests</a></li>
    </ul>
  </div>
  <div class="footer-bottom">
    &copy; 2026 LifeFlow Blood Bank System. All rights reserved.
  </div>
</footer>

</body>
</html>
