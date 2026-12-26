<%@page import="Project.ConnectionProvider"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin Portal Login - LifeFlow Blood Bank</title>
  <link rel="stylesheet" href="style.css" type="text/css">
</head>
<body style="background: linear-gradient(135deg, #0f172a 0%, #1e293b 60%, #450a0a 100%); min-height: 100vh; display: flex; flex-direction: column;">

<!-- Top Header Navigation -->
<header class="site-navbar" style="background: rgba(15, 23, 42, 0.9); border-bottom: 1px solid rgba(255, 255, 255, 0.08);">
  <div class="nav-container">
    <a href="index.jsp" class="brand-link">
      <svg width="34" height="34" viewBox="0 0 40 40" fill="none" xmlns="http://www.w3.org/2000/svg">
        <path d="M20 4 C20 4 6 20 6 28 C6 35.7 12.3 40 20 40 C27.7 40 34 35.7 34 28 C34 20 20 4 20 4 Z" fill="#ef4444"/>
        <rect x="18" y="21" width="4" height="14" rx="1.5" fill="#ffffff"/>
        <rect x="13" y="26" width="14" height="4" rx="1.5" fill="#ffffff"/>
      </svg>
      <div class="brand-text" style="color:#ffffff;">
        Life<span>Flow</span>
      </div>
    </a>

    <div style="display:flex; align-items:center; gap:12px;">
      <a href="index.jsp" class="btn btn-secondary btn-sm" style="background:rgba(255,255,255,0.08); color:#ffffff; border-color:rgba(255,255,255,0.2);">
        &larr; Back to Public Portal
      </a>
    </div>
  </div>
</header>

<main class="login-page-wrapper" style="background: transparent; flex: 1; display:flex; align-items:center; justify-content:center; padding: 48px 20px;">
  <div class="login-card" style="box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5); border: 1px solid rgba(255, 255, 255, 0.1); background: #ffffff;">
    
    <div class="login-header">
      <div class="login-icon">
        <svg width="32" height="32" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
          <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
          <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
        </svg>
      </div>
      <h2 style="font-size: 1.65rem; color: var(--slate-900); margin-bottom: 6px;">Staff &amp; Admin Login</h2>
      <p style="color: var(--slate-500); font-size: 0.9rem; margin: 0;">Sign in to manage donors, inventory, and requests</p>
    </div>

    <%
    String msg = request.getParameter("msg");
    if ("invalid".equals(msg)) {
    %>
      <div class="alert alert-danger" style="text-align: left; padding: 12px 16px; margin-bottom: 20px;">
        <svg class="alert-icon" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
          <circle cx="12" cy="12" r="10"></circle>
          <line x1="12" y1="8" x2="12" y2="12"></line>
          <line x1="12" y1="16" x2="12.01" y2="16"></line>
        </svg>
        <div style="font-size: 0.9rem;">
          <strong>Access Denied:</strong> Invalid username or password.
        </div>
      </div>
    <% } %>

    <form action="adminLoginAction.jsp" method="post" style="text-align: left;">
      <div class="form-group">
        <label for="adminUsername">Administrator Username</label>
        <input type="text" id="adminUsername" name="username" placeholder="e.g. admin" required autocomplete="username">
      </div>

      <div class="form-group">
        <label for="adminPassword">Security Password</label>
        <input type="password" id="adminPassword" name="password" placeholder="Enter password" required autocomplete="current-password">
      </div>

      <button type="submit" class="btn btn-primary btn-block btn-lg" style="margin-top: 10px;">
        <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
          <path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4M10 17l5-5-5-5M15 12H3"/>
        </svg>
        Sign In to Dashboard
      </button>
    </form>

    <div class="login-demo-helper">
      <div style="display:flex; align-items:center; gap:6px; margin-bottom:4px; font-weight:700; color:var(--slate-800);">
        <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="16" x2="12" y2="12"></line><line x1="12" y1="8" x2="12.01" y2="8"></line></svg>
        Default Credentials
      </div>
      <div>Username: <code>admin</code> &bull; Password: <code>admin</code></div>
      <div style="font-size:0.75rem; color:var(--slate-500); margin-top:2px;">
        (Also supports <code>pratik@company.com</code> or custom env variables)
      </div>
    </div>

  </div>
</main>

<footer class="site-footer" style="background: rgba(2, 6, 23, 0.85); padding: 24px 20px;">
  <div class="footer-bottom" style="margin: 0; color: var(--slate-500);">
    &copy; 2026 LifeFlow Blood Bank System &bull; Secured Administrative Access
  </div>
</footer>

</body>
</html>
