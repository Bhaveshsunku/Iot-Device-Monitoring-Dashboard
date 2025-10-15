document.getElementById('load').addEventListener('click', async () => {
  const token = document.getElementById('token').value.trim();
  if (!token) return alert('Paste JWT token from /api/auth/register or /api/auth/login');

  try {
    const res = await fetch('/api/data/latest', {
      headers: { Authorization: `Bearer ${token}` }
    });

    if (!res.ok) {
      const body = await res.json().catch(()=>({}));
      return alert('Failed to load data: ' + (body.error || res.status));
    }

    const data = await res.json();
    const container = document.getElementById('devices');
    container.innerHTML = '';

    if (!data || !data.length) {
      container.innerHTML = '<p>No devices or data found.</p>';
    } else {
      data.forEach(item => {
        const el = document.createElement('div');
        el.className = 'device';
        el.innerHTML = `<strong>${item.device.name}</strong> (${item.device.type})<br/>Status: ${item.device.status}<br/>` +
          `<pre>${JSON.stringify(item.latestData, null, 2)}</pre>`;
        container.appendChild(el);
      });
    }

    document.getElementById('login').style.display = 'none';
    document.getElementById('dashboard').style.display = 'block';
  } catch (err) {
    alert('Error loading data: ' + err.message);
  }
});

document.getElementById('back').addEventListener('click', () => {
  document.getElementById('dashboard').style.display = 'none';
  document.getElementById('login').style.display = 'block';
});
