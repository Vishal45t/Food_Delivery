<%@ page import="java.util.List" %>
<%@ page import="com.tap.Model.User" %>

<%
List<User> users = (List<User>) request.getAttribute("users");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Manage Users — FoodNest</title>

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
  --red:      #dc2626;
  --red-dk:   #b91c1c;
  --radius:   16px;
  --shadow-sm: 0 2px 8px rgba(0,0,0,.06);
  --shadow-md: 0 6px 24px rgba(0,0,0,.10);
  --trans: .22s cubic-bezier(.4,0,.2,1);
}

body {
  background: var(--surface);
  font-family: 'Inter', sans-serif;
  color: var(--ink);
  padding: 36px 28px 60px;
}

.container {
  max-width: 1300px;
  margin: auto;
}

/* ── Page head ──────────────────────────────────────────────── */
.page-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  flex-wrap: wrap;
  gap: 14px;
  margin-bottom: 28px;
  animation: fadeDown .5s var(--trans) both;
}

.page-head-left { display: flex; flex-direction: column; gap: 4px; }

.eyebrow {
  font-size: 11px;
  font-weight: 600;
  letter-spacing: .12em;
  text-transform: uppercase;
  color: var(--flame);
}

h2 {
  font-family: 'Syne', sans-serif;
  font-size: 28px;
  font-weight: 800;
  color: var(--ink);
  text-align: left;
  display: flex;
  align-items: center;
  gap: 10px;
}

.badge {
  background: var(--white);
  color: var(--muted);
  font-size: 12.5px;
  font-weight: 600;
  padding: 7px 16px;
  border-radius: 20px;
  border: 1.5px solid var(--line);
  box-shadow: var(--shadow-sm);
}

/* ── Table card ─────────────────────────────────────────────── */
.table-card {
  background: var(--white);
  border-radius: 18px;
  box-shadow: var(--shadow-md);
  border: 1.5px solid var(--line);
  overflow: hidden;
  animation: fadeUp .5s .1s var(--trans) both;
}

.table-scroll { overflow-x: auto; }

table {
  width: 100%;
  border-collapse: collapse;
  min-width: 880px;
}

thead th {
  background: var(--surface);
  color: var(--muted);
  font-size: 11px;
  font-weight: 700;
  text-transform: uppercase;
  letter-spacing: .08em;
  padding: 14px 16px;
  text-align: left;
  border-bottom: 1.5px solid var(--line);
  white-space: nowrap;
}

thead th:first-child { padding-left: 24px; }
thead th:last-child { padding-right: 24px; text-align: center; }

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
td:last-child { padding-right: 24px; text-align: center; }

.cell-id {
  font-family: 'Syne', sans-serif;
  font-weight: 700;
  font-size: 13px;
  color: var(--muted);
}

/* Name with avatar */
.user-cell {
  display: flex;
  align-items: center;
  gap: 11px;
}

.user-avatar {
  width: 34px; height: 34px;
  border-radius: 50%;
  background: linear-gradient(135deg, var(--flame), var(--flame-dk));
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-weight: 700;
  font-size: 13px;
  flex-shrink: 0;
}

.cell-name { font-weight: 600; font-size: 14.5px; }

.cell-email { color: var(--muted); font-size: 13.5px; }

.cell-phone {
  font-size: 13.5px;
  color: var(--ink);
  white-space: nowrap;
}

.cell-address {
  max-width: 220px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  font-size: 13px;
  color: var(--muted);
}

/* Delete button */
.deleteBtn {
  background: #fee2e2;
  color: var(--red-dk);
  padding: 8px 16px;
  border: none;
  border-radius: 8px;
  cursor: pointer;
  font-weight: 600;
  font-size: 12.5px;
  font-family: inherit;
  display: inline-flex;
  align-items: center;
  gap: 5px;
  transition: transform var(--trans), box-shadow var(--trans), filter var(--trans);
}

.deleteBtn:hover {
  transform: translateY(-2px);
  box-shadow: var(--shadow-sm);
  filter: brightness(1.05);
}

.deleteBtn:active { transform: scale(.95); }

/* stagger rows */
tbody tr:nth-child(1)  { animation-delay: .04s; }
tbody tr:nth-child(2)  { animation-delay: .08s; }
tbody tr:nth-child(3)  { animation-delay: .12s; }
tbody tr:nth-child(4)  { animation-delay: .16s; }
tbody tr:nth-child(5)  { animation-delay: .20s; }
tbody tr:nth-child(6)  { animation-delay: .24s; }
tbody tr:nth-child(7)  { animation-delay: .28s; }
tbody tr:nth-child(8)  { animation-delay: .32s; }
tbody tr:nth-child(9)  { animation-delay: .36s; }
tbody tr:nth-child(10) { animation-delay: .40s; }

/* ── Empty state ────────────────────────────────────────────── */
.empty-state {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 72px 24px;
  gap: 10px;
}

.empty-icon {
  font-size: 50px;
  line-height: 1;
  filter: grayscale(.3);
}

.empty-title {
  font-family: 'Syne', sans-serif;
  font-size: 19px;
  font-weight: 800;
  color: var(--ink);
}

.empty-sub {
  font-size: 13.5px;
  color: var(--muted);
}

/* ── Animations ─────────────────────────────────────────────── */
@keyframes fadeDown {
  from { opacity: 0; transform: translateY(-16px); }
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

@media (max-width: 680px) {
  body { padding: 22px 14px 48px; }
}

</style>

</head>

<body>

<div class="container">

<div class="page-head">
  <div class="page-head-left">
    <span class="eyebrow">FoodNest Admin</span>
    <h2>👥 Manage Users</h2>
  </div>

  <%
    int userCount = (users != null) ? users.size() : 0;
  %>
  <span class="badge"><%= userCount %> users</span>
</div>

<div class="table-card">
<div class="table-scroll">

<%
if(users!=null && !users.isEmpty()){
%>

<table>

<thead>
<tr>
    <th>User ID</th>
    <th>Name</th>
    <th>Email</th>
    <th>Phone</th>
    <th>Address</th>
    <th>Action</th>
</tr>
</thead>

<tbody>

<%
for(User user : users){
%>

<tr>

<td><span class="cell-id">#<%=user.getUserId()%></span></td>

<td>
  <div class="user-cell">
    <div class="user-avatar"><%= user.getUsername() != null && user.getUsername().length() > 0 ? user.getUsername().substring(0,1).toUpperCase() : "U" %></div>
    <span class="cell-name"><%=user.getUsername()%></span>
  </div>
</td>

<td><span class="cell-email"><%=user.getEmail()%></span></td>

<td><span class="cell-phone"><%=user.getPhone()%></span></td>

<td><span class="cell-address" title="<%=user.getAddress()%>"><%=user.getAddress()%></span></td>

<td>

<form action="getUserServlet" method="post" onsubmit="return confirm('Delete this user? This cannot be undone.');">

<input type="hidden" name="userId"
value="<%=user.getUserId()%>">

<button type="submit" class="deleteBtn">🗑 Delete</button>

</form>

</td>

</tr>

<%
}
%>

</tbody>

</table>

<%
}
else{
%>

<div class="empty-state">
  <span class="empty-icon">👥</span>
  <span class="empty-title">No users found</span>
  <span class="empty-sub">Registered users will appear here.</span>
</div>

<%
}
%>

</div>
</div>

</div>

</body>
</html>
