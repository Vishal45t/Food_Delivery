<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="com.tap.Model.Restaurant"%>

<%
Restaurant restaurant = (Restaurant)request.getAttribute("restaurant");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Edit Restaurant — FoodNest</title>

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
  --red-dk:   #b91c1c;
  --radius:   16px;
  --shadow-sm: 0 2px 8px rgba(0,0,0,.06);
  --shadow-md: 0 6px 24px rgba(0,0,0,.10);
  --shadow-lg: 0 24px 64px rgba(15,17,23,.16);
  --trans: .22s cubic-bezier(.4,0,.2,1);
}

body {
  font-family: 'Inter', sans-serif;
  color: var(--ink);
  background:
    radial-gradient(circle at 12% 18%, rgba(255,92,0,.10), transparent 42%),
    radial-gradient(circle at 88% 82%, rgba(255,92,0,.07), transparent 45%),
    var(--surface);
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  padding: 32px 16px;
}

/* ── Card ───────────────────────────────────────────────────── */
.container {
  width: 100%;
  max-width: 680px;
  background: var(--white);
  border-radius: 22px;
  box-shadow: var(--shadow-lg);
  border: 1.5px solid var(--line);
  overflow: hidden;
  animation: cardIn .5s cubic-bezier(.16,1,.3,1) both;
}

@keyframes cardIn {
  from { opacity: 0; transform: translateY(28px) scale(.97); }
  to   { opacity: 1; transform: translateY(0) scale(1); }
}

/* Header band */
.form-header {
  background: linear-gradient(135deg, var(--flame), var(--flame-dk));
  padding: 30px 36px 26px;
  color: white;
  position: relative;
  overflow: hidden;
}

.form-header::after {
  content: "🍴";
  position: absolute;
  right: -10px;
  bottom: -22px;
  font-size: 110px;
  opacity: .12;
  transform: rotate(-12deg);
}

.eyebrow {
  font-size: 11px;
  font-weight: 700;
  letter-spacing: .14em;
  text-transform: uppercase;
  opacity: .85;
  margin-bottom: 6px;
  display: block;
}

.form-header h1 {
  font-family: 'Syne', sans-serif;
  font-size: 27px;
  font-weight: 800;
  letter-spacing: -.01em;
  position: relative;
  z-index: 1;
}

.form-header p {
  margin-top: 6px;
  font-size: 13.5px;
  opacity: .9;
  font-weight: 400;
  position: relative;
  z-index: 1;
}

/* Body */
.form-body { padding: 30px 36px 34px; }

/* Image preview */
.image-preview {
  text-align: center;
  margin-bottom: 24px;
  animation: fieldIn .45s .05s cubic-bezier(.16,1,.3,1) both;
}

.image-preview-frame {
  display: inline-block;
  position: relative;
  border-radius: 16px;
  overflow: hidden;
  box-shadow: var(--shadow-md);
  border: 3px solid var(--white);
  outline: 1.5px solid var(--line);
}

.image-preview img {
  width: 280px;
  height: 170px;
  object-fit: cover;
  display: block;
}

.image-preview-tag {
  position: absolute;
  top: 10px;
  left: 10px;
  background: rgba(15,17,23,.7);
  backdrop-filter: blur(4px);
  color: white;
  font-size: 11px;
  font-weight: 600;
  padding: 4px 10px;
  border-radius: 20px;
  letter-spacing: .03em;
}

.field {
  margin-bottom: 18px;
  animation: fieldIn .45s cubic-bezier(.16,1,.3,1) both;
}

.field label {
  display: block;
  font-size: 12.5px;
  font-weight: 600;
  color: var(--muted);
  text-transform: uppercase;
  letter-spacing: .04em;
  margin-bottom: 7px;
}

.input-wrap { position: relative; }

.input-wrap .field-icon {
  position: absolute;
  left: 14px;
  top: 50%;
  transform: translateY(-50%);
  font-size: 15px;
  pointer-events: none;
  opacity: .55;
}

input[type="text"],
input[type="number"] {
  width: 100%;
  padding: 13px 14px 13px 40px;
  border: 1.5px solid var(--line);
  border-radius: 11px;
  font-size: 14.5px;
  font-family: inherit;
  color: var(--ink);
  background: var(--surface);
  outline: none;
  transition: border-color var(--trans), box-shadow var(--trans), background var(--trans);
}

input[type="text"]:hover,
input[type="number"]:hover { border-color: #d7dae3; }

input[type="text"]:focus,
input[type="number"]:focus {
  border-color: var(--flame);
  background: var(--white);
  box-shadow: 0 0 0 4px rgba(255,92,0,.12);
}

/* two-column row */
.row-2 {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 14px;
}

/* Stagger field entrance */
.field:nth-of-type(2) { animation-delay: .08s; }
.field:nth-of-type(3) { animation-delay: .13s; }
.row-2 { animation-delay: .18s; }
.field:nth-of-type(5) { animation-delay: .23s; }
.field:nth-of-type(6) { animation-delay: .28s; }

@keyframes fieldIn {
  from { opacity: 0; transform: translateY(10px); }
  to   { opacity: 1; transform: translateY(0); }
}

/* ── Buttons ────────────────────────────────────────────────── */
.buttons {
  display: flex;
  gap: 12px;
  margin-top: 26px;
  animation: fieldIn .45s .34s cubic-bezier(.16,1,.3,1) both;
}

button, .cancel {
  flex: 1;
  padding: 15px;
  border: none;
  border-radius: 12px;
  font-size: 15px;
  font-weight: 700;
  font-family: inherit;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  text-decoration: none;
  transition: transform var(--trans), box-shadow var(--trans), filter var(--trans);
}

.save {
  background: linear-gradient(135deg, var(--green), var(--green-dk));
  color: white;
  box-shadow: 0 8px 22px rgba(22,163,74,.28);
}

.save:hover {
  transform: translateY(-2px);
  box-shadow: 0 12px 28px rgba(22,163,74,.36);
  filter: brightness(1.04);
}

.save:active { transform: translateY(0) scale(.98); }

.cancel {
  background: var(--white);
  color: var(--red-dk);
  border: 1.5px solid var(--line);
}

.cancel:hover {
  background: #fee2e2;
  border-color: #fecaca;
  transform: translateY(-2px);
  box-shadow: var(--shadow-sm);
}

.cancel:active { transform: translateY(0) scale(.98); }

@media (max-width: 480px) {
  .form-header, .form-body { padding-left: 22px; padding-right: 22px; }
  .row-2 { grid-template-columns: 1fr; }
  .buttons { flex-direction: column; }
  .image-preview img { width: 100%; max-width: 280px; }
}

</style>

<script>
function updatePreview() {
  var url = document.getElementById('imagePath').value;
  var img = document.getElementById('previewImg');
  if (url) { img.src = url; }
}
</script>

</head>

<body>

<div class="container">

  <div class="form-header">
    <span class="eyebrow">FoodNest Admin</span>
    <h1>🍴 Edit Restaurant</h1>
    <p>Update details for <%=restaurant.getName()%></p>
  </div>

  <div class="form-body">

  <form action="UpdateRestaurantServlet" method="post">

  <input
  type="hidden"
  name="id"
  value="<%=restaurant.getRestaurantId()%>">

  <div class="image-preview">
    <div class="image-preview-frame">
      <span class="image-preview-tag">Current Image</span>
      <img id="previewImg" src="<%=restaurant.getImagePath()%>" alt="<%=restaurant.getName()%>">
    </div>
  </div>

  <div class="field">
  <label>Restaurant Name</label>
  <div class="input-wrap">
    <span class="field-icon">🏪</span>
    <input
    type="text"
    name="name"
    value="<%=restaurant.getName()%>"
    required>
  </div>
  </div>

  <div class="field">
  <label>Cuisine Type</label>
  <div class="input-wrap">
    <span class="field-icon">🍱</span>
    <input
    type="text"
    name="cuisine"
    value="<%=restaurant.getCuisineType()%>"
    required>
  </div>
  </div>

  <div class="row-2">

    <div class="field">
    <label>Delivery Time</label>
    <div class="input-wrap">
      <span class="field-icon">⏱️</span>
      <input
      type="number"
      name="deliveryTime"
      value="<%=restaurant.getDeliveryTime()%>"
      min="1"
      required>
    </div>
    </div>

    <div class="field">
    <label>Rating</label>
    <div class="input-wrap">
      <span class="field-icon">⭐</span>
      <input
      type="number"
      step="0.1"
      min="0"
      max="5"
      name="rating"
      value="<%=restaurant.getRating()%>"
      required>
    </div>
    </div>

  </div>

  <div class="field">
  <label>Address</label>
  <div class="input-wrap">
    <span class="field-icon">📍</span>
    <input
    type="text"
    name="address"
    value="<%=restaurant.getAddress()%>"
    required>
  </div>
  </div>

  <div class="field">
  <label>Image URL</label>
  <div class="input-wrap">
    <span class="field-icon">🖼️</span>
    <input
    type="text"
    id="imagePath"
    name="imagePath"
    value="<%=restaurant.getImagePath()%>"
    oninput="updatePreview()"
    required>
  </div>
  </div>

  <div class="buttons">

  <button
  class="save"
  type="submit">

  💾 Update Restaurant

  </button>

  <a
  href="RestaurantManagement"
  class="cancel">

  ✕ Cancel

  </a>

  </div>

  </form>

  </div>

</div>

</body>
</html>
