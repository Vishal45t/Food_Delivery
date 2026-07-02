<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FoodNest — Log in</title>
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
  overflow: hidden;
}

/* ─── Left panel (visual) ── */
.visual-panel {
  position: relative;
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
    radial-gradient(ellipse 70% 60% at 30% 30%, rgba(255,76,43,0.22) 0%, transparent 65%),
    radial-gradient(ellipse 50% 50% at 80% 80%, rgba(255,170,60,0.1) 0%, transparent 60%),
    var(--deep);
  animation: bgShift 10s ease-in-out infinite alternate;
}

@keyframes bgShift {
  from { opacity: 0.7; }
  to   { opacity: 1; }
}

/* Floating food emoji blobs */
.blobs {
  position: absolute;
  inset: 0;
  pointer-events: none;
}

.blob {
  position: absolute;
  font-size: 2.4rem;
  animation: floatBlob var(--dur, 7s) ease-in-out infinite alternate;
  opacity: 0.18;
  filter: blur(0.5px);
}

.blob:nth-child(1) { top: 12%; left: 15%; --dur: 6s; }
.blob:nth-child(2) { top: 28%; right: 18%; --dur: 8s; animation-delay: -2s; }
.blob:nth-child(3) { top: 55%; left: 10%; --dur: 7s; animation-delay: -1s; }
.blob:nth-child(4) { top: 70%; right: 12%; --dur: 9s; animation-delay: -3s; }
.blob:nth-child(5) { top: 42%; left: 42%; --dur: 6.5s; animation-delay: -4s; }

@keyframes floatBlob {
  from { transform: translateY(0) rotate(-8deg) scale(1); }
  to   { transform: translateY(-28px) rotate(8deg) scale(1.08); }
}

/* Grid lines overlay */
.grid-lines {
  position: absolute;
  inset: 0;
  background-image:
    linear-gradient(rgba(255,255,255,0.025) 1px, transparent 1px),
    linear-gradient(90deg, rgba(255,255,255,0.025) 1px, transparent 1px);
  background-size: 48px 48px;
}

.visual-logo {
  position: absolute;
  top: 40px;
  left: 48px;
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

.visual-copy {
  position: relative;
  z-index: 2;
}

.visual-copy h2 {
  font-family: 'Syne', sans-serif;
  font-size: 2.2rem;
  font-weight: 800;
  letter-spacing: -0.03em;
  line-height: 1.15;
  margin-bottom: 14px;
}

.visual-copy h2 em {
  font-style: normal;
  background: linear-gradient(120deg, var(--flame), var(--gold));
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.visual-copy p {
  font-size: 0.9rem;
  color: var(--muted);
  line-height: 1.7;
  max-width: 320px;
}

.visual-dots {
  display: flex;
  gap: 8px;
  margin-top: 28px;
}

.visual-dots span {
  width: 8px; height: 8px;
  border-radius: 50%;
  background: var(--border);
}

.visual-dots span:first-child {
  background: var(--flame);
  width: 24px;
  border-radius: 4px;
}

/* ─── Right panel (form) ── */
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
  max-width: 380px;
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
  margin-bottom: 36px;
}

/* ─── Fields ── */
.field {
  margin-bottom: 18px;
}

.field label {
  display: block;
  font-size: 0.78rem;
  font-weight: 600;
  color: var(--muted);
  letter-spacing: 0.04em;
  margin-bottom: 7px;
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

.field input {
  width: 100%;
  background: var(--panel);
  border: 1px solid var(--border);
  border-radius: 12px;
  color: var(--text);
  font-family: 'Inter', sans-serif;
  font-size: 0.92rem;
  padding: 13px 14px 13px 42px;
  outline: none;
  transition: border-color 0.2s, background 0.2s, box-shadow 0.2s;
  -webkit-appearance: none;
}

.field input::placeholder { color: var(--muted); }

.field input:focus {
  border-color: rgba(255,76,43,0.5);
  background: rgba(255,76,43,0.04);
  box-shadow: 0 0 0 3px rgba(255,76,43,0.1);
}

.field input:focus + .focus-ring,
.field-wrap:focus-within .field-icon {
  color: var(--flame);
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

/* ─── Submit button ── */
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
  margin-top: 8px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  transition: transform 0.2s var(--ease), box-shadow 0.2s, opacity 0.2s;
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
  margin-top: 24px;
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
  margin: 24px 0;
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

/* ─── Responsive ── */
@media (max-width: 768px) {
  body {
    grid-template-columns: 1fr;
    overflow: auto;
  }
  .visual-panel { display: none; }
  .form-panel { padding: 48px 28px; min-height: 100vh; }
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
    <div class="blob">🍜</div>
    <div class="blob">🍣</div>
    <div class="blob">🍔</div>
    <div class="blob">🌮</div>
  </div>

  <a href="Home" class="visual-logo">FoodNest</a>

  <div class="visual-copy">
    <h2>Good food is<br><em>one tap away.</em></h2>
    <p>Sign in to explore hundreds of restaurants, track your orders, and enjoy every bite.</p>
    <div class="visual-dots">
      <span></span><span></span><span></span>
    </div>
  </div>
</div>

<!-- Right form panel -->
<div class="form-panel">
  <div class="form-box">
    <div class="form-eyebrow">Welcome back</div>
    <h1 class="form-title">Log in to<br>FoodNest</h1>
    <p class="form-subtitle">Enter your credentials to continue.</p>

    <form action="login" method="post" novalidate>

      <div class="field">
        <label for="email">Email address</label>
        <div class="field-wrap">
          <svg class="field-icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/><polyline points="22,6 12,13 2,6"/>
          </svg>
          <input type="email" id="email" name="email" placeholder="you@example.com" required autocomplete="email">
        </div>
      </div>

      <div class="field">
        <label for="password">Password</label>
        <div class="field-wrap">
          <svg class="field-icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <rect x="3" y="11" width="18" height="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/>
          </svg>
          <input type="password" id="password" name="password" placeholder="••••••••" required autocomplete="current-password">
          <button type="button" class="pw-toggle" aria-label="Toggle password visibility" onclick="togglePw('password', this)">
            <svg id="eye-login" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/>
            </svg>
          </button>
        </div>
      </div>

      <button type="submit" class="btn-submit">
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
          <path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/><polyline points="10 17 15 12 10 7"/><line x1="15" y1="12" x2="3" y2="12"/>
        </svg>
        Log in
      </button>
    </form>

    <div class="divider"><span>New to FoodNest?</span></div>

    <p class="form-footer">
      Don't have an account? <a href="signup">Create one free</a>
    </p>
  </div>
</div>

<script>
function togglePw(id, btn) {
  const input = document.getElementById(id);
  const isHidden = input.type === 'password';
  input.type = isHidden ? 'text' : 'password';
  btn.querySelector('svg').innerHTML = isHidden
    ? '<line x1="1" y1="1" x2="23" y2="23"/><path d="M10.94 6.08A6.93 6.93 0 0 1 12 6c7 0 11 6 11 6a18.6 18.6 0 0 1-2.49 3.06M6.53 6.53C3.38 8.14 1 12 1 12s4 8 11 8a10.56 10.56 0 0 0 5.46-1.53"/><line x1="1" y1="1" x2="23" y2="23"/>'
    : '<path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/>';
}
</script>
</body>
</html>
