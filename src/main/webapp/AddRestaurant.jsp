<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Add Restaurant — FoodNest</title>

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
  --radius:   16px;
  --shadow-sm: 0 2px 8px rgba(0,0,0,.06);
  --shadow-md: 0 6px 24px rgba(0,0,0,.10);
  --shadow-lg: 0 24px 64px rgba(15,17,23,.16);
  --trans: .22s cubic-bezier(.4,0,.2,1);
}

body {
  background:
    radial-gradient(circle at 12% 18%, rgba(255,92,0,.10), transparent 42%),
    radial-gradient(circle at 88% 82%, rgba(255,92,0,.07), transparent 45%),
    var(--surface);
  font-family: 'Inter', sans-serif;
  color: var(--ink);
  min-height: 100vh;
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 32px 16px;
}

/* ── Card ───────────────────────────────────────────────────── */
.container {
  width: 100%;
  max-width: 560px;
  background: var(--white);
  padding: 0;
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
}

.form-header p {
  margin-top: 6px;
  font-size: 13.5px;
  opacity: .9;
  font-weight: 400;
}

/* Body */
.form-body { padding: 30px 36px 34px; }

.field {
  margin-bottom: 18px;
  position: relative;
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

input::placeholder { color: #a3a8b5; }

/* two-column row */
.row-2 {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 14px;
}

/* File upload */
.file-field {
  border: 1.5px dashed var(--line);
  border-radius: 12px;
  background: var(--surface);
  padding: 20px;
  text-align: center;
  cursor: pointer;
  transition: border-color var(--trans), background var(--trans);
  position: relative;
}

.file-field:hover {
  border-color: var(--flame-lt);
  background: #fff6f0;
}

.file-field.has-file {
  border-color: var(--flame);
  background: #fff6f0;
}

.file-field input[type="file"] {
  position: absolute;
  inset: 0;
  opacity: 0;
  cursor: pointer;
}

.file-icon { font-size: 24px; margin-bottom: 6px; }

.file-text {
  font-size: 13.5px;
  font-weight: 600;
  color: var(--ink);
}

.file-sub {
  font-size: 12px;
  color: var(--muted);
  margin-top: 2px;
}

.file-name {
  font-size: 12.5px;
  font-weight: 600;
  color: var(--flame-dk);
  margin-top: 6px;
  display: none;
}

/* Submit button */
.submit-btn {
  width: 100%;
  padding: 15px;
  background: linear-gradient(135deg, var(--flame), var(--flame-dk));
  border: none;
  color: white;
  font-size: 15.5px;
  font-weight: 700;
  font-family: inherit;
  border-radius: 12px;
  cursor: pointer;
  margin-top: 8px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  box-shadow: 0 6px 18px rgba(255,92,0,.30);
  transition: transform var(--trans), box-shadow var(--trans), filter var(--trans);
}

.submit-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 10px 26px rgba(255,92,0,.38);
  filter: brightness(1.04);
}

.submit-btn:active {
  transform: translateY(0) scale(.98);
}

/* Back link */
.back-link {
  display: block;
  text-align: center;
  margin-top: 18px;
  font-size: 13.5px;
  font-weight: 600;
  color: var(--muted);
  text-decoration: none;
  transition: color var(--trans);
}

.back-link:hover { color: var(--flame-dk); }

/* Stagger field entrance */
.field, .row-2 { animation: fieldIn .45s cubic-bezier(.16,1,.3,1) both; }
.field:nth-of-type(1) { animation-delay: .08s; }
.field:nth-of-type(2) { animation-delay: .13s; }
.row-2 { animation-delay: .18s; }
.field:nth-of-type(4) { animation-delay: .23s; }
.field:nth-of-type(5) { animation-delay: .28s; }
.submit-btn { animation: fieldIn .45s .34s cubic-bezier(.16,1,.3,1) both; }

@keyframes fieldIn {
  from { opacity: 0; transform: translateY(10px); }
  to   { opacity: 1; transform: translateY(0); }
}

@media (max-width: 480px) {
  .form-header, .form-body { padding-left: 22px; padding-right: 22px; }
  .row-2 { grid-template-columns: 1fr; }
}

</style>

</head>

<body>

<div class="container">

  <div class="form-header">
    <span class="eyebrow">FoodNest Admin</span>
    <h1>Add Restaurant</h1>
    <p>List a new restaurant on the platform.</p>
  </div>

  <div class="form-body">

  <form action="AddRestaurantServlet" method="post" enctype="multipart/form-data" id="addRestaurantForm">

    <div class="field">
      <label for="name">Restaurant Name</label>
      <div class="input-wrap">
        <span class="field-icon">🏪</span>
        <input
          type="text"
          id="name"
          name="name"
          placeholder="e.g. KFC, Pizza Hut"
          required>
      </div>
    </div>

    <div class="field">
      <label for="cuisine">Cuisine Type</label>
      <div class="input-wrap">
        <span class="field-icon">🍱</span>
        <input
          type="text"
          id="cuisine"
          name="cuisine"
          placeholder="e.g. Italian, North Indian"
          required>
      </div>
    </div>

    <div class="row-2">
      <div class="field">
        <label for="deliveryTime">Delivery Time</label>
        <div class="input-wrap">
          <span class="field-icon">⏱️</span>
          <input
            type="number"
            id="deliveryTime"
            name="deliveryTime"
            placeholder="Minutes"
            min="1"
            required>
        </div>
      </div>

      <div class="field">
        <label for="rating">Rating</label>
        <div class="input-wrap">
          <span class="field-icon">⭐</span>
          <input
            type="number"
            id="rating"
            name="rating"
            step="0.1"
            min="0"
            max="5"
            placeholder="0.0 – 5.0"
            required>
        </div>
      </div>
    </div>

    <div class="field">
      <label for="address">Restaurant Address</label>
      <div class="input-wrap">
        <span class="field-icon">📍</span>
        <input
          type="text"
          id="address"
          name="address"
          placeholder="Street, City, State"
          required>
      </div>
    </div>

    <div class="field">
      <label for="imagePath">Restaurant Image</label>
      <div class="file-field" id="fileField">
        <div class="file-icon">📷</div>
        <div class="file-text">Click to upload an image</div>
        <div class="file-sub">PNG or JPG, up to 5MB</div>
        <div class="file-name" id="fileName"></div>
        <input
          type="file"
          id="imagePath"
          name="imagePath"
          accept="image/*"
          required>
      </div>
    </div>

    <button type="submit" class="submit-btn">
      <span>＋</span> Add Restaurant
    </button>

  </form>

  <a href="RestaurantManagement" class="back-link">← Back to Restaurant Management</a>

  </div>

</div>

<script>
  const fileInput = document.getElementById('imagePath');
  const fileField = document.getElementById('fileField');
  const fileText  = fileField.querySelector('.file-text');
  const fileSub   = fileField.querySelector('.file-sub');
  const fileName  = document.getElementById('fileName');

  fileInput.addEventListener('change', function () {
    if (this.files && this.files.length > 0) {
      fileField.classList.add('has-file');
      fileText.textContent = 'Image selected';
      fileSub.style.display = 'none';
      fileName.textContent = this.files[0].name;
      fileName.style.display = 'block';
    } else {
      fileField.classList.remove('has-file');
      fileText.textContent = 'Click to upload an image';
      fileSub.style.display = 'block';
      fileName.style.display = 'none';
    }
  });
</script>

</body>
</html>
