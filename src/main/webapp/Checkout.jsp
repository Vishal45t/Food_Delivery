<%@ page import="com.tap.Model.Cart"%>
<%@ page import="com.tap.Model.CartItem"%>

<%
Cart cart = (Cart)session.getAttribute("cart");

double total = 0;
double gst = 0;
double grand = 0;
int restaurantId = 0;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Checkout — FoodNest</title>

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
  --muted:    #6b7280;
  --line:     #e8eaf0;
  --surface:  #f7f8fc;
  --white:    #ffffff;
  --green:    #16a34a;
  --green-dk: #15803d;
  --radius:   18px;
  --shadow-sm: 0 2px 8px rgba(0,0,0,.06);
  --shadow-md: 0 6px 24px rgba(0,0,0,.10);
  --shadow-lg: 0 20px 56px rgba(15,17,23,.14);
  --trans: .22s cubic-bezier(.4,0,.2,1);
}

body {
  font-family: 'Inter', sans-serif;
  background: var(--surface);
  margin: 0;
  color: var(--ink);
  min-height: 100vh;
}

/* ── Header ─────────────────────────────────────────────────── */
.header {
  background: linear-gradient(135deg, var(--flame), var(--flame-dk));
  color: white;
  text-align: center;
  padding: 38px 20px 70px;
  position: relative;
  overflow: hidden;
  animation: fadeDown .5s var(--trans) both;
}

.header::before {
  content: "";
  position: absolute;
  inset: 0;
  background:
    radial-gradient(circle at 15% 20%, rgba(255,255,255,.14), transparent 40%),
    radial-gradient(circle at 85% 80%, rgba(255,255,255,.10), transparent 45%);
}

.header-content { position: relative; z-index: 1; }

.header .eyebrow {
  font-size: 11px;
  font-weight: 700;
  letter-spacing: .16em;
  text-transform: uppercase;
  opacity: .85;
  display: block;
  margin-bottom: 6px;
}

.header h1 {
  font-family: 'Syne', sans-serif;
  font-size: 28px;
  font-weight: 800;
}

/* ── Stepper ────────────────────────────────────────────────── */
.stepper {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
  margin-top: 18px;
  position: relative;
  z-index: 1;
}

.step {
  display: flex;
  align-items: center;
  gap: 7px;
  font-size: 12.5px;
  font-weight: 600;
  opacity: .65;
}

.step.active { opacity: 1; }

.step-dot {
  width: 22px; height: 22px;
  border-radius: 50%;
  background: rgba(255,255,255,.2);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 11px;
  font-weight: 700;
}

.step.active .step-dot { background: white; color: var(--flame-dk); }

.step-line {
  width: 30px; height: 2px;
  background: rgba(255,255,255,.3);
}

/* ── Container ──────────────────────────────────────────────── */
.container {
  width: 92%;
  max-width: 1200px;
  margin: -42px auto 60px;
  position: relative;
  z-index: 2;
}

.layout-form { display: flex; width: 100%; gap: 20px; align-items: flex-start; }

.left, .right {
  background: var(--white);
  padding: 26px 28px;
  border-radius: var(--radius);
  box-shadow: var(--shadow-md);
  border: 1.5px solid var(--line);
}

.left { flex: 1; animation: cardIn .5s cubic-bezier(.16,1,.3,1) both; }

.right {
  width: 400px;
  flex-shrink: 0;
  position: sticky;
  top: 24px;
  animation: cardIn .5s .12s cubic-bezier(.16,1,.3,1) both;
}

.section-title {
  font-family: 'Syne', sans-serif;
  font-size: 18px;
  font-weight: 700;
  margin-bottom: 6px;
  display: flex;
  align-items: center;
  gap: 8px;
}

.section-sub {
  font-size: 13px;
  color: var(--muted);
  margin-bottom: 18px;
}

/* ── Fields ─────────────────────────────────────────────────── */
.field { margin-bottom: 16px; }

label {
  display: block;
  font-size: 12.5px;
  font-weight: 600;
  color: var(--muted);
  text-transform: uppercase;
  letter-spacing: .04em;
  margin-bottom: 7px;
}

input,
textarea,
select {
  width: 100%;
  padding: 12px 14px;
  border: 1.5px solid var(--line);
  border-radius: 11px;
  font-size: 14.5px;
  font-family: inherit;
  color: var(--ink);
  background: var(--surface);
  outline: none;
  transition: border-color var(--trans), box-shadow var(--trans), background var(--trans);
}

textarea { resize: vertical; min-height: 90px; }

input:hover, textarea:hover, select:hover { border-color: #d7dae3; }

input:focus, textarea:focus, select:focus {
  border-color: var(--flame);
  background: var(--white);
  box-shadow: 0 0 0 4px rgba(255,92,0,.12);
}

input::placeholder, textarea::placeholder { color: #a3a8b5; }

select { cursor: pointer; appearance: none;
  background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='14' height='14' viewBox='0 0 24 24' fill='none' stroke='%236b7280' stroke-width='2.5'%3E%3Cpolyline points='6 9 12 15 18 9'%3E%3C/polyline%3E%3C/svg%3E");
  background-repeat: no-repeat;
  background-position: right 14px center;
  padding-right: 38px;
}

/* ── Order items list ───────────────────────────────────────── */
.items-list { margin-top: 6px; }

.item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  border-bottom: 1px solid var(--line);
  padding: 14px 2px;
  animation: rowIn .4s cubic-bezier(.16,1,.3,1) both;
}

.item:last-of-type { border-bottom: none; }

.items-list .item:nth-child(1) { animation-delay: .05s; }
.items-list .item:nth-child(2) { animation-delay: .10s; }
.items-list .item:nth-child(3) { animation-delay: .15s; }
.items-list .item:nth-child(4) { animation-delay: .20s; }
.items-list .item:nth-child(5) { animation-delay: .25s; }

.item-name {
  font-weight: 600;
  font-size: 14.5px;
  color: var(--ink);
}

.item-meta {
  font-size: 12.5px;
  color: var(--muted);
  margin-top: 2px;
}

.item-sub {
  font-weight: 700;
  font-family: 'Syne', sans-serif;
  color: var(--ink);
  font-size: 15px;
}

/* ── Bill summary ───────────────────────────────────────────── */
.row {
  display: flex;
  justify-content: space-between;
  margin: 12px 0;
  font-size: 14px;
  color: var(--muted);
}

.row.grand {
  font-size: 21px;
  font-weight: 800;
  font-family: 'Syne', sans-serif;
  color: var(--ink);
  margin: 18px 0 22px;
}

.row.grand span:last-child { color: var(--flame-dk); }

.divider {
  border: none;
  border-top: 1.5px solid var(--line);
  margin: 14px 0;
}

.free-tag {
  color: var(--green-dk);
  font-weight: 700;
  font-size: 12.5px;
  background: #dcfce7;
  padding: 3px 10px;
  border-radius: 20px;
}

.btn {
  width: 100%;
  padding: 16px;
  border: none;
  border-radius: 14px;
  background: linear-gradient(135deg, var(--flame), var(--flame-dk));
  color: white;
  font-size: 16px;
  font-weight: 700;
  font-family: inherit;
  cursor: pointer;
  box-shadow: 0 8px 22px rgba(255,92,0,.32);
  transition: transform var(--trans), box-shadow var(--trans);
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
}

.btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 12px 28px rgba(255,92,0,.40);
}

.btn:active { transform: translateY(0) scale(.98); }

.secure-note {
  text-align: center;
  font-size: 12px;
  color: var(--muted);
  margin-top: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 5px;
}

/* ── Empty state ────────────────────────────────────────────── */
.empty {
  text-align: center;
  margin: 80px auto;
  max-width: 360px;
  padding: 48px 32px;
  background: var(--white);
  border-radius: var(--radius);
  box-shadow: var(--shadow-md);
  border: 1.5px solid var(--line);
  animation: cardIn .5s cubic-bezier(.16,1,.3,1) both;
}

.empty .empty-icon {
  font-size: 56px;
  margin-bottom: 14px;
  display: block;
}

.empty .empty-title {
  font-family: 'Syne', sans-serif;
  font-size: 21px;
  font-weight: 800;
}

/* ── Animations ─────────────────────────────────────────────── */
@keyframes fadeDown {
  from { opacity: 0; transform: translateY(-18px); }
  to   { opacity: 1; transform: translateY(0); }
}

@keyframes cardIn {
  from { opacity: 0; transform: translateY(20px); }
  to   { opacity: 1; transform: translateY(0); }
}

@keyframes rowIn {
  from { opacity: 0; transform: translateX(-8px); }
  to   { opacity: 1; transform: translateX(0); }
}

/* ── Responsive ─────────────────────────────────────────────── */
@media (max-width: 880px) {
  .layout-form { flex-direction: column; }
  .right { width: 100%; position: static; }
  .container { margin-top: -30px; }
}

</style>

</head>

<body>

<div class="header">
  <div class="header-content">
    <span class="eyebrow">FoodNest</span>
    <h1>🍽 Checkout</h1>

    <div class="stepper">
      <div class="step"><div class="step-dot">✓</div> Cart</div>
      <div class="step-line"></div>
      <div class="step active"><div class="step-dot">2</div> Details</div>
      <div class="step-line"></div>
      <div class="step"><div class="step-dot">3</div> Confirm</div>
    </div>
  </div>
</div>

<%
if(cart!=null && !cart.isEmpty()){
%>

<div class="container">

<form action="PlaceOrder" method="post" class="layout-form">

<div class="left">

<div class="section-title">📍 Delivery Details</div>
<div class="section-sub">Tell us where to send your order</div>

<div class="field">
<label>Full Name</label>
<input
type="text"
name="name"
placeholder="Your full name"
required>
</div>

<div class="field">
<label>Phone Number</label>
<input
type="tel"
name="phone"
placeholder="10-digit mobile number"
required>
</div>

<div class="field">
<label>Delivery Address</label>
<textarea
name="address"
rows="4"
placeholder="House no., street, area, city"
required></textarea>
</div>

<div class="field">
<label>Payment Mode</label>

<select
name="paymentMode"
required>

<option value="">Select Payment</option>

<option value="Cash">Cash on Delivery</option>

<option value="UPI">UPI</option>

<option value="Card">Card</option>

<option value="NetBanking">Net Banking</option>

</select>
</div>

<div class="section-title" style="margin-top:8px;">🧾 Order Items</div>
<div class="section-sub">Double-check what's in your order</div>

<div class="items-list">

<%
for(CartItem item : cart.getItems()){

    restaurantId = item.getRestaurantId();

    double sub =
            item.getPrice()*item.getQuantity();

    total += sub;
%>

<div class="item">

<div>

<div class="item-name"><%=item.getItemName()%></div>

<div class="item-meta">Qty <%=item.getQuantity()%> · ₹ <%=item.getPrice()%> each</div>

</div>

<div class="item-sub">

₹ <%=String.format("%.2f",sub)%>

</div>

</div>

<%
}

gst = total*0.05;

grand = total+gst;
%>

</div><!-- /items-list -->

<input
type="hidden"
name="restaurantId"
value="<%=restaurantId%>">

<input
type="hidden"
name="grandTotal"
value="<%=grand%>">

</div><!-- /left -->



<div class="right">

<div class="section-title">💳 Bill Summary</div>

<div style="margin-top:14px;">

<div class="row">

<span>Items Total</span>

<span>₹ <%=String.format("%.2f",total)%></span>

</div>

<div class="row">

<span>GST (5%)</span>

<span>₹ <%=String.format("%.2f",gst)%></span>

</div>

<div class="row">

<span>Delivery Charge</span>

<span class="free-tag">FREE</span>

</div>

<hr class="divider">

<div class="row grand">

<span>Grand Total</span>

<span>₹ <%=String.format("%.2f",grand)%></span>

</div>

<button
type="submit"
class="btn">

Place Order →

</button>

<div class="secure-note">🔒 Your details are kept secure</div>

</div>

</div><!-- /right -->

</form>

</div><!-- /container -->

<%
}
else{
%>

<div class="container">
<div class="empty">
    <span class="empty-icon">🛒</span>
    <div class="empty-title">Cart is Empty</div>
</div>
</div>

<%
}
%>

</body>
</html>
