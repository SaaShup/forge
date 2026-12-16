(async () => {
  const label = document.getElementById('saashup-login-label');
  const home = document.querySelector('.saashup-branded-home');
  if (!label && !home) return;
  const navLogo = document.querySelector('#navbar-logo img');
  const mainLogo = document.querySelector('.saashup-brand-logo, .saashup-branded-home img.logo');
  if (navLogo && mainLogo) navLogo.src = mainLogo.src;
  try {
    const base = new URL('.', document.currentScript.src);
    const [profileResponse, configResponse, urlResponse] = await Promise.all([
      fetch(new URL('profile.txt', base)),
      fetch(new URL('config.json', base)),
      fetch(new URL('saashup-url.txt', base)),
    ]);
    if (!profileResponse.ok || !configResponse.ok) return;
    const name = (await profileResponse.text()).trim();
    const config = await configResponse.json();
    if (!name || name.toLowerCase() === 'saashup' || !Object.hasOwn(config.profiles || {}, name)) return;
    const branding = config.profiles[name];
    let publicOrigin = window.location.origin;
    if (urlResponse.ok) {
      const configured = (await urlResponse.text()).trim();
      if (configured) {
        const url = new URL(configured);
        if (url.protocol === 'http:' || url.protocol === 'https:') publicOrigin = url.origin;
      }
    }
    const brandName = document.querySelector('.saashup-brand-name');
    if (brandName) brandName.textContent = name;
    const homeTitle = document.querySelector('.saashup-home-title');
    if (homeTitle) homeTitle.textContent = name;
    const welcome = document.querySelector('.saashup-brand-intro p');
    if (welcome && typeof branding.brand_welcome === 'string' && branding.brand_welcome.trim()) welcome.textContent = branding.brand_welcome;
    const logo = mainLogo;
    if (logo && /^\/branding-assets\/[a-f0-9]{12}-logo\.webp(?:\?[^#]*)?$/.test(branding.brand_logo || '')) {
      const fallback = logo.src;
      logo.onerror = () => { logo.onerror = null; logo.src = fallback; if (navLogo) navLogo.src = fallback; };
      logo.src = new URL(branding.brand_logo, publicOrigin).href;
      if (navLogo) navLogo.src = logo.src;
    }
    if (/^\/branding-assets\/[a-f0-9]{12}-bg\.webp(?:\?[^#]*)?$/.test(branding.brand_background || '')) {
      document.body.style.setProperty('background-image', `linear-gradient(rgba(255,255,255,.82), rgba(255,255,255,.82)), url("${new URL(branding.brand_background, publicOrigin).href}")`, 'important');
      document.body.style.setProperty('background-size', 'cover');
      document.body.style.setProperty('background-position', 'center');
      document.body.style.setProperty('background-attachment', 'fixed');
    }
    const button = label?.closest('a');
    if (button && /^#[0-9a-f]{6}$/i.test(branding.brand_primary || '')) {
      button.style.setProperty('--saashup-primary', branding.brand_primary);
      const color = branding.brand_primary.slice(1);
      const rgb = [0, 2, 4].map(i => parseInt(color.slice(i, i + 2), 16));
      button.style.setProperty('--saashup-button-text', (rgb[0] * 299 + rgb[1] * 587 + rgb[2] * 114) / 1000 < 145 ? '#ffffff' : '#0b1220');
    }
  } catch {
    // Keep the built-in SaaShup label if the profile is unavailable.
  }
})();
