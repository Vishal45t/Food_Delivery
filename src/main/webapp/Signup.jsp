<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FoodNest — Create account</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@700;800&family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>
*, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }

:root {
  --flame:  #FF4C2B;
  --ember:  #E8290D;
  --gold:   #FFAA3C;
  --dark:   #0D0D0D;
  --deep:   #111111;
  --panel:  #1C1C1C;
  --card:   #1A1A1A;
  --border: rgba(255,255,255,0.07);
  --text:   #F0EDE8;
  --muted:  #888580;
  --ease:   cubic-bezier(0.4, 0, 0.2, 1);
}

body {
  background: var(--dark);
  color: var(--text);
  font-family: 'Inter', sans-serif;
  min-height: 100vh;
  display: grid;
  grid-template-columns: 1fr 1fr;
  -webkit-font-smoothing: antialiased;
}

/* ─── Left visual ── */
.visual-panel {
  position: sticky;
  top: 0;
  height: 100vh;
  overflow: hidden;
  display: flex;
  flex-direction: column;
  justify-content: flex-end;
  padding: 48px;
  background: var(--deep);
}

.visual-bg {
  position: absolute;
  inset: 0;
  background:
    radial-gradient(ellipse 60% 55% at 20% 20%, rgba(255,170,60,0.15) 0%, transparent 60%),
    radial-gradient(ellipse 70% 60% at 75% 70%, rgba(255,76,43,0.2) 0%, transparent 65%),
    var(--deep);
  animation: bgPulse 8s ease-in-out infinite alternate;
}

@keyframes bgPulse {
  from { opacity: 0.7; }
  to   { opacity: 1; }
}

.grid-lines {
  position: absolute;
  inset: 0;
  background-image:
    linear-gradient(rgba(255,255,255,0.025) 1px, transparent 1px),
    linear-gradient(90deg, rgba(255,255,255,0.025) 1px, transparent 1px);
  background-size: 48px 48px;
}

.blobs {
  position: absolute;
  inset: 0;
  pointer-events: none;
}

.blob {
  position: absolute;
  font-size: 2.4rem;
  opacity: 0.15;
  filter: blur(0.5px);
  animation: floatBlob var(--dur, 7s) ease-in-out infinite alternate;
}

.blob:nth-child(1) { top:  8%; left: 18%; --dur: 6.5s; }
.blob:nth-child(2) { top: 22%; right: 14%; --dur: 8s; animation-delay: -2s; }
.blob:nth-child(3) { top: 48%; left:  8%; --dur: 7s; animation-delay: -1.5s; }
.blob:nth-child(4) { top: 65%; right: 18%; --dur: 9s; animation-delay: -3s; }
.blob:nth-child(5) { top: 35%; left: 40%; --dur: 6s; animation-delay: -4s; }

@keyframes floatBlob {
  from { transform: translateY(0) rotate(-6deg) scale(1); }
  to   { transform: translateY(-24px) rotate(6deg) scale(1.07); }
}

.visual-logo {
  position: absolute;
  top: 40px; left: 48px;
  font-family: 'Syne', sans-serif;
  font-weight: 800;
  font-size: 1.6rem;
  letter-spacing: -0.03em;
  background: linear-gradient(120deg, var(--flame), var(--gold));
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  text-decoration: none;
}

/* Step tracker */
.steps-track {
  position: relative;
  z-index: 2;
  margin-bottom: 32px;
  display: flex;
  flex-direction: column;
  gap: 0;
}

.step-item {
  display: flex;
  align-items: center;
  gap: 14px;
  padding: 12px 0;
  position: relative;
}

.step-item + .step-item::before {
  content: '';
  position: absolute;
  top: 0;
  left: 15px;
  width: 1px;
  height: 12px;
  background: var(--border);
}

.step-num {
  width: 32px; height: 32px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 0.8rem;
  font-weight: 700;
  flex-shrink: 0;
  border: 1px solid var(--border);
  color: var(--muted);
  background: var(--panel);
  transition: all 0.3s var(--ease);
}

.step-item.active .step-num {
  background: linear-gradient(135deg, var(--flame), var(--ember));
  border-color: transparent;
  color: #fff;
  box-shadow: 0 4px 14px rgba(255,76,43,0.35);
}

.step-item.done .step-num {
  background: rgba(74,222,128,0.15);
  border-color: rgba(74,222,128,0.3);
  color: #4ade80;
}

.step-label {
  font-size: 0.85rem;
  font-weight: 500;
  color: var(--muted);
  transition: color 0.3s;
}

.step-item.active .step-label { color: var(--text); }
.step-item.done  .step-label { color: #4ade80; }

.visual-copy {
  position: relative;
  z-index: 2;
}

.visual-copy h2 {
  font-family: 'Syne', sans-serif;
  font-size: 2rem;
  font-weight: 800;
  letter-spacing: -0.03em;
  line-height: 1.15;
  margin-bottom: 12px;
}

.visual-copy h2 em {
  font-style: normal;
  background: linear-gradient(120deg, var(--flame), var(--gold));
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.visual-copy p {
  font-size: 0.88rem;
  color: var(--muted);
  line-height: 1.7;
}

/* ─── Right form panel ── */
.form-panel {
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  padding: 60px 48px;
  background: var(--dark);
  overflow-y: auto;
}

.form-box {
  width: 100%;
  max-width: 400px;
  animation: formIn 0.7s var(--ease) both;
}

@keyframes formIn {
  from { opacity: 0; transform: translateX(20px); }
  to   { opacity: 1; transform: translateX(0); }
}

.form-eyebrow {
  font-size: 0.72rem;
  font-weight: 700;
  letter-spacing: 0.12em;
  text-transform: uppercase;
  color: var(--flame);
  margin-bottom: 12px;
}

.form-title {
  font-family: 'Syne', sans-serif;
  font-size: 1.9rem;
  font-weight: 800;
  letter-spacing: -0.03em;
  line-height: 1.15;
  margin-bottom: 8px;
}

.form-subtitle {
  font-size: 0.88rem;
  color: var(--muted);
  margin-bottom: 32px;
}

/* ─── Fields ── */
.field {
  margin-bottom: 16px;
}

.field label {
  display: block;
  font-size: 0.76rem;
  font-weight: 600;
  color: var(--muted);
  letter-spacing: 0.04em;
  margin-bottom: 6px;
}

.field-wrap {
  position: relative;
}

.field-icon {
  position: absolute;
  left: 14px;
  top: 50%;
  transform: translateY(-50%);
  color: var(--muted);
  pointer-events: none;
  transition: color 0.2s;
}

.field-icon.top {
  top: 16px;
  transform: none;
}

.field input,
.field textarea,
.field select {
  width: 100%;
  background: var(--panel);
  border: 1px solid var(--border);
  border-radius: 12px;
  color: var(--text);
  font-family: 'Inter', sans-serif;
  font-size: 0.91rem;
  padding: 13px 14px 13px 42px;
  outline: none;
  transition: border-color 0.2s, background 0.2s, box-shadow 0.2s;
  -webkit-appearance: none;
  appearance: none;
}

.field textarea {
  resize: none;
  height: 88px;
  padding-top: 13px;
  line-height: 1.5;
}

.field select {
  cursor: pointer;
  background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='14' height='14' viewBox='0 0 24 24' fill='none' stroke='%23888580' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpolyline points='6 9 12 15 18 9'/%3E%3C/svg%3E");
  background-repeat: no-repeat;
  background-position: right 14px center;
  padding-right: 38px;
}

.field select option {
  background: var(--panel);
  color: var(--text);
}

.field input::placeholder,
.field textarea::placeholder { color: var(--muted); }

.field input:focus,
.field textarea:focus,
.field select:focus {
  border-color: rgba(255,76,43,0.5);
  background: rgba(255,76,43,0.04);
  box-shadow: 0 0 0 3px rgba(255,76,43,0.1);
}

.field-wrap:focus-within .field-icon { color: var(--flame); }

/* Two-col row */
.field-row {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 14px;
}

/* Password toggle */
.pw-toggle {
  position: absolute;
  right: 14px;
  top: 50%;
  transform: translateY(-50%);
  background: none;
  border: none;
  cursor: pointer;
  color: var(--muted);
  padding: 2px;
  transition: color 0.2s;
  display: flex;
  align-items: center;
}

.pw-toggle:hover { color: var(--text); }

/* Role cards */
.role-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 10px;
  margin-bottom: 16px;
}

.role-card {
  position: relative;
}

.role-card input[type="radio"] {
  position: absolute;
  opacity: 0;
  width: 0; height: 0;
}

.role-card label {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 6px;
  padding: 14px 10px;
  border-radius: 12px;
  border: 1px solid var(--border);
  background: var(--panel);
  cursor: pointer;
  transition: border-color 0.2s, background 0.2s;
  text-align: center;
}

.role-card label .role-icon { font-size: 1.4rem; }
.role-card label .role-name {
  font-size: 0.76rem;
  font-weight: 600;
  color: var(--muted);
  letter-spacing: 0.02em;
}

.role-card input[type="radio"]:checked + label {
  border-color: rgba(255,76,43,0.5);
  background: rgba(255,76,43,0.08);
}

.role-card input[type="radio"]:checked + label .role-name {
  color: var(--flame);
}

/* Hidden real select (kept for form submission) */
#roleSelect { display: none; }

/* ─── Submit ── */
.btn-submit {
  width: 100%;
  padding: 14px;
  border: none;
  border-radius: 40px;
  background: linear-gradient(135deg, var(--flame), var(--ember));
  color: #fff;
  font-family: 'Inter', sans-serif;
  font-size: 0.95rem;
  font-weight: 600;
  cursor: pointer;
  margin-top: 4px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  transition: transform 0.2s var(--ease), box-shadow 0.2s;
  position: relative;
  overflow: hidden;
}

.btn-submit::after {
  content: '';
  position: absolute;
  inset: 0;
  background: linear-gradient(135deg, rgba(255,255,255,0.1), transparent);
  opacity: 0;
  transition: opacity 0.2s;
}

.btn-submit:hover {
  transform: translateY(-2px);
  box-shadow: 0 10px 28px rgba(255,76,43,0.42);
}

.btn-submit:hover::after { opacity: 1; }
.btn-submit:active { transform: scale(0.98); }

/* ─── Footer link ── */
.form-footer {
  text-align: center;
  margin-top: 22px;
  font-size: 0.84rem;
  color: var(--muted);
}

.form-footer a {
  color: var(--flame);
  text-decoration: none;
  font-weight: 600;
  transition: opacity 0.2s;
}

.form-footer a:hover { opacity: 0.75; }

/* Divider */
.divider {
  display: flex;
  align-items: center;
  gap: 12px;
  margin: 20px 0;
}

.divider::before, .divider::after {
  content: '';
  flex: 1;
  height: 1px;
  background: var(--border);
}

.divider span {
  font-size: 0.75rem;
  color: var(--muted);
  white-space: nowrap;
}

/* Section label */
.section-label {
  font-size: 0.74rem;
  font-weight: 700;
  letter-spacing: 0.08em;
  text-transform: uppercase;
  color: var(--muted);
  margin-bottom: 10px;
}

/* ─── Responsive ── */
@media (max-width: 768px) {
  body { grid-template-columns: 1fr; }
  .visual-panel { display: none; }
  .form-panel { padding: 48px 24px; }
  .field-row { grid-template-columns: 1fr; }
}
</style>
</head>
<body>

<!-- Left visual panel -->
<div class="visual-panel">
  <div class="visual-bg"></div>
  <div class="grid-lines"></div>

  <div class="blobs">
    <div class="blob">🍕</div>
    <div class="blob">🥗</div>
    <div class="blob">🍱</div>
    <div class="blob">🍦</div>
    <div class="blob">🌯</div>
  </div>

  <a href="Home" class="visual-logo">FoodNest</a>

  <div class="steps-track">
    <div class="step-item done" id="step1">
      <div class="step-num">
        <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round">
          <polyline points="20 6 9 17 4 12"/>
        </svg>
      </div>
      <span class="step-label">Your details</span>
    </div>
    <div class="step-item active" id="step2">
      <div class="step-num">2</div>
      <span class="step-label">Choose your role</span>
    </div>
    <div class="step-item" id="step3">
      <div class="step-num">3</div>
      <span class="step-label">Set a password</span>
    </div>
  </div>

  <div class="visual-copy">
    <h2>Join <em>thousands</em><br>ordering daily.</h2>
    <p>Create your free account and get access to the best restaurants near you.</p>
  </div>
</div>

<!-- Right form panel -->
<div class="form-panel">
  <div class="form-box">
    <div class="form-eyebrow">Get started</div>
    <h1 class="form-title">Create your<br>account</h1>
    <p class="form-subtitle">Free forever. No credit card needed.</p>

    <form action="signup" method="post" novalidate id="signupForm">

      <!-- Name + Phone row -->
      <div class="field-row">
        <div class="field">
          <label for="name">Full name</label>
          <div class="field-wrap">
            <svg class="field-icon" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/>
            </svg>
            <input type="text" id="name" name="name" placeholder="Jane Doe" required autocomplete="name">
          </div>
        </div>

        <div class="field">
          <label for="phone">Phone</label>
          <div class="field-wrap">
            <svg class="field-icon" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07A19.5 19.5 0 0 1 4.7 11.5 19.79 19.79 0 0 1 1.65 2.9 2 2 0 0 1 3.59 1h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 8.9a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"/>
            </svg>
            <input type="tel" id="phone" name="phone" placeholder="+91 98765 43210" required autocomplete="tel">
          </div>
        </div>
      </div>

      <!-- Email -->
      <div class="field">
        <label for="email">Email address</label>
        <div class="field-wrap">
          <svg class="field-icon" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/><polyline points="22,6 12,13 2,6"/>
          </svg>
          <input type="email" id="email" name="email" placeholder="you@example.com" required autocomplete="email">
        </div>
      </div>

      <!-- Address -->
      <div class="field">
        <label for="address">Delivery address</label>
        <div class="field-wrap">
          <svg class="field-icon top" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/>
          </svg>
          <textarea id="address" name="address" placeholder="Flat no., street, city…" rows="3"></textarea>
        </div>
      </div>

      <!-- Role -->
      <div class="section-label">I am a…</div>
      <div class="role-grid">
        <div class="role-card">
          <input type="radio" name="roleRadio" id="roleUser" value="User" checked onchange="syncRole(this.value)">
          <label for="roleUser">
            <span class="role-icon">🛒</span>
            <span class="role-name">Customer</span>
          </label>
        </div>
        <div class="role-card">
          <input type="radio" name="roleRadio" id="roleRestaurant" value="Restaurant" onchange="syncRole(this.value)">
          <label for="roleRestaurant">
            <span class="role-icon">🍽️</span>
            <span class="role-name">Restaurant</span>
          </label>
        </div>
        <div class="role-card">
          <input type="radio" name="roleRadio" id="roleDelivery" value="Delivery" onchange="syncRole(this.value)">
          <label for="roleDelivery">
            <span class="role-icon">🚴</span>
            <span class="role-name">Delivery</span>
          </label>
        </div>
        <div class="role-card">
          <input type="radio" name="roleRadio" id="roleAdmin" value="Admin" onchange="syncRole(this.value)">
          <label for="roleAdmin">
            <span class="role-icon">⚙️</span>
            <span class="role-name">Admin</span>
          </label>
        </div>
      </div>
      <!-- Hidden select to keep servlet compatibility -->
      <select name="role" id="roleSelect">
        <option value="User"         selected>User</option>
        <option value="Restaurant">Restaurant</option>
        <option value="Delivery">Delivery</option>
        <option value="Admin">Admin</option>
      </select>

      <!-- Password -->
      <div class="field">
        <label for="password">Password</label>
        <div class="field-wrap">
          <svg class="field-icon" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <rect x="3" y="11" width="18" height="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/>
          </svg>
          <input type="password" id="password" name="password" placeholder="Min. 8 characters" required autocomplete="new-password">
          <button type="button" class="pw-toggle" aria-label="Toggle password" onclick="togglePw('password', this)">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/>
            </svg>
          </button>
        </div>
      </div>

      <button type="submit" class="btn-submit">
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
          <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/>
          <line x1="19" y1="8" x2="19" y2="14"/><line x1="22" y1="11" x2="16" y2="11"/>
        </svg>
        Create account
      </button>
    </form>

    <div class="divider"><span>Already have an account?</span></div>

    <p class="form-footer">
      <a href="login">Log in instead</a>
    </p>
  </div>
</div>

<script>
/* Sync radio cards → hidden select (keeps servlet working) */
function syncRole(val) {
  document.getElementById('roleSelect').value = val;
}

/* Password show/hide */
function togglePw(id, btn) {
  const input = document.getElementById(id);
  const show = input.type === 'password';
  input.type = show ? 'text' : 'password';
  btn.querySelector('svg').innerHTML = show
    ? '<line x1="1" y1="1" x2="23" y2="23"/><path d="M10.94 6.08A6.93 6.93 0 0 1 12 6c7 0 11 6 11 6a18.6 18.6 0 0 1-2.49 3.06M6.53 6.53C3.38 8.14 1 12 1 12s4 8 11 8a10.56 10.56 0 0 0 5.46-1.53"/><line x1="1" y1="1" x2="23" y2="23"/>'
    : '<path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/>';
}

/* Animate left-panel steps as user fills fields */
const fields = ['name','phone','email','address','password'];
fields.forEach(id => {
  const el = document.getElementById(id);
  if (!el) return;
  el.addEventListener('input', updateSteps);
});

document.querySelectorAll('input[name="roleRadio"]').forEach(r =>
  r.addEventListener('change', updateSteps)
);

function updateSteps() {
  const name    = document.getElementById('name')?.value.trim();
  const phone   = document.getElementById('phone')?.value.trim();
  const email   = document.getElementById('email')?.value.trim();
  const address = document.getElementById('address')?.value.trim();
  const pw      = document.getElementById('password')?.value;
  const role    = document.querySelector('input[name="roleRadio"]:checked')?.value;

  const s1 = document.getElementById('step1');
  const s2 = document.getElementById('step2');
  const s3 = document.getElementById('step3');

  const basicDone = name && phone && email && address;
  const roleDone  = !!role;
  const pwDone    = pw && pw.length >= 8;

  setStep(s1, basicDone ? 'done' : 'active');
  setStep(s2, basicDone && roleDone ? 'done' : basicDone ? 'active' : '');
  setStep(s3, pwDone    ? 'done' : basicDone && roleDone ? 'active' : '');
}

function setStep(el, state) {
  el.classList.remove('done','active');
  if (state) el.classList.add(state);

  const num = el.querySelector('.step-num');
  if (state === 'done') {
    num.innerHTML = '<svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>';
  } else {
    const n = el.id.replace('step','');
    num.textContent = n;
  }
}
</script>

</body>
</html>
