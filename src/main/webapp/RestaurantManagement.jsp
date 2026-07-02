<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.tap.Model.Restaurant"%>

<%
List<Restaurant> restaurants =
(List<Restaurant>)request.getAttribute("restaurants");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Restaurant Management — FoodNest</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&family=Syne:wght@700;800&display=swap" rel="stylesheet">

<style>

/* ── Reset & Tokens ─────────────────────────────────────────── */
*, *::before, *::after {
  margin: 0; padding: 0;
  box-sizing: border-box;
}

:root {
  --flame:    #ff5c00;
  --flame-lt: #ff8040;
  --flame-dk: #cc4900;
  --ink:      #0f1117;
  --slate:    #1e2230;
  --muted:    #6b7280;
  --line:     #e8eaf0;
  --surface:  #f7f8fc;
  --white:    #ffffff;
  --green:    #16a34a;
  --blue:     #2563eb;
  --red:      #dc2626;
  --radius:   14px;
  --shadow-sm: 0 2px 8px rgba(0,0,0,.06);
  --shadow-md: 0 6px 24px rgba(0,0,0,.10);
  --shadow-lg: 0 16px 48px rgba(0,0,0,.14);
  --trans: .22s cubic-bezier(.4,0,.2,1);
}

body {
  background: var(--surface);
  font-family: 'Inter', sans-serif;
  color: var(--ink);
  min-height: 100vh;
}

/* ── Page Shell ─────────────────────────────────────────────── */
.page-wrapper {
  max-width: 1320px;
  margin: 0 auto;
  padding: 36px 28px 72px;
}

/* ── Top Bar ────────────────────────────────────────────────── */
.topbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 36px;
  flex-wrap: wrap;
  gap: 16px;
  animation: fadeDown .5s var(--trans) both;
}

.topbar-left {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.eyebrow {
  font-size: 11px;
  font-weight: 600;
  letter-spacing: .12em;
  text-transform: uppercase;
  color: var(--flame);
}

.topbar-left h1 {
  font-family: 'Syne', sans-serif;
  font-size: 30px;
  font-weight: 800;
  color: var(--ink);
  line-height: 1.1;
}

.topbar-right {
  display: flex;
  align-items: center;
  gap: 10px;
  flex-wrap: wrap;
}

/* Search */
.search-wrap {
  position: relative;
  display: flex;
  align-items: center;
}

.search-wrap svg {
  position: absolute;
  left: 12px;
  color: var(--muted);
  pointer-events: none;
  width: 16px; height: 16px;
}

.search-input {
  padding: 10px 14px 10px 36px;
  width: 260px;
  border: 1.5px solid var(--line);
  border-radius: 10px;
  font-family: inherit;
  font-size: 14px;
  color: var(--ink);
  background: var(--white);
  transition: border-color var(--trans), box-shadow var(--trans);
  outline: none;
}

.search-input::placeholder { color: var(--muted); }

.search-input:focus {
  border-color: var(--flame);
  box-shadow: 0 0 0 3px rgba(255,92,0,.12);
}

/* Buttons */
.btn {
  display: inline-flex;
  align-items: center;
  gap: 7px;
  padding: 10px 18px;
  border: none;
  border-radius: 10px;
  font-family: inherit;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  text-decoration: none;
  transition: transform var(--trans), box-shadow var(--trans), background var(--trans);
  white-space: nowrap;
}

.btn:active { transform: scale(.97); }

.btn-search {
  background: var(--ink);
  color: var(--white);
}

.btn-search:hover { background: var(--slate); box-shadow: var(--shadow-sm); }

.btn-add {
  background: linear-gradient(135deg, var(--flame), var(--flame-dk));
  color: var(--white);
  box-shadow: 0 4px 14px rgba(255,92,0,.28);
}

.btn-add:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 24px rgba(255,92,0,.36);
}

/* ── Stats Strip ────────────────────────────────────────────── */
.stats {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(160px, 1fr));
  gap: 16px;
  margin-bottom: 32px;
  animation: fadeUp .5s .1s var(--trans) both;
}

.stat-card {
  background: var(--white);
  border-radius: var(--radius);
  padding: 20px 22px;
  box-shadow: var(--shadow-sm);
  border: 1.5px solid var(--line);
  display: flex;
  flex-direction: column;
  gap: 6px;
  transition: transform var(--trans), box-shadow var(--trans);
}

.stat-card:hover {
  transform: translateY(-3px);
  box-shadow: var(--shadow-md);
}

.stat-label {
  font-size: 11px;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: .08em;
  color: var(--muted);
}

.stat-value {
  font-family: 'Syne', sans-serif;
  font-size: 26px;
  font-weight: 700;
  color: var(--flame);
}

/* ── Table Card ─────────────────────────────────────────────── */
.table-card {
  background: var(--white);
  border-radius: 18px;
  box-shadow: var(--shadow-md);
  border: 1.5px solid var(--line);
  overflow: hidden;
  animation: fadeUp .5s .2s var(--trans) both;
}

.table-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 20px 24px 16px;
  border-bottom: 1.5px solid var(--line);
}

.table-header h2 {
  font-size: 15px;
  font-weight: 700;
  color: var(--ink);
}

.badge {
  background: var(--surface);
  color: var(--muted);
  font-size: 12px;
  font-weight: 600;
  padding: 4px 10px;
  border-radius: 20px;
  border: 1.5px solid var(--line);
}

/* ── Table ──────────────────────────────────────────────────── */
.table-scroll { overflow-x: auto; }

table {
  width: 100%;
  border-collapse: collapse;
  min-width: 820px;
}

thead th {
  background: var(--surface);
  color: var(--muted);
  font-size: 11px;
  font-weight: 700;
  text-transform: uppercase;
  letter-spacing: .08em;
  padding: 12px 16px;
  text-align: left;
  border-bottom: 1.5px solid var(--line);
  white-space: nowrap;
}

thead th:first-child { padding-left: 24px; }
thead th:last-child  { padding-right: 24px; text-align: center; }

tbody tr {
  border-bottom: 1px solid var(--line);
  transition: background var(--trans);
  animation: rowIn .35s var(--trans) both;
}

tbody tr:last-child { border-bottom: none; }

tbody tr:hover { background: rgba(255,92,0,.03); }

td {
  padding: 14px 16px;
  font-size: 14px;
  color: var(--ink);
  vertical-align: middle;
}

td:first-child { padding-left: 24px; }
td:last-child  { padding-right: 24px; }

/* ID cell */
.cell-id {
  font-family: 'Syne', sans-serif;
  font-weight: 700;
  font-size: 13px;
  color: var(--muted);
}

/* Image cell */
.resto-thumb {
  width: 72px;
  height: 52px;
  object-fit: cover;
  border-radius: 10px;
  display: block;
  box-shadow: var(--shadow-sm);
  transition: transform var(--trans), box-shadow var(--trans);
}

.resto-thumb:hover {
  transform: scale(1.08);
  box-shadow: var(--shadow-md);
}

/* Name cell */
.cell-name {
  font-weight: 600;
  font-size: 15px;
  color: var(--ink);
}

/* Cuisine pill */
.chip {
  display: inline-block;
  background: #fff3eb;
  color: var(--flame-dk);
  font-size: 12px;
  font-weight: 600;
  padding: 4px 10px;
  border-radius: 20px;
}

/* Delivery */
.cell-delivery {
  display: flex;
  align-items: center;
  gap: 5px;
  font-size: 13px;
  font-weight: 500;
  color: var(--muted);
  white-space: nowrap;
}

/* Rating */
.rating {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  font-weight: 700;
  font-size: 14px;
  color: var(--ink);
}

.star-icon { color: #f59e0b; font-size: 15px; }

/* Address truncation */
.cell-address {
  max-width: 180px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  font-size: 13px;
  color: var(--muted);
}

/* Action buttons */
.actions-cell {
  display: flex;
  gap: 7px;
  justify-content: center;
  flex-wrap: nowrap;
}

.action-btn {
  display: inline-flex;
  align-items: center;
  gap: 5px;
  padding: 7px 13px;
  border-radius: 8px;
  font-size: 12px;
  font-weight: 600;
  text-decoration: none;
  transition: transform var(--trans), box-shadow var(--trans), filter var(--trans);
  white-space: nowrap;
}

.action-btn:hover {
  transform: translateY(-2px);
  box-shadow: var(--shadow-sm);
  filter: brightness(1.08);
}

.action-btn:active { transform: scale(.95); }

.btn-menu   { background: #dcfce7; color: var(--green); }
.btn-edit   { background: #dbeafe; color: var(--blue);  }
.btn-delete { background: #fee2e2; color: var(--red);   }

/* Empty state */
.empty-state {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 72px 24px;
  gap: 14px;
}

.empty-icon {
  font-size: 52px;
  line-height: 1;
  filter: grayscale(.3);
}

.empty-title {
  font-family: 'Syne', sans-serif;
  font-size: 20px;
  font-weight: 800;
  color: var(--ink);
}

.empty-sub {
  font-size: 14px;
  color: var(--muted);
}

/* ── Animations ─────────────────────────────────────────────── */
@keyframes fadeDown {
  from { opacity: 0; transform: translateY(-18px); }
  to   { opacity: 1; transform: translateY(0); }
}

@keyframes fadeUp {
  from { opacity: 0; transform: translateY(18px); }
  to   { opacity: 1; transform: translateY(0); }
}

@keyframes rowIn {
  from { opacity: 0; transform: translateX(-8px); }
  to   { opacity: 1; transform: translateX(0); }
}

/* stagger rows */
tbody tr:nth-child(1)  { animation-delay: .05s; }
tbody tr:nth-child(2)  { animation-delay: .10s; }
tbody tr:nth-child(3)  { animation-delay: .15s; }
tbody tr:nth-child(4)  { animation-delay: .20s; }
tbody tr:nth-child(5)  { animation-delay: .25s; }
tbody tr:nth-child(6)  { animation-delay: .30s; }
tbody tr:nth-child(7)  { animation-delay: .35s; }
tbody tr:nth-child(8)  { animation-delay: .40s; }
tbody tr:nth-child(9)  { animation-delay: .45s; }
tbody tr:nth-child(10) { animation-delay: .50s; }

/* ── Delete confirm ─────────────────────────────────────────── */
.btn-delete-link {
  display: inline-flex;
  align-items: center;
  gap: 5px;
  padding: 7px 13px;
  border-radius: 8px;
  font-size: 12px;
  font-weight: 600;
  text-decoration: none;
  background: #fee2e2;
  color: var(--red);
  transition: transform var(--trans), box-shadow var(--trans);
}

.btn-delete-link:hover {
  transform: translateY(-2px);
  box-shadow: var(--shadow-sm);
}

/* ── Responsive ─────────────────────────────────────────────── */
@media (max-width: 680px) {
  .page-wrapper { padding: 20px 14px 48px; }
  .topbar { flex-direction: column; align-items: flex-start; }
  .search-input { width: 100%; }
}

</style>

</head>
<body>

<div class="page-wrapper">

  <!-- ── Top bar ────────────────────────────────────────────── -->
  <div class="topbar">
    <div class="topbar-left">
      <span class="eyebrow">FoodNest Admin</span>
      <h1>Restaurant Management</h1>
    </div>

    <div class="topbar-right">
      <form action="RestaurantManagement" method="get" style="display:flex;gap:8px;align-items:center;">
        <div class="search-wrap">
          <!-- magnifier icon -->
          <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none"
               stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/>
          </svg>
          <input
            type="text"
            name="search"
            class="search-input"
            placeholder="Search restaurants…">
        </div>
        <button class="btn btn-search" type="submit">Search</button>
      </form>

      <a href="AddRestaurant.jsp" class="btn btn-add">
        <svg xmlns="http://www.w3.org/2000/svg" width="15" height="15" viewBox="0 0 24 24"
             fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
          <line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/>
        </svg>
        Add Restaurant
      </a>
    </div>
  </div>

  <!-- ── Stats strip ─────────────────────────────────────────── -->
  <%
    int count = (restaurants != null) ? restaurants.size() : 0;
  %>
  <div class="stats">
    <div class="stat-card">
      <span class="stat-label">Total Restaurants</span>
      <span class="stat-value"><%= count %></span>
    </div>
    <div class="stat-card">
      <span class="stat-label">Listed Today</span>
      <span class="stat-value">—</span>
    </div>
    <div class="stat-card">
      <span class="stat-label">Avg Rating</span>
      <span class="stat-value">4.3 ⭐</span>
    </div>
    <div class="stat-card">
      <span class="stat-label">Active Cuisines</span>
      <span class="stat-value">—</span>
    </div>
  </div>

  <!-- ── Table card ─────────────────────────────────────────── -->
  <div class="table-card">

    <div class="table-header">
      <h2>All Restaurants</h2>
      <span class="badge"><%= count %> entries</span>
    </div>

    <div class="table-scroll">
    <table>

      <thead>
        <tr>
          <th>#</th>
          <th>Image</th>
          <th>Name</th>
          <th>Cuisine</th>
          <th>Delivery</th>
          <th>Rating</th>
          <th>Address</th>
          <th style="text-align:center">Actions</th>
        </tr>
      </thead>

      <tbody>

      <%
      if(restaurants != null && !restaurants.isEmpty()){
        for(Restaurant r : restaurants){
      %>

        <tr>
          <td><span class="cell-id">#<%= r.getRestaurantId() %></span></td>

          <td>
            <img
              class="resto-thumb"
              src="<%= r.getImagePath() %>"
              alt="<%= r.getName() %>">
          </td>

          <td><span class="cell-name"><%= r.getName() %></span></td>

          <td><span class="chip"><%= r.getCuisineType() %></span></td>

          <td>
            <span class="cell-delivery">
              🕐 <%= r.getDeliveryTime() %> min
            </span>
          </td>

          <td>
            <span class="rating">
              <span class="star-icon">★</span>
              <%= r.getRating() %>
            </span>
          </td>

          <td>
            <span class="cell-address" title="<%= r.getAddress() %>">
              <%= r.getAddress() %>
            </span>
          </td>

          <td>
            <div class="actions-cell">

              <a class="action-btn btn-menu"
                 href="menu?RestaurantId=<%= r.getRestaurantId() %>">
                🍽 Menu
              </a>

              <a class="action-btn btn-edit"
                 href="EditRestaurantServlet?id=<%= r.getRestaurantId() %>">
                ✏️ Edit
              </a>

              <a class="action-btn btn-delete"
                 href="DeleteRestaurantServlet?id=<%= r.getRestaurantId() %>"
                 onclick="return confirm('Delete <%= r.getName() %>? This cannot be undone.')">
                🗑 Delete
              </a>

            </div>
          </td>

        </tr>

      <%
        }
      } else {
      %>

        <tr>
          <td colspan="8" style="padding:0;border:none;">
            <div class="empty-state">
              <span class="empty-icon">🍴</span>
              <span class="empty-title">No restaurants found</span>
              <span class="empty-sub">Add your first restaurant to get started.</span>
              <a href="AddRestaurant.jsp" class="btn btn-add" style="margin-top:8px;">+ Add Restaurant</a>
            </div>
          </td>
        </tr>

      <%
      }
      %>

      </tbody>
    </table>
    </div><!-- /table-scroll -->

  </div><!-- /table-card -->

</div><!-- /page-wrapper -->

</body>
</html>
