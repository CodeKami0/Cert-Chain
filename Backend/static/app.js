// Shared UI helpers + Theme toggling

function setTheme(theme) {
  const root = document.documentElement;
  root.setAttribute('data-theme', theme);
  document.body.setAttribute('data-theme', theme);
  localStorage.setItem('certchain_theme', theme);
}

function initTheme() {
  const saved = localStorage.getItem('certchain_theme');
  if (saved === 'light' || saved === 'dark') {
    setTheme(saved);
  } else {
    setTheme('dark');
  }
}

function toggleTheme() {
  const current = document.documentElement.getAttribute('data-theme') || 'dark';
  setTheme(current === 'dark' ? 'light' : 'dark');
}

function attachThemeToggle(buttonId) {
  const btn = document.getElementById(buttonId);
  if (!btn) return;
  btn.addEventListener('click', () => toggleTheme());
}

function setStatus(isRunning, moduleAddress, certificatesIssued) {
  const statusIndicator = document.getElementById('statusIndicator');
  const statusText = document.getElementById('statusText');
  if (!statusIndicator || !statusText) return;
  if (isRunning) {
    statusIndicator.className = 'status-indicator status-running';
    statusText.textContent = `Connected | Module: ${moduleAddress?.substring(0, 10) || ''}... | Certificates: ${certificatesIssued ?? '-'}`;
  } else {
    statusIndicator.className = 'status-indicator status-error';
    statusText.textContent = 'Blockchain connection failed';
  }
}

function renderCertificateDetails(cert) {
  return `
    <div class="certificate-details">
      <div class="detail"><span>ID:</span><span>${cert.id}</span></div>
      <div class="detail"><span>Recipient:</span><span>${cert.recipient}</span></div>
      <div class="detail"><span>Issuer:</span><span>${cert.issuer}</span></div>
      <div class="detail"><span>PDF Hash:</span><span style="font-family: monospace; font-size: 0.9em;">${cert.pdf_hash}</span></div>
    </div>
  `;
}

window.CertChainUI = {
  initTheme,
  toggleTheme,
  attachThemeToggle,
  setStatus,
  renderCertificateDetails
};


