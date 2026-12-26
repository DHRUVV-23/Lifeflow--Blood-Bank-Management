<%@page import="Project.ConnectionProvider"%>
<%@page import="java.sql.*"%>
<%@include file="adminAuth.jspf"%>
<%@include file="html.jspf"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Manage Blood Stock - LifeFlow Blood Bank</title>
  <link rel="stylesheet" href="style.css" type="text/css">
</head>
<body>

<%@include file="header.html"%>

<%
java.util.Map<String, Integer> stockData = new java.util.LinkedHashMap<String, Integer>();
String[] groups = {"A+", "A-", "B+", "B-", "O+", "O-", "AB+", "AB-"};
for(String g : groups) stockData.put(g, 0);

int totalUnits = 0;
boolean dbOk = true;
try {
    Connection con = ConnectionProvider.getCon();
    if (con != null) {
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT bloodgroup, units FROM stock");
        while(rs.next()) {
            String bg = rs.getString("bloodgroup");
            int u = rs.getInt("units");
            stockData.put(bg, u);
            totalUnits += u;
        }
    } else {
        dbOk = false;
    }
} catch (Exception e) {
    dbOk = false;
    e.printStackTrace();
}
%>

<main class="main-wrapper">
  <div class="container" style="padding-top: 32px; padding-bottom: 48px;">

    <div class="page-header" style="text-align:left; padding-top:0;">
      <div style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:16px;">
        <div>
          <h1 style="font-size:2rem; margin-bottom:4px;">Manage Blood Inventory</h1>
          <p style="color:var(--slate-500); margin:0;">Monitor live blood supplies, replenish units from donor drives, or deduct dispatched bags.</p>
        </div>
        <div style="background:#ffffff; border:1px solid var(--border-color); padding:10px 20px; border-radius:var(--radius-lg); box-shadow:var(--shadow-xs);">
          <div style="font-size:0.8rem; color:var(--slate-500); font-weight:600; text-transform:uppercase;">Total Reserve</div>
          <div style="font-size:1.6rem; font-weight:800; color:var(--slate-900);"><%= totalUnits %> <span style="font-size:0.9rem; font-weight:500;">Units</span></div>
        </div>
      </div>
    </div>

    <%
    String msg = request.getParameter("msg");
    if ("valid".equals(msg)) {
    %>
      <div class="alert alert-success">
        <svg class="alert-icon" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
        <div>
          <strong>Stock Updated Successfully!</strong> The inventory records have been refreshed.
        </div>
      </div>
    <% } else if ("insufficient".equals(msg)) { %>
      <div class="alert alert-danger">
        <svg class="alert-icon" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
        <div>
          <strong>Insufficient Units:</strong> Cannot decrease stock below 0 available units.
        </div>
      </div>
    <% } else if ("invalid".equals(msg)) { %>
      <div class="alert alert-danger">
        <svg class="alert-icon" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
        <div>
          <strong>Update Failed:</strong> Please enter a positive integer for units and try again.
        </div>
      </div>
    <% } %>

    <!-- 8 Blood Group Cards Overview -->
    <div class="stock-grid" style="margin-bottom: 32px;">
      <%
      for (String bg : groups) {
          int units = stockData.containsKey(bg) ? stockData.get(bg) : 0;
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

    <!-- Stock Adjustment Card & Inventory Table Side by Side -->
    <div style="display:grid; grid-template-columns: 1fr 1.4fr; gap:28px; align-items:start;">
      
      <!-- Adjustment Form -->
      <div class="card" style="box-shadow:var(--shadow-md);">
        <div class="card-header">
          <div>
            <h3 class="card-title">
              <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M12 5v14m-7-7h14"></path></svg>
              Adjust Inventory Stock
            </h3>
            <p class="card-subtitle">Add units from donation drives or deduct dispatches</p>
          </div>
        </div>

        <form action="manageStockAction.jsp" method="post" id="stockActionForm">
          <input type="hidden" name="csrfToken" value="<%= session.getAttribute("csrfToken") %>">

          <div class="form-group">
            <label for="stockBloodGroup">Blood Group <span class="required">*</span></label>
            <select id="stockBloodGroup" name="bloodgroup" required>
              <option value="" disabled selected>Choose Blood Group</option>
              <option value="A+">A+</option>
              <option value="A-">A-</option>
              <option value="B+">B+</option>
              <option value="B-">B-</option>
              <option value="O+">O+</option>
              <option value="O-">O-</option>
              <option value="AB+">AB+</option>
              <option value="AB-">AB-</option>
            </select>
          </div>

          <div class="form-group">
            <label>Adjustment Operation <span class="required">*</span></label>
            <div style="display:grid; grid-template-columns:1fr 1fr; gap:12px;">
              <label style="border:1.5px solid var(--slate-200); border-radius:var(--radius-md); padding:12px; display:flex; align-items:center; gap:8px; cursor:pointer; font-weight:600; background:var(--slate-50);">
                <input type="radio" name="incdec" value="inc" checked style="accent-color:var(--primary); width:auto; height:auto;">
                <span>+ Increase (Add)</span>
              </label>
              <label style="border:1.5px solid var(--slate-200); border-radius:var(--radius-md); padding:12px; display:flex; align-items:center; gap:8px; cursor:pointer; font-weight:600; background:var(--slate-50);">
                <input type="radio" name="incdec" value="dec" style="accent-color:var(--primary); width:auto; height:auto;">
                <span>- Decrease (Deduct)</span>
              </label>
            </div>
          </div>

          <div class="form-group">
            <label for="stockUnits">Number of Units (Bags) <span class="required">*</span></label>
            <input type="number" id="stockUnits" name="units" min="1" step="1" placeholder="e.g. 10" required>
            <div class="input-hint">Must be at least 1 unit</div>
          </div>

          <button type="submit" class="btn btn-primary btn-block btn-lg" style="margin-top:24px;">
            <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"></path><polyline points="17 21 17 13 7 13 7 21"></polyline></svg>
            Apply Stock Adjustment
          </button>
        </form>
      </div>

      <!-- Inventory Table -->
      <div class="table-card" style="margin-bottom:0;">
        <div class="table-toolbar" style="background:#ffffff;">
          <h3 style="font-size:1.15rem; margin:0;">Central Blood Bank Stock Ledger</h3>
          <span class="badge badge-slate"><%= groups.length %> Groups</span>
        </div>

        <div class="table-responsive">
          <table class="modern-table">
            <thead>
              <tr>
                <th>Blood Type</th>
                <th>Available Units</th>
                <th>Status</th>
                <th>Supply Health</th>
              </tr>
            </thead>
            <tbody>
              <%
              for (String bg : groups) {
                  int u = stockData.containsKey(bg) ? stockData.get(bg) : 0;
                  String bClass = u >= 50 ? "badge-success" : (u >= 15 ? "badge-warning" : "badge-danger");
                  String bText = u >= 50 ? "Adequate" : (u >= 15 ? "Low Stock" : "Critical");
                  int pct = Math.min(100, Math.max(5, u));
              %>
                <tr>
                  <td><span class="badge badge-blood"><%= bg %></span></td>
                  <td><strong><%= u %></strong> Units</td>
                  <td><span class="badge <%= bClass %>"><%= bText %></span></td>
                  <td style="min-width:130px;">
                    <div class="stock-meter" style="margin:0;">
                      <div class="stock-bar <%= u >= 50 ? "" : (u >= 15 ? "low" : "critical") %>" style="width: <%= pct %>%;"></div>
                    </div>
                  </td>
                </tr>
              <% } %>
            </tbody>
          </table>
        </div>
      </div>

    </div>

  </div>
</main>

<footer class="site-footer">
  <div class="footer-bottom" style="margin: 0;">
    &copy; 2026 LifeFlow Blood Bank System. All rights reserved.
  </div>
</footer>

<style>
  @media (max-width: 900px) {
    main .container > div:last-child {
      grid-template-columns: 1fr !important;
    }
  }
</style>

</body>
</html>
