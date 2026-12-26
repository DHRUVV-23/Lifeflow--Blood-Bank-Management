<%@page import="Project.ConnectionProvider"%>
<%@page import="java.sql.*"%>
<%@include file="html.jspf"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>LifeFlow - Blood Bank & Donation Portal</title>
  <link rel="stylesheet" href="style.css" type="text/css">
</head>
<body>

<!-- Public Top Navigation Bar -->
<header class="site-navbar">
  <div class="nav-container">
    <a href="index.jsp" class="brand-link">
      <svg width="36" height="36" viewBox="0 0 40 40" fill="none" xmlns="http://www.w3.org/2000/svg">
        <path d="M20 4 C20 4 6 20 6 28 C6 35.7 12.3 40 20 40 C27.7 40 34 35.7 34 28 C34 20 20 4 20 4 Z" fill="#ef4444"/>
        <rect x="18" y="21" width="4" height="14" rx="1.5" fill="#ffffff"/>
        <rect x="13" y="26" width="14" height="4" rx="1.5" fill="#ffffff"/>
      </svg>
      <div class="brand-text">
        Life<span>Flow</span>
      </div>
    </a>

    <button class="mobile-toggle" id="pubMenuToggle" aria-label="Toggle navigation">
      <svg width="24" height="24" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
        <line x1="3" y1="12" x2="21" y2="12"></line>
        <line x1="3" y1="6" x2="21" y2="6"></line>
        <line x1="3" y1="18" x2="21" y2="18"></line>
      </svg>
    </button>

    <ul class="nav-menu" id="pubNavMenu">
      <li><a href="#home" class="active">Home</a></li>
      <li><a href="#request-blood">Request Blood</a></li>
      <li><a href="#why-donate">Why Donate</a></li>
      <li><a href="#compatibility">Blood Types</a></li>
      <li>
        <a href="adminLogin.jsp" class="nav-cta">
          <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
            <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
            <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
          </svg>
          Admin Portal
        </a>
      </li>
    </ul>
  </div>
</header>

<main class="main-wrapper" id="home">

  <!-- Hero Section -->
  <section class="portal-hero">
    <div class="hero-inner">
      <div>
        <div class="hero-badge">
          <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
            <path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"></path>
          </svg>
          Emergency Blood Network &bull; 24/7 Availability
        </div>
        <h1 class="hero-title">
          Every Blood Donor Is A <span>Lifesaver</span>.
        </h1>
        <p class="hero-desc">
          Blood cannot be manufactured &mdash; it only comes from generous donors like you. Request urgent blood supplies or join our verified donor network to save lives today.
        </p>
        <div class="hero-actions">
          <a href="#request-blood" class="btn btn-primary btn-lg">
            <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M12 5v14m-7-7h14"></path></svg>
            Request Blood Supply
          </a>
          <a href="adminLogin.jsp" class="btn btn-secondary btn-lg" style="background:rgba(255,255,255,0.12); color:#fff; border-color:rgba(255,255,255,0.25);">
            Admin Login &rarr;
          </a>
        </div>

        <div class="hero-stats">
          <div class="stat-item">
            <h3>8 Types</h3>
            <p>Complete ABO &amp; Rh Stock</p>
          </div>
          <div class="stat-item">
            <h3>&lt; 24 Hours</h3>
            <p>Fast Emergency Response</p>
          </div>
          <div class="stat-item">
            <h3>100% Free</h3>
            <p>Non-Profit Health Service</p>
          </div>
        </div>
      </div>

      <!-- Quick Blood Availability Glance Card -->
      <div style="background:rgba(255,255,255,0.06); backdrop-filter:blur(16px); -webkit-backdrop-filter:blur(16px); border:1px solid rgba(255,255,255,0.15); border-radius:var(--radius-xl); padding:32px; box-shadow:var(--shadow-float);">
        <div style="display:flex; align-items:center; gap:12px; margin-bottom:20px;">
          <div style="background:#ef4444; width:44px; height:44px; border-radius:var(--radius-md); display:flex; align-items:center; justify-content:center;">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2"><path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"/></svg>
          </div>
          <div>
            <h3 style="color:#ffffff; margin:0; font-size:1.25rem;">Live Stock Status</h3>
            <p style="color:#94a3b8; margin:0; font-size:0.85rem;">Active reserves in the central bank</p>
          </div>
        </div>

        <div style="display:grid; grid-template-columns:repeat(4, 1fr); gap:10px; margin-bottom:24px;">
          <%
          String[] heroGroups = {"A+", "A-", "B+", "B-", "O+", "O-", "AB+", "AB-"};
          java.util.Map<String, Integer> heroStock = new java.util.HashMap<String, Integer>();
          try {
              Connection c = ConnectionProvider.getCon();
              if (c != null) {
                  Statement st = c.createStatement();
                  ResultSet rs = st.executeQuery("SELECT bloodgroup, units FROM stock");
                  while(rs.next()) {
                      heroStock.put(rs.getString("bloodgroup"), rs.getInt("units"));
                  }
              }
          } catch(Exception ignored){}

          for(String bg : heroGroups) {
              int units = heroStock.containsKey(bg) ? heroStock.get(bg) : 0;
              String pillColor = units >= 50 ? "#10b981" : (units >= 15 ? "#f59e0b" : "#ef4444");
          %>
            <div style="background:rgba(255,255,255,0.08); border-radius:var(--radius-md); padding:12px 6px; text-align:center; border:1px solid rgba(255,255,255,0.08);">
              <div style="color:#ffffff; font-weight:800; font-size:1.15rem;"><%= bg %></div>
              <div style="color:<%= pillColor %>; font-size:0.8rem; font-weight:700; margin-top:2px;">
                <%= units %> u
              </div>
            </div>
          <% } %>
        </div>

        <div style="background:rgba(239,68,68,0.15); border:1px solid rgba(239,68,68,0.3); border-radius:var(--radius-md); padding:14px; display:flex; gap:12px; align-items:center;">
          <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#f87171" stroke-width="2"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
          <div style="color:#fecaca; font-size:0.85rem; line-height:1.4;">
            Immediate emergency request? Fill out the form below or contact our hotline directly.
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- Request Blood Form Section -->
  <section id="request-blood" style="padding: 64px 20px 48px;">
    <div class="container container-narrow">
      
      <%
      String msg = request.getParameter("msg");
      if ("valid".equals(msg)) {
      %>
        <div class="alert alert-success">
          <svg class="alert-icon" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
          <div>
            <strong>Request Submitted Successfully!</strong> Our blood bank dispatch team has received your request and will contact you within 24 hours.
          </div>
        </div>
      <% } else if ("invalid".equals(msg)) { %>
        <div class="alert alert-danger">
          <svg class="alert-icon" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
          <div>
            <strong>Submission Failed:</strong> Please ensure all fields are filled accurately and try again.
          </div>
        </div>
      <% } %>

      <div class="form-card" style="margin: 0 auto; box-shadow: var(--shadow-xl);">
        <div style="text-align:center; margin-bottom: 28px;">
          <div style="display:inline-flex; align-items:center; justify-content:center; width:52px; height:52px; border-radius:var(--radius-full); background:var(--primary-light); color:var(--primary); margin-bottom:12px;">
            <svg width="28" height="28" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"></path></svg>
          </div>
          <h2 style="font-size:1.85rem; margin-bottom:6px;">Blood Request Form</h2>
          <p style="color:var(--slate-500); margin:0; font-size:0.95rem;">Submit your details to request blood for a patient or hospital</p>
        </div>

        <form action="indexFormAction.jsp" method="post" id="bloodRequestForm">
          <div class="form-grid">
            <div class="form-group">
              <label for="reqName">Recipient / Patient Name <span class="required">*</span></label>
              <input type="text" id="reqName" name="name" placeholder="Full Name" required autocomplete="name">
            </div>

            <div class="form-group">
              <label for="reqMobile">Mobile Number <span class="required">*</span></label>
              <input type="tel" id="reqMobile" name="mobilenumber" placeholder="10-digit Mobile Number" pattern="[0-9]{10}" title="Please enter a valid 10-digit mobile number" required autocomplete="tel">
              <div class="input-hint">Example: 9876543210</div>
            </div>

            <div class="form-group">
              <label for="reqEmail">Email Address <span class="required">*</span></label>
              <input type="email" id="reqEmail" name="email" placeholder="email@example.com" required autocomplete="email">
            </div>

            <div class="form-group">
              <label for="reqBloodGroup">Required Blood Group <span class="required">*</span></label>
              <select id="reqBloodGroup" name="bloodgroup" required>
                <option value="" disabled selected>Select Blood Group</option>
                <option value="A+">A+ (A Positive)</option>
                <option value="A-">A- (A Negative)</option>
                <option value="B+">B+ (B Positive)</option>
                <option value="B-">B- (B Negative)</option>
                <option value="O+">O+ (O Positive)</option>
                <option value="O-">O- (O Negative)</option>
                <option value="AB+">AB+ (AB Positive)</option>
                <option value="AB-">AB- (AB Negative)</option>
              </select>
            </div>
          </div>

          <div style="margin-top: 24px;">
            <button type="submit" class="btn btn-primary btn-block btn-lg">
              <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M22 2L11 13M22 2l-7 20-4-9-9-4 20-7z"></path></svg>
              Submit Blood Request
            </button>
          </div>
        </form>
      </div>

    </div>
  </section>

  <!-- Why Donate Blood Section -->
  <section id="why-donate" class="features-section">
    <div class="section-head">
      <div class="hero-badge" style="background:var(--primary-light); color:var(--primary-dark); border-color:#fca5a5;">
        Giving is Living
      </div>
      <h2>Why Blood Donation Matters</h2>
      <p>A single act of kindness can make a profound difference. Learn why blood donation is critical for community health.</p>
    </div>

    <div class="features-grid">
      <div class="feature-card">
        <div class="feature-icon-wrap">
          <svg width="28" height="28" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path></svg>
        </div>
        <h3>Save Up to 3 Lives</h3>
        <p>Each pint of whole blood can be processed into red blood cells, plasma, and platelets, supporting multiple patients undergoing major surgery or trauma care.</p>
      </div>

      <div class="feature-card">
        <div class="feature-icon-wrap" style="background:var(--info-bg); color:var(--info);">
          <svg width="28" height="28" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M22 12h-4l-3 9L9 3l-3 9H2"></path></svg>
        </div>
        <h3>Free Health Checkup</h3>
        <p>Prior to every donation, donors receive a mini-physical checking pulse, blood pressure, body temperature, and hemoglobin count.</p>
      </div>

      <div class="feature-card">
        <div class="feature-icon-wrap" style="background:var(--success-bg); color:var(--success);">
          <svg width="28" height="28" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path></svg>
        </div>
        <h3>Safe &amp; Sterile</h3>
        <p>Every donation uses brand new, sterile disposable equipment. The human body naturally replenishes the lost fluid within 24 to 48 hours.</p>
      </div>
    </div>
  </section>

  <!-- Blood Compatibility Matrix Section -->
  <section id="compatibility" style="padding: 48px 20px 80px; background:#ffffff;">
    <div class="container">
      <div class="section-head" style="margin-bottom: 32px;">
        <h2>Blood Type Compatibility Guide</h2>
        <p>Understanding which blood groups can donate to and receive from each other is essential in emergency blood transfusions.</p>
      </div>

      <div class="table-card" style="box-shadow:var(--shadow-md); margin-bottom:0;">
        <div class="table-responsive">
          <table class="modern-table">
            <thead>
              <tr>
                <th>Blood Type</th>
                <th>Can Donate Blood To</th>
                <th>Can Receive Blood From</th>
                <th>Special Designation</th>
              </tr>
            </thead>
            <tbody>
              <tr>
                <td><span class="badge badge-blood">O-</span></td>
                <td><strong>Everyone (Universal Red Cell Donor)</strong></td>
                <td>O- only</td>
                <td><span class="badge badge-danger">Universal Donor</span></td>
              </tr>
              <tr>
                <td><span class="badge badge-blood">O+</span></td>
                <td>O+, A+, B+, AB+</td>
                <td>O+, O-</td>
                <td>Most Common Blood Group</td>
              </tr>
              <tr>
                <td><span class="badge badge-blood">A-</span></td>
                <td>A-, A+, AB-, AB+</td>
                <td>A-, O-</td>
                <td>Rare &amp; High Demand</td>
              </tr>
              <tr>
                <td><span class="badge badge-blood">A+</span></td>
                <td>A+, AB+</td>
                <td>A+, A-, O+, O-</td>
                <td>High Frequency</td>
              </tr>
              <tr>
                <td><span class="badge badge-blood">B-</span></td>
                <td>B-, B+, AB-, AB+</td>
                <td>B-, O-</td>
                <td>Rare &amp; High Demand</td>
              </tr>
              <tr>
                <td><span class="badge badge-blood">B+</span></td>
                <td>B+, AB+</td>
                <td>B+, B-, O+, O-</td>
                <td>Standard Reserve</td>
              </tr>
              <tr>
                <td><span class="badge badge-blood">AB-</span></td>
                <td>AB-, AB+</td>
                <td>AB-, A-, B-, O-</td>
                <td>Universal Plasma Donor</td>
              </tr>
              <tr>
                <td><span class="badge badge-blood">AB+</span></td>
                <td>AB+ only</td>
                <td><strong>Everyone (Universal Recipient)</strong></td>
                <td><span class="badge badge-success">Universal Recipient</span></td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  </section>

</main>

<footer class="site-footer">
  <div class="footer-inner">
    <div class="footer-brand">
      <svg width="28" height="28" viewBox="0 0 40 40" fill="none"><path d="M20 4 C20 4 6 20 6 28 C6 35.7 12.3 40 20 40 C27.7 40 34 35.7 34 28 C34 20 20 4 20 4 Z" fill="#ef4444"/></svg>
      <div class="footer-brand-text">Life<span>Flow</span> Blood Bank</div>
    </div>
    <ul class="footer-links">
      <li><a href="#home">Home</a></li>
      <li><a href="#request-blood">Request Blood</a></li>
      <li><a href="#why-donate">Why Donate</a></li>
      <li><a href="#compatibility">Blood Compatibility</a></li>
      <li><a href="adminLogin.jsp">Admin Login</a></li>
    </ul>
  </div>
  <div class="footer-bottom">
    &copy; 2026 LifeFlow Blood Bank Management System. Dedicated to saving lives.
  </div>
</footer>

<script>
  // Mobile menu toggle
  var pToggle = document.getElementById('pubMenuToggle');
  var pMenu = document.getElementById('pubNavMenu');
  if (pToggle && pMenu) {
    pToggle.addEventListener('click', function() {
      pMenu.classList.toggle('is-open');
    });
  }
</script>

</body>
</html>
