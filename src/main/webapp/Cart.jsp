<%@ page import="com.tap.Model.Cart" %>
<%@ page import="com.tap.Model.CartItem" %>

<%
Cart cart = (Cart)session.getAttribute("cart");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Cart — FoodNest</title>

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
  --red:      #dc2626;
  --radius:   18px;
  --shadow-sm: 0 2px 8px rgba(0,0,0,.06);
  --shadow-md: 0 6px 24px rgba(0,0,0,.10);
  --shadow-lg: 0 20px 56px rgba(15,17,23,.14);
  --trans: .22s cubic-bezier(.4,0,.2,1);
}

body {
  background: var(--surface);
  font-family: 'Inter', sans-serif;
  color: var(--ink);
  min-height: 100vh;
}

/* ── Header ─────────────────────────────────────────────────── */
.header {
  background: linear-gradient(135deg, var(--flame), var(--flame-dk));
  color: white;
  text-align: center;
  padding: 38px 20px 34px;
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
  font-size: 30px;
  font-weight: 800;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
}

.header .sub {
  font-size: 13.5px;
  opacity: .9;
  margin-top: 6px;
}

/* ── Container ──────────────────────────────────────────────── */
.container {
  width: 92%;
  max-width: 1100px;
  margin: -20px auto 60px;
  position: relative;
  z-index: 2;
}

.layout {
  display: grid;
  grid-template-columns: 1fr 380px;
  gap: 22px;
  align-items: start;
}

.items-col { display: flex; flex-direction: column; gap: 16px; }

/* ── Cart card ──────────────────────────────────────────────── */
.cart-card {
  background: var(--white);
  border-radius: var(--radius);
  padding: 20px;
  display: flex;
  gap: 18px;
  align-items: center;
  box-shadow: var(--shadow-sm);
  border: 1.5px solid var(--line);
  transition: transform var(--trans), box-shadow var(--trans);
  animation: cardIn .45s cubic-bezier(.16,1,.3,1) both;
}

.cart-card:hover {
  transform: translateY(-3px);
  box-shadow: var(--shadow-md);
}

.items-col .cart-card:nth-child(1) { animation-delay: .06s; }
.items-col .cart-card:nth-child(2) { animation-delay: .12s; }
.items-col .cart-card:nth-child(3) { animation-delay: .18s; }
.items-col .cart-card:nth-child(4) { animation-delay: .24s; }
.items-col .cart-card:nth-child(5) { animation-delay: .30s; }

.cart-image {
  width: 104px;
  height: 104px;
  object-fit: cover;
  border-radius: 14px;
  flex-shrink: 0;
  box-shadow: var(--shadow-sm);
}

.cart-info { flex: 1; min-width: 0; }

.item-name {
  font-family: 'Syne', sans-serif;
  font-size: 17px;
  font-weight: 700;
  color: var(--ink);
  margin-bottom: 3px;
}

.item-meta {
  font-size: 12.5px;
  color: var(--muted);
  font-weight: 500;
}

.price {
  color: var(--green-dk);
  font-size: 18px;
  font-weight: 700;
  margin-top: 8px;
  font-family: 'Syne', sans-serif;
}

.qty-container {
  display: flex;
  align-items: center;
  gap: 14px;
  margin-top: 12px;
}

.qty-container form { display: contents; }

.qty-btn {
  width: 34px;
  height: 34px;
  border: 1.5px solid var(--line);
  border-radius: 50%;
  cursor: pointer;
  color: var(--flame-dk);
  font-size: 17px;
  font-weight: 700;
  background: var(--white);
  display: flex;
  align-items: center;
  justify-content: center;
  transition: transform var(--trans), box-shadow var(--trans), background var(--trans), border-color var(--trans);
}

.qty-btn:hover {
  background: linear-gradient(135deg, var(--flame), var(--flame-dk));
  color: white;
  border-color: transparent;
  box-shadow: 0 4px 12px rgba(255,92,0,.30);
  transform: translateY(-1px);
}

.qty-btn:active { transform: scale(.92); }

.qty {
  font-size: 16px;
  font-weight: 700;
  font-family: 'Syne', sans-serif;
  min-width: 18px;
  text-align: center;
}

/* ── Summary card (sticky sidebar) ─────────────────────────── */
.summary {
  background: var(--white);
  padding: 26px 26px 24px;
  border-radius: var(--radius);
  box-shadow: var(--shadow-md);
  border: 1.5px solid var(--line);
  position: sticky;
  top: 24px;
  animation: cardIn .5s .15s cubic-bezier(.16,1,.3,1) both;
}

.summary h2 {
  font-family: 'Syne', sans-serif;
  font-size: 17px;
  font-weight: 700;
  margin-bottom: 16px;
}

.summary-row {
  display: flex;
  justify-content: space-between;
  font-size: 14px;
  color: var(--muted);
  padding: 9px 0;
  border-bottom: 1px solid var(--line);
}

.total {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 22px;
  font-weight: 800;
  font-family: 'Syne', sans-serif;
  color: var(--ink);
  margin: 16px 0 20px;
}

.total span:last-child { color: var(--flame-dk); }

.checkout-btn {
  width: 100%;
  padding: 16px;
  border: none;
  border-radius: 14px;
  cursor: pointer;
  color: white;
  font-size: 16px;
  font-weight: 700;
  font-family: inherit;
  background: linear-gradient(135deg, var(--flame), var(--flame-dk));
  box-shadow: 0 8px 22px rgba(255,92,0,.32);
  transition: transform var(--trans), box-shadow var(--trans);
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
}

.checkout-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 12px 28px rgba(255,92,0,.40);
}

.checkout-btn:active { transform: translateY(0) scale(.98); }

.add-more-btn {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 7px;
  margin-top: 12px;
  padding: 14px;
  border: 1.5px solid var(--line);
  border-radius: 14px;
  text-decoration: none;
  color: var(--ink);
  font-size: 14.5px;
  font-weight: 600;
  background: var(--white);
  transition: transform var(--trans), box-shadow var(--trans), border-color var(--trans), background var(--trans);
  cursor: pointer;
}

.add-more-btn:hover {
  transform: translateY(-2px);
  box-shadow: var(--shadow-sm);
  border-color: var(--green);
  background: #f0fdf4;
  color: var(--green-dk);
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
  color: var(--ink);
  margin-bottom: 8px;
}

.empty .empty-sub {
  font-size: 14px;
  color: var(--muted);
}

/* ── Error toast ────────────────────────────────────────────── */
.error-toast {
  background: #fee2e2;
  color: var(--red);
  padding: 16px 20px;
  margin: 20px auto;
  max-width: 1100px;
  border-radius: 14px;
  text-align: center;
  font-weight: 600;
  font-size: 14px;
  border: 1.5px solid #fecaca;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  animation: shakeIn .4s cubic-bezier(.36,.07,.19,.97) both;
}

@keyframes shakeIn {
  0%   { opacity: 0; transform: translateY(-10px); }
  60%  { opacity: 1; transform: translateX(4px); }
  80%  { transform: translateX(-3px); }
  100% { transform: translateX(0); }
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

/* ── Responsive ─────────────────────────────────────────────── */
@media (max-width: 800px) {
  .layout { grid-template-columns: 1fr; }
  .summary { position: static; }
}

@media (max-width: 500px) {
  .cart-card { flex-direction: column; align-items: flex-start; }
  .cart-image { width: 100%; height: 160px; }
}

</style>

</head>
<body>

<div class="header">
  <div class="header-content">
    <span class="eyebrow">FoodNest</span>
    <h1>🛒 My Cart</h1>
    <p class="sub">Review your items before checkout</p>
  </div>
</div>

<div class="container">

<%
if(cart!=null && !cart.isEmpty()){
%>

<div class="layout">

<div class="items-col">

<%
    for(CartItem item : cart.getItems()){
%>

<div class="cart-card">

    <img
    src="<%=item.getImagePath()%>"
    class="cart-image"
    alt="<%=item.getItemName()%>">

    <div class="cart-info">

        <div class="item-name"><%= item.getItemName() %></div>
        <div class="item-meta">Menu ID #<%=item.getMenuId()%></div>

        <div class="price">

            ₹ <%=item.getPrice()%>

        </div>

        <div class="qty-container">

            <form action="Addcart" method="post">

                <input
                type="hidden"
                name="menuId"
                value="<%=item.getMenuId()%>">
                
                <input
                type="hidden"
                name="action"
                value="minus">

                <button
                type="submit"
                class="qty-btn">

                    -

                </button>

            </form>

            <span class="qty">

                <%=item.getQuantity()%>

            </span>

            <form action="Addcart" method="post">

                <input
                type="hidden"
                name="menuId"
                value="<%=item.getMenuId()%>">
                
                <input
                type="hidden"
                name="action"
                value="plus">


                <button
                type="submit"
                class="qty-btn">

                    +

                </button>

            </form>

        </div>

    </div>

</div>

<%
    }
%>

</div><!-- /items-col -->

<div class="summary">

    <h2>Order Summary</h2>

    <div class="summary-row">
        <span>Items</span>
        <span><%= cart.getItems().size() %></span>
    </div>

    <div class="summary-row">
        <span>Delivery</span>
        <span style="color:var(--green-dk);font-weight:600;">Calculated at checkout</span>
    </div>

    <div class="total">

        <span>Total</span>
        <span>₹ <%=cart.getTotalAmount()%></span>

    </div>

    <form action="Checkout" method="get">
        <button type="submit" class="checkout-btn">
            Proceed To Checkout →
        </button>
    </form>

    <a href="menu?RestaurantId=<%= session.getAttribute("restaurantId") %>"
       class="add-more-btn">
        + Add More Items
    </a>

</div><!-- /summary -->

</div><!-- /layout -->

<% session.setAttribute("cart", cart); %>

<%
}
else{
%>

<div class="empty">
    <span class="empty-icon">🛒</span>
    <div class="empty-title">Your cart is empty</div>
    <div class="empty-sub">Browse restaurants and add something delicious.</div>
</div>

<%
}
%>

</div>

<%
String cartError =
    (String)session.getAttribute("cartError");

if(cartError != null){
%>

<div class="error-toast">
    ⚠️ <%= cartError %>
</div>

<%
session.removeAttribute("cartError");
}
%>

</body>
</html>
