<%@ page import="java.util.List" %>
<%@ page import="com.tap.Model.Menu" %>

<%
List<Menu> menuList = (List<Menu>) request.getAttribute("menuList");
String role = (String) session.getAttribute("role");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FoodNest — Menu</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>
/* ─── Reset & Tokens ───────────────────────────────── */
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
  min-height: 100vh;
}

::-webkit-scrollbar { width: 6px; }
::-webkit-scrollbar-track { background: var(--dark); }
::-webkit-scrollbar-thumb { background: var(--panel); border-radius: 3px; }

/* ─── Nav ──────────────────────────────────────────── */
nav {
  position: sticky;
  top: 0;
  height: var(--nav-h);
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 6%;
  background: rgba(13,13,13,0.90);
  backdrop-filter: blur(20px) saturate(1.4);
  -webkit-backdrop-filter: blur(20px) saturate(1.4);
  border-bottom: 1px solid var(--border);
  z-index: 100;
}

.logo {
  font-family: 'Syne', sans-serif;
  font-weight: 800;
  font-size: 1.5rem;
  letter-spacing: -0.03em;
  background: linear-gradient(120deg, var(--flame), var(--gold));
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  text-decoration: none;
}

.nav-back {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  text-decoration: none;
  color: var(--muted);
  font-size: 0.88rem;
  font-weight: 500;
  transition: color 0.2s;
  padding: 8px 16px;
  border: 1px solid var(--border);
  border-radius: 30px;
}

.nav-back:hover {
  color: var(--text);
  border-color: rgba(255,255,255,0.15);
}

/* ─── Page Header ──────────────────────────────────── */
.page-header {
  position: relative;
  padding: 56px 6% 48px;
  overflow: hidden;
  border-bottom: 1px solid var(--border);
}

.header-glow {
  position: absolute;
  top: -80px;
  right: -80px;
  width: 500px;
  height: 500px;
  background: radial-gradient(ellipse, rgba(255,76,43,0.12), transparent 65%);
  pointer-events: none;
  animation: glowDrift 6s ease-in-out infinite alternate;
}

@keyframes glowDrift {
  from { transform: translate(0, 0) scale(1); }
  to   { transform: translate(-30px, 20px) scale(1.1); }
}

.header-inner {
  max-width: 1200px;
  margin: 0 auto;
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  gap: 24px;
  flex-wrap: wrap;
}

.header-text {
  animation: fadeDown 0.7s var(--ease) both;
}

@keyframes fadeDown {
  from { opacity: 0; transform: translateY(-16px); }
  to   { opacity: 1; transform: translateY(0); }
}

.header-eyebrow {
  display: inline-flex;
  align-items: center;
  gap: 7px;
  font-size: 0.72rem;
  font-weight: 700;
  letter-spacing: 0.12em;
  text-transform: uppercase;
  color: var(--flame);
  margin-bottom: 14px;
}

.header-eyebrow .dot {
  width: 6px; height: 6px;
  background: var(--flame);
  border-radius: 50%;
  animation: blink 1.8s ease-in-out infinite;
}

@keyframes blink {
  0%, 100% { opacity: 1; }
  50%       { opacity: 0.15; }
}

.header-title {
  font-family: 'Syne', sans-serif;
  font-size: clamp(2rem, 4vw, 3rem);
  font-weight: 800;
  letter-spacing: -0.03em;
  line-height: 1.1;
  margin-bottom: 10px;
}

.header-title em {
  font-style: normal;
  background: linear-gradient(120deg, var(--flame), var(--gold));
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.header-subtitle {
  font-size: 0.92rem;
  color: var(--muted);
}

/* ─── Filter Tabs ──────────────────────────────────── */
.filter-bar {
  display: flex;
  gap: 10px;
  align-items: center;
  flex-wrap: wrap;
  animation: fadeDown 0.7s 0.15s var(--ease) both;
}

.filter-btn {
  background: transparent;
  border: 1px solid var(--border);
  color: var(--muted);
  font-family: 'Inter', sans-serif;
  font-size: 0.82rem;
  font-weight: 500;
  padding: 8px 18px;
  border-radius: 30px;
  cursor: pointer;
  transition: all 0.2s var(--ease);
  white-space: nowrap;
}

.filter-btn:hover,
.filter-btn.active {
  background: rgba(255,76,43,0.12);
  border-color: rgba(255,76,43,0.4);
  color: var(--flame);
}

/* ─── Main Layout ──────────────────────────────────── */
.main {
  max-width: 1200px;
  margin: 0 auto;
  padding: 48px 6% 80px;
}

/* ─── Count bar ────────────────────────────────────── */
.count-bar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 32px;
  animation: fadeUp 0.5s 0.2s var(--ease) both;
}

@keyframes fadeUp {
  from { opacity: 0; transform: translateY(12px); }
  to   { opacity: 1; transform: translateY(0); }
}

.count-label {
  font-size: 0.84rem;
  color: var(--muted);
}

.count-label span {
  color: var(--text);
  font-weight: 600;
}

/* ─── Menu Grid ────────────────────────────────────── */
.menu-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
  gap: 24px;
}

/* ─── Card ─────────────────────────────────────────── */
.menu-card {
  background: var(--card);
  border: 1px solid var(--border);
  border-radius: 20px;
  overflow: hidden;
  display: flex;
  flex-direction: column;
  transition: transform 0.35s var(--ease), border-color 0.3s, box-shadow 0.35s;
  opacity: 0;
  transform: translateY(22px);
  will-change: transform;
}

.menu-card.visible {
  animation: cardIn 0.5s var(--ease) forwards;
}

@keyframes cardIn {
  to { opacity: 1; transform: translateY(0); }
}

.menu-card:hover {
  transform: translateY(-7px) scale(1.012);
  border-color: rgba(255,76,43,0.28);
  box-shadow: 0 20px 44px rgba(0,0,0,0.5), 0 0 0 1px rgba(255,76,43,0.12);
}

/* ─── Card Image ───────────────────────────────────── */
.card-thumb {
  position: relative;
  height: 200px;
  overflow: hidden;
  flex-shrink: 0;
}

.card-thumb img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.55s var(--ease);
  display: block;
}

.menu-card:hover .card-thumb img {
  transform: scale(1.08);
}

.thumb-overlay {
  position: absolute;
  inset: 0;
  background: linear-gradient(to top, rgba(13,13,13,0.72) 0%, transparent 55%);
}

/* Status badge on image */
.status-pill {
  position: absolute;
  top: 12px;
  left: 12px;
  display: inline-flex;
  align-items: center;
  gap: 5px;
  padding: 5px 11px;
  border-radius: 20px;
  font-size: 0.72rem;
  font-weight: 700;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  backdrop-filter: blur(8px);
}

.status-pill.available {
  background: rgba(22,163,74,0.2);
  border: 1px solid rgba(22,163,74,0.4);
  color: #4ade80;
}

.status-pill.available::before {
  content: '';
  width: 6px; height: 6px;
  background: #4ade80;
  border-radius: 50%;
  animation: blink 1.8s ease-in-out infinite;
}

.status-pill.soldout {
  background: rgba(239,68,68,0.15);
  border: 1px solid rgba(239,68,68,0.3);
  color: #f87171;
}

/* Category tag on image */
.category-tag {
  position: absolute;
  top: 12px;
  right: 12px;
  background: rgba(13,13,13,0.72);
  backdrop-filter: blur(8px);
  border: 1px solid var(--border);
  border-radius: 20px;
  padding: 4px 10px;
  font-size: 0.7rem;
  font-weight: 600;
  color: var(--muted);
  letter-spacing: 0.03em;
}

/* Price on bottom of image */
.price-float {
  position: absolute;
  bottom: 12px;
  right: 14px;
  font-family: 'Syne', sans-serif;
  font-size: 1.25rem;
  font-weight: 800;
  background: linear-gradient(120deg, var(--flame), var(--gold));
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  text-shadow: none;
}

/* ─── Card Body ────────────────────────────────────── */
.card-body {
  padding: 20px;
  display: flex;
  flex-direction: column;
  flex: 1;
  gap: 10px;
}

.item-name {
  font-family: 'Syne', sans-serif;
  font-size: 1.08rem;
  font-weight: 700;
  letter-spacing: -0.01em;
  line-height: 1.25;
}

.item-desc {
  font-size: 0.82rem;
  color: var(--muted);
  line-height: 1.6;
  flex: 1;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

/* ─── Add to cart button ───────────────────────────── */
.add-form {
  margin-top: auto;
}

.btn-cart {
  width: 100%;
  padding: 13px 20px;
  border: none;
  border-radius: 40px;
  background: linear-gradient(135deg, var(--flame), var(--ember));
  color: #fff;
  font-family: 'Inter', sans-serif;
  font-size: 0.9rem;
  font-weight: 600;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  transition: transform 0.2s var(--ease), box-shadow 0.2s, opacity 0.2s;
  position: relative;
  overflow: hidden;
}

.btn-cart::after {
  content: '';
  position: absolute;
  inset: 0;
  background: linear-gradient(135deg, rgba(255,255,255,0.12), transparent);
  opacity: 0;
  transition: opacity 0.2s;
}

.btn-cart:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 24px rgba(255,76,43,0.4);
}

.btn-cart:hover::after { opacity: 1; }

.btn-cart:active {
  transform: scale(0.97);
}

/* Ripple effect on click */
.btn-cart .ripple {
  position: absolute;
  border-radius: 50%;
  background: rgba(255,255,255,0.25);
  transform: scale(0);
  animation: rippleAnim 0.5s linear;
  pointer-events: none;
}

@keyframes rippleAnim {
  to { transform: scale(4); opacity: 0; }
}

/* ─── Sold out card state ──────────────────────────── */
.menu-card.sold-out .card-thumb img {
  filter: grayscale(60%) brightness(0.7);
}

.btn-disabled {
  width: 100%;
  padding: 13px 20px;
  border: 1px solid var(--border);
  border-radius: 40px;
  background: transparent;
  color: var(--muted);
  font-family: 'Inter', sans-serif;
  font-size: 0.88rem;
  font-weight: 500;
  cursor: not-allowed;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  margin-top: auto;
}

/* ─── Empty state ──────────────────────────────────── */
.empty-state {
  grid-column: 1 / -1;
  text-align: center;
  padding: 80px 24px;
  color: var(--muted);
}

.empty-icon {
  width: 72px;
  height: 72px;
  border-radius: 50%;
  background: var(--panel);
  border: 1px solid var(--border);
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto 20px;
  font-size: 1.8rem;
}

.empty-state h3 {
  font-family: 'Syne', sans-serif;
  font-size: 1.2rem;
  color: var(--text);
  margin-bottom: 8px;
}

.empty-state p {
  font-size: 0.88rem;
  max-width: 320px;
  margin: 0 auto;
}

/* ─── Toast ────────────────────────────────────────── */
.toast {
  position: fixed;
  bottom: 28px;
  left: 50%;
  transform: translateX(-50%) translateY(80px);
  background: var(--card);
  border: 1px solid rgba(74,222,128,0.3);
  color: #4ade80;
  font-size: 0.88rem;
  font-weight: 600;
  padding: 12px 24px;
  border-radius: 40px;
  z-index: 999;
  transition: transform 0.35s var(--ease), opacity 0.3s;
  opacity: 0;
  display: flex;
  align-items: center;
  gap: 8px;
  box-shadow: 0 8px 24px rgba(0,0,0,0.4);
  white-space: nowrap;
}

.toast.show {
  transform: translateX(-50%) translateY(0);
  opacity: 1;
}

/* ─── Footer ───────────────────────────────────────── */
footer {
  background: var(--dark);
  border-top: 1px solid var(--border);
  padding: 32px 6%;
  display: flex;
  align-items: center;
  justify-content: space-between;
  flex-wrap: wrap;
  gap: 12px;
}

.footer-brand {
  font-family: 'Syne', sans-serif;
  font-weight: 800;
  font-size: 1.2rem;
  background: linear-gradient(120deg, var(--flame), var(--gold));
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.footer-copy {
  font-size: 0.8rem;
  color: var(--muted);
}
</style>
</head>
<body>

<!-- ── Nav ── -->
<nav>
  <a href="Home" class="logo">FoodNest</a>
  <a href="javascript:history.back()" class="nav-back">
    <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
      <path d="M19 12H5M12 5l-7 7 7 7"/>
    </svg>
    Back to Restaurants
  </a>
</nav>

<!-- ── Page Header ── -->
<div class="page-header">
  <div class="header-glow"></div>
  <div class="header-inner">
    <div class="header-text">
      <div class="header-eyebrow">
        <span class="dot"></span>
        Today's Menu
      </div>
      <h1 class="header-title">What's <em>on the table</em></h1>
      <p class="header-subtitle">Fresh ingredients, bold flavours — pick your favourites.</p>
    </div>

    <div class="filter-bar" id="filterBar">
      <button class="filter-btn active" data-filter="all">All items</button>
      <button class="filter-btn" data-filter="available">Available</button>
      <button class="filter-btn" data-filter="soldout">Sold out</button>
    </div>
  </div>
</div>

<!-- ── Main ── -->
<main class="main">

  <div class="count-bar">
    <p class="count-label">
      Showing <span id="visibleCount">0</span> items
    </p>
  </div>

  <div class="menu-grid" id="menuGrid">

    <%
    int itemCount = 0;
    if (menuList != null && !menuList.isEmpty()) {
      for (Menu m : menuList) {
        itemCount++;
        boolean avail = m.isAvailable();
    %>

    <div class="menu-card <%= avail ? "" : "sold-out" %>"
         data-status="<%= avail ? "available" : "soldout" %>">

      <!-- Image -->
      <div class="card-thumb">
        <img src="<%= m.getImagePath() %>" alt="<%= m.getItemName() %>" loading="lazy">
        <div class="thumb-overlay"></div>

        <span class="status-pill <%= avail ? "available" : "soldout" %>">
          <%= avail ? "Available" : "Sold out" %>
        </span>

        <span class="category-tag"><%= m.getCategory() %></span>

        <span class="price-float">₹<%= m.getPrice() %></span>
      </div>

      <!-- Body -->
      <div class="card-body">
        <div class="item-name"><%= m.getItemName() %></div>
        <p class="item-desc"><%= m.getDescription() %></p>

        <% if (avail) { %>
          <%
          boolean isUser = (role != null && role.equals("User"));
          if (isUser) {
          %>
          <form action="Addcart" method="post" class="add-form">
            <input type="hidden" name="itemname"     value="<%= m.getItemName() %>">
            <input type="hidden" name="menuId"       value="<%= m.getMenuId() %>">
            <input type="hidden" name="price"        value="<%= m.getPrice() %>">
            <input type="hidden" name="imagePath"    value="<%= m.getImagePath() %>">
            <input type="hidden" name="restaurantId" value="<%= m.getRestaurantId() %>">
            <input type="hidden" name="action"       value="add">
            <button type="submit" class="btn-cart" onclick="handleAddToCart(event, this, '<%= m.getItemName() %>')">
              <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                <path d="M6 2 3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"/>
                <line x1="3" y1="6" x2="21" y2="6"/>
                <path d="M16 10a4 4 0 0 1-8 0"/>
              </svg>
              Add to cart
            </button>
          </form>
          <% } else { %>
          <button class="btn-disabled">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <rect x="3" y="11" width="18" height="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/>
            </svg>
            Log in to order
          </button>
          <% } %>

        <% } else { %>
          <div class="btn-disabled">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <circle cx="12" cy="12" r="10"/><line x1="4.93" y1="4.93" x2="19.07" y2="19.07"/>
            </svg>
            Out of stock
          </div>
        <% } %>
      </div>
    </div>

    <%
      }
    } else {
    %>
    <div class="empty-state">
      <div class="empty-icon">🍽️</div>
      <h3>Nothing on the menu yet</h3>
      <p>This restaurant hasn't added any items. Check back soon!</p>
    </div>
    <% } %>

  </div><!-- /menu-grid -->
</main>

<!-- ── Toast ── -->
<div class="toast" id="toast">
  <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
    <polyline points="20 6 9 17 4 12"/>
  </svg>
  <span id="toastMsg">Added to cart!</span>
</div>

<!-- ── Footer ── -->
<footer>
  <div class="footer-brand">FoodNest</div>
  <div class="footer-copy">© 2026 FoodNest. All rights reserved.</div>
</footer>

<script>
/* ── Card staggered entrance ── */
const cards = document.querySelectorAll('.menu-card');
const obs = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      const card = entry.target;
      const idx = [...cards].indexOf(card);
      card.style.animationDelay = (idx % 4) * 0.08 + 's';
      card.classList.add('visible');
      obs.unobserve(card);
    }
  });
}, { threshold: 0.1, rootMargin: '0px 0px -30px 0px' });

cards.forEach(c => obs.observe(c));

/* ── Item count ── */
function updateCount() {
  const visible = document.querySelectorAll('.menu-card:not([style*="display: none"])').length;
  document.getElementById('visibleCount').textContent = visible;
}

updateCount();

/* ── Filter tabs ── */
document.getElementById('filterBar').addEventListener('click', e => {
  const btn = e.target.closest('.filter-btn');
  if (!btn) return;

  document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
  btn.classList.add('active');

  const filter = btn.dataset.filter;
  cards.forEach(card => {
    const match = filter === 'all' || card.dataset.status === filter;
    card.style.display = match ? '' : 'none';
    if (match && !card.classList.contains('visible')) {
      card.classList.add('visible');
    }
  });

  updateCount();
});

/* ── Add to cart ripple + toast ── */
function handleAddToCart(e, btn, itemName) {
  /* Ripple */
  const rect = btn.getBoundingClientRect();
  const x = e.clientX - rect.left;
  const y = e.clientY - rect.top;
  const ripple = document.createElement('span');
  ripple.className = 'ripple';
  ripple.style.cssText = `left:${x}px;top:${y}px;width:80px;height:80px;margin-left:-40px;margin-top:-40px;`;
  btn.appendChild(ripple);
  setTimeout(() => ripple.remove(), 600);

  /* Button loading state — form will navigate away but this shows briefly */
  btn.style.opacity = '0.75';
  btn.style.pointerEvents = 'none';

  /* Toast */
  const toast = document.getElementById('toast');
  document.getElementById('toastMsg').textContent = `"${itemName}" added to cart!`;
  toast.classList.add('show');
  setTimeout(() => toast.classList.remove('show'), 2600);
}
</script>

</body>
</html>
