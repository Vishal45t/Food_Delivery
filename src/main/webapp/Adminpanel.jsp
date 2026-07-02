<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.tap.Model.Order" %>
<%@ page import="com.tap.Model.Contact"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FoodNest Admin Dashboard</title>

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
  --amber:    #d97706;
  --red:      #dc2626;
  --radius:   16px;
  --shadow-sm: 0 2px 8px rgba(0,0,0,.06);
  --shadow-md: 0 6px 24px rgba(0,0,0,.10);
  --shadow-lg: 0 16px 48px rgba(0,0,0,.14);
  --trans: .22s cubic-bezier(.4,0,.2,1);
}

body {
  background: var(--surface);
  font-family: 'Inter', sans-serif;
  color: var(--ink);
  display: flex;
}

/* ── Sidebar ────────────────────────────────────────────────── */
.sidebar {
  width: 240px;
  background: linear-gradient(180deg, #0f1117, #161a24);
  height: 100vh;
  color: white;
  position: fixed;
  display: flex;
  flex-direction: column;
}

.logo {
  font-family: 'Syne', sans-serif;
  font-size: 26px;
  font-weight: 800;
  padding: 28px 24px;
  color: var(--flame);
  text-align: left;
  display: flex;
  align-items: center;
  gap: 8px;
  letter-spacing: -.02em;
}

.sidebar ul {
  list-style: none;
  padding: 8px 12px;
  flex: 1;
}

.sidebar ul li { margin-bottom: 4px; }

.sidebar ul li a {
  text-decoration: none;
  color: #aeb4c2;
  font-size: 14.5px;
  font-weight: 500;
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 12px 16px;
  border-radius: 10px;
  position: relative;
  transition: background var(--trans), color var(--trans), padding-left var(--trans);
}

.sidebar ul li a:hover {
  background: rgba(255,92,0,.10);
  color: white;
  padding-left: 20px;
}

.sidebar ul li a.active {
  background: linear-gradient(135deg, var(--flame), var(--flame-dk));
  color: white;
  box-shadow: 0 4px 14px rgba(255,92,0,.35);
}

.sidebar-foot {
  padding: 18px 24px;
  font-size: 11px;
  color: #5b6070;
  border-top: 1px solid rgba(255,255,255,.06);
}

/* ── Main ───────────────────────────────────────────────────── */
.main {
  margin-left: 240px;
  padding: 32px 36px 60px;
  width: 100%;
}

.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 30px;
  flex-wrap: wrap;
  gap: 14px;
  animation: fadeDown .5s var(--trans) both;
}

.header-left { display: flex; flex-direction: column; gap: 4px; }

.eyebrow {
  font-size: 11px;
  font-weight: 600;
  letter-spacing: .12em;
  text-transform: uppercase;
  color: var(--flame);
}

.header h1 {
  font-family: 'Syne', sans-serif;
  font-size: 30px;
  font-weight: 800;
}

.admin-pill {
  display: flex;
  align-items: center;
  gap: 10px;
  background: var(--white);
  padding: 8px 16px 8px 8px;
  border-radius: 30px;
  box-shadow: var(--shadow-sm);
  border: 1.5px solid var(--line);
  font-size: 14px;
  font-weight: 600;
  color: var(--ink);
}

.admin-avatar {
  width: 32px; height: 32px;
  border-radius: 50%;
  background: linear-gradient(135deg, var(--flame), var(--flame-dk));
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-weight: 700;
  font-size: 13px;
}

/* ── Cards ──────────────────────────────────────────────────── */
.cards {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 18px;
  margin-bottom: 28px;
  animation: fadeUp .5s .1s var(--trans) both;
}

.card {
  background: var(--white);
  padding: 22px;
  border-radius: var(--radius);
  box-shadow: var(--shadow-sm);
  border: 1.5px solid var(--line);
  transition: transform var(--trans), box-shadow var(--trans);
  position: relative;
  overflow: hidden;
}

.card::before {
  content: "";
  position: absolute;
  top: 0; left: 0;
  width: 4px; height: 100%;
  background: linear-gradient(180deg, var(--flame), var(--flame-dk));
  opacity: 0;
  transition: opacity var(--trans);
}

.card:hover {
  transform: translateY(-4px);
  box-shadow: var(--shadow-md);
}

.card:hover::before { opacity: 1; }

.card-top {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 14px;
}

.card h3 {
  color: var(--muted);
  font-size: 12.5px;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: .06em;
}

.card-icon {
  width: 36px; height: 36px;
  border-radius: 10px;
  background: #fff3eb;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 17px;
}

.card h1 {
  font-family: 'Syne', sans-serif;
  color: var(--ink);
  font-size: 30px;
  font-weight: 800;
}

.card .trend {
  font-size: 12px;
  font-weight: 600;
  color: var(--green);
  margin-top: 6px;
}

/* ── Section ────────────────────────────────────────────────── */
.section {
  background: var(--white);
  border-radius: 18px;
  box-shadow: var(--shadow-md);
  border: 1.5px solid var(--line);
  margin-top: 24px;
  overflow: hidden;
  animation: fadeUp .5s .2s var(--trans) both;
}

.section-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 20px 24px 16px;
  border-bottom: 1.5px solid var(--line);
}

.section-header h2 {
  font-size: 16px;
  font-weight: 700;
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

.table-scroll { overflow-x: auto; }

table {
  width: 100%;
  border-collapse: collapse;
  min-width: 600px;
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
thead th:last-child { padding-right: 24px; }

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
}

td:first-child { padding-left: 24px; font-weight: 600; color: var(--muted); font-family:'Syne',sans-serif; }
td:last-child { padding-right: 24px; }

.status {
  display: inline-flex;
  align-items: center;
  gap: 5px;
  padding: 5px 13px;
  border-radius: 20px;
  font-size: 12.5px;
  font-weight: 700;
}

.status::before {
  content: "";
  width: 6px; height: 6px;
  border-radius: 50%;
  background: currentColor;
}

.delivered { background: #dcfce7; color: var(--green); }
.preparing { background: #fef3c7; color: var(--amber); }
.cancelled { background: #fee2e2; color: var(--red); }

.empty-row td {
  text-align: center;
  padding: 48px 24px;
  color: var(--muted);
  font-size: 14px;
}

/* ── Bottom grid ────────────────────────────────────────────── */
.top-restaurants {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 18px;
  margin-top: 24px;
}

.box {
  background: var(--white);
  padding: 22px 24px;
  border-radius: 18px;
  box-shadow: var(--shadow-md);
  border: 1.5px solid var(--line);
  animation: fadeUp .5s .3s var(--trans) both;
}

.box h2 {
  font-size: 16px;
  font-weight: 700;
  margin-bottom: 4px;
}

.box ul {
  list-style: none;
  margin-top: 10px;
}

.box li {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 12px 4px;
  border-bottom: 1px solid var(--line);
  font-size: 14px;
  font-weight: 500;
  transition: padding-left var(--trans);
}

.box li:hover { padding-left: 8px; color: var(--flame-dk); }

.box li:last-child { border-bottom: none; }

.rank-name {
  display: flex;
  align-items: center;
  gap: 10px;
}

.rank-num {
  width: 22px; height: 22px;
  border-radius: 6px;
  background: var(--surface);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 11px;
  font-weight: 700;
  color: var(--muted);
}

.rank-star {
  font-weight: 700;
  color: var(--ink);
  display: flex;
  align-items: center;
  gap: 4px;
}

.star-icon { color: #f59e0b; }

/* Revenue box */
.rev-row {
  display: flex;
  justify-content: space-between;
  align-items: flex-end;
  padding: 14px 0;
  border-bottom: 1px solid var(--line);
}

.rev-row:last-child { border-bottom: none; }

.rev-label {
  font-size: 13px;
  font-weight: 600;
  color: var(--muted);
  text-transform: uppercase;
  letter-spacing: .04em;
}

.rev-value {
  font-family: 'Syne', sans-serif;
  font-size: 26px;
  font-weight: 800;
  color: var(--ink);
}

.rev-value.up { color: var(--green); }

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

tbody tr:nth-child(1) { animation-delay: .05s; }
tbody tr:nth-child(2) { animation-delay: .10s; }
tbody tr:nth-child(3) { animation-delay: .15s; }
tbody tr:nth-child(4) { animation-delay: .20s; }
tbody tr:nth-child(5) { animation-delay: .25s; }
tbody tr:nth-child(6) { animation-delay: .30s; }
tbody tr:nth-child(7) { animation-delay: .35s; }
tbody tr:nth-child(8) { animation-delay: .40s; }

.cards .card:nth-child(1) { animation-delay: .05s; }
.cards .card:nth-child(2) { animation-delay: .10s; }
.cards .card:nth-child(3) { animation-delay: .15s; }
.cards .card:nth-child(4) { animation-delay: .20s; }

/* ── Responsive ─────────────────────────────────────────────── */
@media (max-width: 1000px) {
  .cards { grid-template-columns: repeat(2, 1fr); }
  .top-restaurants { grid-template-columns: 1fr; }
}

@media (max-width: 680px) {
  .sidebar { width: 72px; }
  .logo span.logo-text { display: none; }
  .sidebar ul li a span.link-text { display: none; }
  .main { margin-left: 72px; padding: 22px 16px 48px; }
  .cards { grid-template-columns: 1fr; }
}

</style>

</head>
<body>

<div class="sidebar">

<div class="logo"><span class="logo-text">FoodNest</span></div>

<ul>

<li><a href="#" class="active">🏠 <span class="link-text">Dashboard</span></a></li>

<li><a href="RestaurantManagement">🍴 <span class="link-text">Restaurants</span></a></li>

<li><a href="getUserServlet">👤 <span class="link-text">Users</span></a></li>

<li><a href="#">💳 <span class="link-text">Payments</span></a></li>

<li><a href="contact">📊 <span class="link-text">Reports</span></a></li>

<li><a href="#">⚙ <span class="link-text">Settings</span></a></li>

<li><a href="logout">🚪 <span class="link-text">Logout</span></a></li>

</ul>

<div class="sidebar-foot">FoodNest Admin v2.0</div>

</div>

<div class="main">

<div class="header">

<div class="header-left">
  <span class="eyebrow">Overview</span>
  <h1>Dashboard</h1>
</div>

<div class="admin-pill">
  <div class="admin-avatar">A</div>
  Welcome, Admin
</div>

</div>

<div class="cards">

<div class="card">
  <div class="card-top">
    <h3>Total Users</h3>
    <div class="card-icon">👤</div>
  </div>
  <h1><%= request.getAttribute("userCount") %></h1>
</div>

<div class="card">
  <div class="card-top">
    <h3>Restaurants</h3>
    <div class="card-icon">🍴</div>
  </div>
  <h1><%= request.getAttribute("restoCount") %></h1>
</div>

<div class="card">
  <div class="card-top">
    <h3>Total Orders</h3>
    <div class="card-icon">📦</div>
  </div>
  <h1><%= request.getAttribute("totalOrders") %></h1>
</div>

<div class="card">
  <div class="card-top">
    <h3>Total Revenue</h3>
    <div class="card-icon">💰</div>
  </div>
  <h1>&#8377;<%= request.getAttribute("totalRevenue") %></h1>
</div>

</div>

<div class="section">

<div class="section-header">
  <h2>Recent Orders</h2>
  <%
    List<Order> recentOrders =
      (List<Order>)request.getAttribute("recentOrders");
    int orderCount = (recentOrders != null) ? recentOrders.size() : 0;
  %>
  <span class="badge"><%= orderCount %> orders</span>
</div>

<div class="table-scroll">
<table>

<thead>
<tr>
<th>Order ID</th>
<th>Customer</th>
<th>Restaurant</th>
<th>Amount</th>
<th>Status</th>
</tr>
</thead>

<tbody>

<%

if(recentOrders != null && !recentOrders.isEmpty()){

for(Order order : recentOrders){

%>

<tr>

<td>#<%=order.getOrderId()%></td>

<td><%=order.getCustomerName()%></td>

<td><%=order.getRestaurantName()%></td>

<td>₹<%=order.getTotalAmount()%></td>

<td>

<span class="status <%=order.getStatus().toLowerCase()%>">

<%=order.getStatus()%>

</span>

</td>

</tr>

<%

}

} else {

%>

<tr class="empty-row">
  <td colspan="5">No recent orders to show.</td>
</tr>

<%
}
%>

</tbody>

</table>
</div>

</div>

<div class="top-restaurants">

<div class="box">

<h2>🏆 Top Restaurants</h2>

<ul>

<li>
  <span class="rank-name"><span class="rank-num">01</span> KFC</span>
  <span class="rank-star"><span class="star-icon">★</span> 4.5</span>
</li>

<li>
  <span class="rank-name"><span class="rank-num">02</span> Pizza Hut</span>
  <span class="rank-star"><span class="star-icon">★</span> 4.4</span>
</li>

<li>
  <span class="rank-name"><span class="rank-num">03</span> Burger King</span>
  <span class="rank-star"><span class="star-icon">★</span> 4.3</span>
</li>

<li>
  <span class="rank-name"><span class="rank-num">04</span> Domino's</span>
  <span class="rank-star"><span class="star-icon">★</span> 4.2</span>
</li>

<li>
  <span class="rank-name"><span class="rank-num">05</span> Subway</span>
  <span class="rank-star"><span class="star-icon">★</span> 4.1</span>
</li>

</ul>

</div>

<div class="box">

<h2>💰 Revenue Summary</h2>

<div class="rev-row">
  <span class="rev-label">This Month</span>
  <span class="rev-value up">&#8377;<%= request.getAttribute("totalRevenue") %></span>
</div>

<div class="rev-row">
  <span class="rev-label">Last Month</span>
  <span class="rev-value">&#8377;<%= request.getAttribute("totalRevenue") %></span>
</div>

</div>

</div>

</div>

</body>
</html>
