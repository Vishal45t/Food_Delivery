<%@ page import="java.util.List" %>
<%@ page import="com.tap.Model.Restaurant" %>

<%
List<Restaurant> restaurants = (List<Restaurant>) request.getAttribute("restaurants");

String username = (String) session.getAttribute("loggedInUser");
String role     = (String) session.getAttribute("role");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FoodNest — Fresh Flavors, Fast Delivery</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>
/* ─── Reset & Tokens ──────────────────────────────── */
*, *::before, *::after {
  margin: 0; padding: 0; box-sizing: border-box;
}

:root {
  --flame:   #FF4C2B;
  --ember:   #E8290D;
  --gold:    #FFAA3C;
  --dark:    #0D0D0D;
  --deep:    #151515;
  --panel:   #1C1C1C;
  --card:    #222222;
  --border:  rgba(255,255,255,0.07);
  --text:    #F0EDE8;
  --muted:   #888580;
  --radius:  16px;
  --nav-h:   72px;
  --ease:    cubic-bezier(0.4, 0, 0.2, 1);
}

body {
  background: var(--dark);
  color: var(--text);
  font-family: 'Inter', sans-serif;
  font-size: 16px;
  line-height: 1.6;
  overflow-x: hidden;
  -webkit-font-smoothing: antialiased;
}

/* ─── Scrollbar ────────────────────────────────────── */
::-webkit-scrollbar { width: 6px; }
::-webkit-scrollbar-track { background: var(--dark); }
::-webkit-scrollbar-thumb { background: var(--panel); border-radius: 3px; }

/* ─── Nav ──────────────────────────────────────────── */
nav {
  position: fixed;
  top: 0; left: 0; right: 0;
  height: var(--nav-h);
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 6%;
  background: rgba(13,13,13,0.75);
  backdrop-filter: blur(20px) saturate(1.4);
  -webkit-backdrop-filter: blur(20px) saturate(1.4);
  border-bottom: 1px solid var(--border);
  z-index: 100;
  transition: background 0.3s var(--ease);
}

nav.scrolled {
  background: rgba(13,13,13,0.97);
}

.logo {
  font-family: 'Syne', sans-serif;
  font-weight: 800;
  font-size: 1.6rem;
  letter-spacing: -0.03em;
  background: linear-gradient(120deg, var(--flame), var(--gold));
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  text-decoration: none;
  flex-shrink: 0;
}

.nav-center {
  flex: 1;
  display: flex;
  justify-content: center;
  padding: 0 32px;
}

.search-wrap {
  display: flex;
  align-items: center;
  gap: 10px;
  background: var(--panel);
  border: 1px solid var(--border);
  border-radius: 40px;
  padding: 8px 8px 8px 18px;
  transition: border-color 0.2s;
  width: min(400px, 100%);
}

.search-wrap:focus-within {
  border-color: var(--flame);
}

.search-wrap input {
  flex: 1;
  background: transparent;
  border: none;
  outline: none;
  color: var(--text);
  font-family: 'Inter', sans-serif;
  font-size: 0.9rem;
}

.search-wrap input::placeholder {
  color: var(--muted);
}

.search-wrap button {
  background: linear-gradient(135deg, var(--flame), var(--ember));
  border: none;
  border-radius: 30px;
  color: #fff;
  font-family: 'Inter', sans-serif;
  font-size: 0.82rem;
  font-weight: 600;
  padding: 8px 18px;
  cursor: pointer;
  transition: opacity 0.2s, transform 0.15s;
}

.search-wrap button:hover {
  opacity: 0.88;
  transform: scale(1.03);
}

.nav-right {
  display: flex;
  align-items: center;
  gap: 12px;
  flex-shrink: 0;
}

.nav-link {
  text-decoration: none;
  color: var(--muted);
  font-size: 0.88rem;
  font-weight: 500;
  transition: color 0.2s;
}

.nav-link:hover { color: var(--text); }

.nav-btn {
  text-decoration: none;
  font-size: 0.84rem;
  font-weight: 600;
  padding: 8px 18px;
  border-radius: 30px;
  transition: opacity 0.2s, transform 0.15s;
}

.nav-btn.outline {
  border: 1px solid var(--border);
  color: var(--text);
  background: transparent;
}

.nav-btn.outline:hover {
  border-color: rgba(255,255,255,0.2);
  transform: scale(1.03);
}

.nav-btn.solid {
  background: linear-gradient(135deg, var(--flame), var(--ember));
  color: #fff;
}

.nav-btn.solid:hover {
  opacity: 0.88;
  transform: scale(1.03);
}

/* ─── Hero ─────────────────────────────────────────── */
.hero {
  position: relative;
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
  padding-top: var(--nav-h);
}

.hero-video {
  position: absolute;
  inset: 0;
  width: 100%;
  height: 100%;
  object-fit: cover;
  z-index: 0;
  transform: scale(1.05);
  animation: slowZoom 20s ease-in-out infinite alternate;
}

@keyframes slowZoom {
  from { transform: scale(1.05); }
  to   { transform: scale(1.12); }
}

.hero-overlay {
  position: absolute;
  inset: 0;
  background: linear-gradient(
    160deg,
    rgba(13,13,13,0.82) 0%,
    rgba(13,13,13,0.6) 50%,
    rgba(13,13,13,0.9) 100%
  );
  z-index: 1;
}

.hero-glow {
  position: absolute;
  bottom: -100px;
  left: 50%;
  transform: translateX(-50%);
  width: 800px;
  height: 400px;
  background: radial-gradient(ellipse, rgba(255,76,43,0.18), transparent 70%);
  z-index: 2;
  filter: blur(40px);
  animation: glowPulse 4s ease-in-out infinite alternate;
}

@keyframes glowPulse {
  from { opacity: 0.5; transform: translateX(-50%) scale(1); }
  to   { opacity: 1;   transform: translateX(-50%) scale(1.1); }
}

.hero-content {
  position: relative;
  z-index: 3;
  text-align: center;
  max-width: 740px;
  padding: 0 24px;
  animation: heroIn 0.9s var(--ease) both;
}

@keyframes heroIn {
  from { opacity: 0; transform: translateY(32px); }
  to   { opacity: 1; transform: translateY(0); }
}

.hero-eyebrow {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  background: rgba(255,76,43,0.12);
  border: 1px solid rgba(255,76,43,0.3);
  border-radius: 30px;
  padding: 6px 16px;
  font-size: 0.8rem;
  font-weight: 600;
  color: var(--flame);
  letter-spacing: 0.06em;
  text-transform: uppercase;
  margin-bottom: 28px;
  animation: heroIn 0.9s 0.15s var(--ease) both;
}

.hero-eyebrow .dot {
  width: 7px; height: 7px;
  background: var(--flame);
  border-radius: 50%;
  animation: blink 1.6s ease-in-out infinite;
}

@keyframes blink {
  0%, 100% { opacity: 1; }
  50%       { opacity: 0.2; }
}

.hero-title {
  font-family: 'Syne', sans-serif;
  font-weight: 800;
  font-size: clamp(2.6rem, 6vw, 4.4rem);
  line-height: 1.08;
  letter-spacing: -0.03em;
  margin-bottom: 22px;
  animation: heroIn 0.9s 0.25s var(--ease) both;
}

.hero-title span {
  background: linear-gradient(120deg, var(--flame) 10%, var(--gold) 90%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.hero-sub {
  font-size: 1.1rem;
  color: var(--muted);
  line-height: 1.7;
  margin-bottom: 40px;
  animation: heroIn 0.9s 0.35s var(--ease) both;
}

.hero-actions {
  display: flex;
  gap: 14px;
  justify-content: center;
  flex-wrap: wrap;
  animation: heroIn 0.9s 0.45s var(--ease) both;
}

.btn-primary {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  background: linear-gradient(135deg, var(--flame), var(--ember));
  color: #fff;
  text-decoration: none;
  font-weight: 600;
  font-size: 0.95rem;
  padding: 14px 32px;
  border-radius: 40px;
  transition: transform 0.2s var(--ease), box-shadow 0.2s;
  box-shadow: 0 0 0 0 rgba(255,76,43,0.4);
}

.btn-primary:hover {
  transform: translateY(-2px) scale(1.02);
  box-shadow: 0 8px 32px rgba(255,76,43,0.45);
}

.btn-ghost {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  background: rgba(255,255,255,0.06);
  border: 1px solid var(--border);
  color: var(--text);
  text-decoration: none;
  font-weight: 500;
  font-size: 0.95rem;
  padding: 14px 28px;
  border-radius: 40px;
  transition: background 0.2s, border-color 0.2s, transform 0.2s;
}

.btn-ghost:hover {
  background: rgba(255,255,255,0.1);
  border-color: rgba(255,255,255,0.2);
  transform: translateY(-2px);
}

/* ─── Stats strip ──────────────────────────────────── */
.stats-strip {
  position: relative;
  z-index: 5;
  display: flex;
  justify-content: center;
  gap: 0;
  padding: 0 6%;
  margin-top: -1px;
}

.stat-card {
  background: var(--panel);
  border: 1px solid var(--border);
  padding: 24px 40px;
  text-align: center;
  flex: 1;
  max-width: 240px;
  animation: fadeSlideUp 0.7s var(--ease) both;
}

.stat-card:first-child { border-radius: var(--radius) 0 0 var(--radius); }
.stat-card:last-child  { border-radius: 0 var(--radius) var(--radius) 0; }
.stat-card + .stat-card { border-left: none; }

.stat-card:nth-child(1) { animation-delay: 0.55s; }
.stat-card:nth-child(2) { animation-delay: 0.65s; }
.stat-card:nth-child(3) { animation-delay: 0.75s; }
.stat-card:nth-child(4) { animation-delay: 0.85s; }

@keyframes fadeSlideUp {
  from { opacity: 0; transform: translateY(20px); }
  to   { opacity: 1; transform: translateY(0); }
}

.stat-number {
  font-family: 'Syne', sans-serif;
  font-weight: 700;
  font-size: 1.7rem;
  background: linear-gradient(120deg, var(--flame), var(--gold));
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.stat-label {
  font-size: 0.8rem;
  color: var(--muted);
  margin-top: 3px;
  letter-spacing: 0.02em;
}

/* ─── Section ──────────────────────────────────────── */
.section {
  padding: 80px 6%;
}

.section-header {
  text-align: center;
  margin-bottom: 56px;
}

.section-eyebrow {
  display: inline-block;
  font-size: 0.72rem;
  font-weight: 700;
  letter-spacing: 0.12em;
  text-transform: uppercase;
  color: var(--flame);
  margin-bottom: 14px;
}

.section-title {
  font-family: 'Syne', sans-serif;
  font-size: clamp(1.8rem, 3.5vw, 2.6rem);
  font-weight: 700;
  letter-spacing: -0.02em;
  line-height: 1.15;
}

.section-title em {
  font-style: normal;
  background: linear-gradient(120deg, var(--flame), var(--gold));
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

/* ─── Restaurant Grid ──────────────────────────────── */
.restaurant-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
  gap: 24px;
}

.restaurant-link {
  text-decoration: none;
  color: inherit;
  display: block;
}

/* ─── Card ─────────────────────────────────────────── */
.card {
  background: var(--card);
  border: 1px solid var(--border);
  border-radius: 20px;
  overflow: hidden;
  transition: transform 0.35s var(--ease), border-color 0.3s, box-shadow 0.35s;
  will-change: transform;
  opacity: 0;
  transform: translateY(24px);
}

.card.visible {
  animation: cardIn 0.55s var(--ease) forwards;
}

@keyframes cardIn {
  to { opacity: 1; transform: translateY(0); }
}

.card:hover {
  transform: translateY(-8px) scale(1.015);
  border-color: rgba(255,76,43,0.3);
  box-shadow: 0 24px 48px rgba(0,0,0,0.45), 0 0 0 1px rgba(255,76,43,0.15);
}

.card-thumb {
  position: relative;
  height: 210px;
  overflow: hidden;
}

.card-thumb img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.55s var(--ease);
}

.card:hover .card-thumb img {
  transform: scale(1.07);
}

.card-thumb-overlay {
  position: absolute;
  inset: 0;
  background: linear-gradient(to top, rgba(13,13,13,0.7) 0%, transparent 50%);
}

.card-badge {
  position: absolute;
  top: 14px;
  right: 14px;
  background: rgba(13,13,13,0.75);
  backdrop-filter: blur(8px);
  border: 1px solid rgba(255,255,255,0.1);
  border-radius: 20px;
  padding: 5px 10px;
  font-size: 0.78rem;
  font-weight: 600;
  color: #FFD700;
  display: flex;
  align-items: center;
  gap: 4px;
}

.card-delivery {
  position: absolute;
  bottom: 12px;
  left: 14px;
  background: rgba(255,76,43,0.15);
  border: 1px solid rgba(255,76,43,0.35);
  border-radius: 20px;
  padding: 4px 12px;
  font-size: 0.73rem;
  font-weight: 600;
  color: #ff8d6f;
  letter-spacing: 0.02em;
}

.card-body {
  padding: 20px;
}

.card-top {
  margin-bottom: 8px;
}

.card-name {
  font-family: 'Syne', sans-serif;
  font-size: 1.1rem;
  font-weight: 700;
  line-height: 1.3;
  letter-spacing: -0.01em;
}

.card-cuisine {
  font-size: 0.82rem;
  color: var(--muted);
  margin-top: 4px;
}

.card-address {
  display: flex;
  align-items: flex-start;
  gap: 6px;
  margin-top: 10px;
  font-size: 0.8rem;
  color: var(--muted);
  line-height: 1.4;
}

.card-address svg {
  flex-shrink: 0;
  margin-top: 2px;
  opacity: 0.5;
}

/* ─── How it works ─────────────────────────────────── */
.how-section {
  padding: 80px 6%;
  background: var(--deep);
  border-top: 1px solid var(--border);
  border-bottom: 1px solid var(--border);
}

.how-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 32px;
  max-width: 900px;
  margin: 0 auto;
}

.how-step {
  text-align: center;
  padding: 32px 24px;
  border-radius: 20px;
  background: var(--card);
  border: 1px solid var(--border);
  transition: border-color 0.3s, transform 0.3s;
}

.how-step:hover {
  border-color: rgba(255,76,43,0.3);
  transform: translateY(-4px);
}

.how-icon {
  width: 56px;
  height: 56px;
  border-radius: 50%;
  background: linear-gradient(135deg, rgba(255,76,43,0.15), rgba(232,41,13,0.08));
  border: 1px solid rgba(255,76,43,0.2);
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto 20px;
  font-size: 1.5rem;
}

.how-step h3 {
  font-family: 'Syne', sans-serif;
  font-size: 1rem;
  font-weight: 700;
  margin-bottom: 8px;
}

.how-step p {
  font-size: 0.84rem;
  color: var(--muted);
  line-height: 1.6;
}

/* ─── Footer ───────────────────────────────────────── */
footer {
  background: var(--dark);
  border-top: 1px solid var(--border);
  padding: 40px 6%;
  display: flex;
  align-items: center;
  justify-content: space-between;
  flex-wrap: wrap;
  gap: 16px;
}

.footer-brand {
  font-family: 'Syne', sans-serif;
  font-weight: 800;
  font-size: 1.3rem;
  background: linear-gradient(120deg, var(--flame), var(--gold));
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.footer-copy {
  font-size: 0.82rem;
  color: var(--muted);
}

.footer-links {
  display: flex;
  gap: 20px;
}

.footer-links a {
  font-size: 0.82rem;
  color: var(--muted);
  text-decoration: none;
  transition: color 0.2s;
}

.footer-links a:hover { color: var(--text); }

/* ─── Empty state ──────────────────────────────────── */
.empty-state {
  text-align: center;
  padding: 80px 24px;
  color: var(--muted);
}

.empty-state svg {
  margin-bottom: 16px;
  opacity: 0.3;
}

.empty-state h3 {
  font-family: 'Syne', sans-serif;
  font-size: 1.2rem;
  color: var(--text);
  margin-bottom: 8px;
}

/* ─── Scroll animation trigger ─────────────────────── */
.reveal {
  opacity: 0;
  transform: translateY(20px);
  transition: opacity 0.6s var(--ease), transform 0.6s var(--ease);
}

.reveal.visible {
  opacity: 1;
  transform: translateY(0);
}

/* ─── Cart button floating style ───────────────────── */
.cart-link {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  text-decoration: none;
  color: var(--muted);
  font-size: 0.88rem;
  font-weight: 500;
  transition: color 0.2s;
}

.cart-link:hover { color: var(--text); }

.cart-link svg { width: 18px; height: 18px; }
</style>
</head>
<body>

<!-- ── Nav ── -->
<nav id="navbar">
  <a href="Home" class="logo">FoodNest</a>

  <div class="nav-center">
    <form action="Home" method="get" class="search-wrap">
      <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:var(--muted);flex-shrink:0">
        <circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/>
      </svg>
      <input type="text" name="search" placeholder="Search restaurants, cuisines…" autocomplete="off">
      <button type="submit">Search</button>
    </form>
  </div>

  <div class="nav-right">
    <a href="Home" class="nav-link">Home</a>
    <a href="contact.html" class="nav-link">Contact</a>

    <% if (username == null) { %>
      <a href="login"  class="nav-btn outline">Log in</a>
      <a href="signup" class="nav-btn solid">Sign up</a>
    <% } else { %>
      <% if (role != null && role.equalsIgnoreCase("Admin")) { %>
        <a href="AdminServlet" class="nav-btn solid">Admin Portal</a>
      <% } else { %>
          <a href="orderHistory" class="nav-link">Order History</a>
        <a href="Addcart" class="cart-link">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <path d="M6 2 3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"/>
            <line x1="3" y1="6" x2="21" y2="6"/>
            <path d="M16 10a4 4 0 0 1-8 0"/>
          </svg>
          My Cart
        </a>
      <% } %>
      <a href="logout" class="nav-btn outline">Logout</a>
    <% } %>
  </div>
</nav>

<!-- ── Hero ── -->
<section class="hero">
  <video autoplay muted loop playsinline class="hero-video">
    <source src="videos/14378440_1080_1920_24fps.mp4" type="video/mp4">
  </video>
  <div class="hero-overlay"></div>
  <div class="hero-glow"></div>

  <div class="hero-content">
    <div class="hero-eyebrow">
      <span class="dot"></span>
      Now delivering near you
    </div>
    <h1 class="hero-title">
      Flavors that come<br>
      <span>straight to you</span>
    </h1>
    <p class="hero-sub">
      Discover the city's finest restaurants. Order in minutes,<br>
      track in real time, eat in style.
    </p>
    <div class="hero-actions">
      <a href="#restaurants" class="btn-primary">
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
          <path d="M3 11l19-9-9 19-2-8-8-2z"/>
        </svg>
        Explore Restaurants
      </a>
      <a href="contact.html" class="btn-ghost">
        How it works
        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
          <path d="M5 12h14M12 5l7 7-7 7"/>
        </svg>
      </a>
    </div>
  </div>
</section>

<!-- ── Stats ── -->
<div class="stats-strip">
  <div class="stat-card">
    <div class="stat-number">500+</div>
    <div class="stat-label">Restaurants</div>
  </div>
  <div class="stat-card">
    <div class="stat-number">30 min</div>
    <div class="stat-label">Avg delivery</div>
  </div>
  <div class="stat-card">
    <div class="stat-number">4.8 ★</div>
    <div class="stat-label">Average rating</div>
  </div>
  <div class="stat-card">
    <div class="stat-number">50k+</div>
    <div class="stat-label">Happy customers</div>
  </div>
</div>

<!-- ── How it works ── -->
<section class="how-section">
  <div class="section-header reveal">
    <div class="section-eyebrow">Simple &amp; fast</div>
    <h2 class="section-title">Order in <em>3 easy steps</em></h2>
  </div>
  <div class="how-grid">
    <div class="how-step reveal">
      <div class="how-icon">🍽️</div>
      <h3>Pick a restaurant</h3>
      <p>Browse hundreds of top-rated restaurants and filter by cuisine or rating.</p>
    </div>
    <div class="how-step reveal">
      <div class="how-icon">🛒</div>
      <h3>Build your order</h3>
      <p>Customise your meals, add extras, and review your cart before checkout.</p>
    </div>
    <div class="how-step reveal">
      <div class="how-icon">🚀</div>
      <h3>Fast delivery</h3>
      <p>Track your order in real time and enjoy restaurant-quality food at home.</p>
    </div>
  </div>
</section>

<!-- ── Restaurants ── -->
<section class="section" id="restaurants">
  <div class="section-header reveal">
    <div class="section-eyebrow">Explore</div>
    <h2 class="section-title">Popular <em>restaurants</em></h2>
  </div>

  <div class="restaurant-grid">
    <%
    if (restaurants != null && !restaurants.isEmpty()) {
      for (Restaurant r : restaurants) {
    %>
    <a class="restaurant-link" href="<%= "menu?RestaurantId=" + r.getRestaurantId() %>">
      <div class="card">
        <div class="card-thumb">
          <img src="<%= r.getImagePath() %>" alt="<%= r.getName() %>" loading="lazy">
          <div class="card-thumb-overlay"></div>
          <div class="card-badge">
            <svg width="11" height="11" viewBox="0 0 24 24" fill="#FFD700" aria-hidden="true">
              <polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/>
            </svg>
            <%= r.getRating() %>
          </div>
          <div class="card-delivery">⚡ Fast Delivery</div>
        </div>
        <div class="card-body">
          <div class="card-top">
            <div class="card-name"><%= r.getName() %></div>
            <div class="card-cuisine"><%= r.getCuisineType() %></div>
          </div>
          <div class="card-address">
            <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/>
            </svg>
            <%= r.getAddress() %>
          </div>
        </div>
      </div>
    </a>
    <%
      }
    } else {
    %>
    <div class="empty-state" style="grid-column:1/-1">
      <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
        <path d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 1 0 0 4 2 2 0 0 0 0-4zm-8 2a2 2 0 1 0 0 4 2 2 0 0 0 0-4z"/>
      </svg>
      <h3>No restaurants found</h3>
      <p>Try a different search term or browse all restaurants.</p>
    </div>
    <% } %>
  </div>
</section>

<!-- ── Footer ── -->
<footer>
  <div class="footer-brand">FoodNest</div>
  <div class="footer-copy">© 2026 FoodNest. All rights reserved.</div>
  <div class="footer-links">
    <a href="#">Privacy</a>
    <a href="#">Terms</a>
    <a href="contact.html">Contact</a>
  </div>
</footer>

<script>
/* Nav scroll effect */
const navbar = document.getElementById('navbar');
window.addEventListener('scroll', () => {
  navbar.classList.toggle('scrolled', window.scrollY > 20);
}, { passive: true });

/* Smooth scroll for anchor links */
document.querySelectorAll('a[href^="#"]').forEach(a => {
  a.addEventListener('click', e => {
    const target = document.querySelector(a.getAttribute('href'));
    if (target) {
      e.preventDefault();
      target.scrollIntoView({ behavior: 'smooth', block: 'start' });
    }
  });
});

/* Intersection observer — staggered card reveal */
const cards = document.querySelectorAll('.card');
const cardObserver = new IntersectionObserver((entries) => {
  entries.forEach((entry, _) => {
    if (entry.isIntersecting) {
      const card = entry.target;
      const idx  = [...cards].indexOf(card);
      card.style.animationDelay = (idx % 3) * 0.1 + 's';
      card.classList.add('visible');
      cardObserver.unobserve(card);
    }
  });
}, { threshold: 0.12, rootMargin: '0px 0px -40px 0px' });

cards.forEach(c => cardObserver.observe(c));

/* General reveal elements */
const revealEls = document.querySelectorAll('.reveal');
const revealObserver = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      entry.target.classList.add('visible');
      revealObserver.unobserve(entry.target);
    }
  });
}, { threshold: 0.1, rootMargin: '0px 0px -30px 0px' });

revealEls.forEach(el => revealObserver.observe(el));

/* Stagger how-steps */
document.querySelectorAll('.how-step').forEach((el, i) => {
  el.style.transitionDelay = i * 0.12 + 's';
});
</script>

</body>
</html>
