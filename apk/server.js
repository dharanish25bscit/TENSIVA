const http = require('http');
const fs = require('fs');
const path = require('path');
const os = require('os');

const PORT = Number(process.env.PORT || 8080);
const APK_FILE = 'tensiva-1.0.0.apk';
const APK_PATH = path.join(__dirname, APK_FILE);

function getLanIps() {
  const nets = os.networkInterfaces();
  const ips = [];
  for (const name of Object.keys(nets)) {
    for (const net of nets[name] || []) {
      if (net.family === 'IPv4' && !net.internal) {
        ips.push(net.address);
      }
    }
  }
  return ips;
}

function getApkMeta() {
  if (!fs.existsSync(APK_PATH)) return null;
  const stat = fs.statSync(APK_PATH);
  return {
    sizeBytes: stat.size,
    sizeMB: (stat.size / (1024 * 1024)).toFixed(2),
    updatedAt: stat.mtime.toISOString(),
  };
}

function renderPage() {
  const meta = getApkMeta();
  const lanIps = getLanIps();
  const lanSection = lanIps.length
    ? lanIps
        .map(
          (ip) =>
            `<li><code>http://${ip}:${PORT}/${APK_FILE}</code></li>`
        )
        .join('')
    : '<li>Connect PC and Android phone to the same Wi-Fi network</li>';

  return `<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Tensiva APK Download</title>
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; }
    body {
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
      background: linear-gradient(135deg, #f6f7fb 0%, #ebe9ff 100%);
      color: #1a1f2c;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 24px;
    }
    .card {
      background: #fff;
      border: 1px solid #e5e8f2;
      border-radius: 24px;
      max-width: 520px;
      width: 100%;
      padding: 32px;
      box-shadow: 0 20px 50px rgba(108, 79, 224, 0.12);
    }
    .badge {
      display: inline-block;
      background: rgba(108, 79, 224, 0.12);
      color: #6c4fe0;
      font-weight: 700;
      font-size: 12px;
      padding: 6px 12px;
      border-radius: 99px;
      margin-bottom: 14px;
    }
    h1 { font-size: 30px; font-weight: 800; margin-bottom: 8px; }
    p.sub { color: #646c80; line-height: 1.5; margin-bottom: 22px; }
    .meta {
      background: #f6f7fb;
      border-radius: 14px;
      padding: 14px 16px;
      font-size: 14px;
      margin-bottom: 22px;
      display: grid;
      gap: 6px;
    }
    .meta span strong { color: #1a1f2c; }
    .btn {
      display: block;
      width: 100%;
      text-align: center;
      text-decoration: none;
      background: linear-gradient(135deg, #6c4fe0 0%, #3d8bff 100%);
      color: #fff;
      font-weight: 700;
      font-size: 16px;
      padding: 15px 20px;
      border-radius: 16px;
      transition: transform 0.15s ease, box-shadow 0.15s ease;
      box-shadow: 0 10px 24px rgba(108, 79, 224, 0.28);
    }
    .btn:hover { transform: translateY(-1px); }
    .note {
      margin-top: 20px;
      font-size: 13px;
      color: #646c80;
      line-height: 1.5;
    }
    .note ul { margin: 8px 0 0 18px; }
    code {
      background: #f1f2f8;
      padding: 2px 6px;
      border-radius: 6px;
      font-size: 12.5px;
      color: #4a2fc2;
    }
  </style>
</head>
<body>
  <div class="card">
    <span class="badge">Android Release APK</span>
    <h1>Tensiva v1.0.0</h1>
    <p class="sub">Learn all 12 English tenses through simple explanations, everyday examples, topic-based practice quizzes, and a concise quick reference guide.</p>
    ${
      meta
        ? `<div class="meta">
             <span><strong>File:</strong> ${APK_FILE}</span>
             <span><strong>Package ID:</strong> com.tensiva.tensiva</span>
             <span><strong>Size:</strong> ${meta.sizeMB} MB</span>
             <span><strong>Offline Support:</strong> Yes (local progress saved)</span>
           </div>
           <a class="btn" href="/${APK_FILE}" download="${APK_FILE}">Download ${APK_FILE}</a>`
        : `<div class="meta"><span>APK file not found yet. Build it first.</span></div>`
    }
    <div class="note">
      <strong>Install on Android phone (same Wi-Fi):</strong>
      <ul>${lanSection}</ul>
      <p style="margin-top:10px;">Enable <em>Install unknown apps</em> for your browser when prompted by Android.</p>
    </div>
  </div>
</body>
</html>`;
}

const server = http.createServer((req, res) => {
  const urlPath = (req.url || '/').split('?')[0];

  if (urlPath === '/health') {
    res.writeHead(200, { 'Content-Type': 'application/json' });
    res.end(JSON.stringify({ ok: true, apk: getApkMeta() }));
    return;
  }

  if (urlPath === `/${APK_FILE}` || urlPath === '/download') {
    if (!fs.existsSync(APK_PATH)) {
      res.writeHead(404, { 'Content-Type': 'text/plain; charset=utf-8' });
      res.end('APK file not found.');
      return;
    }
    const stat = fs.statSync(APK_PATH);
    res.writeHead(200, {
      'Content-Type': 'application/vnd.android.package-archive',
      'Content-Disposition': `attachment; filename="${APK_FILE}"`,
      'Content-Length': stat.size,
      'Cache-Control': 'no-cache',
    });
    fs.createReadStream(APK_PATH).pipe(res);
    return;
  }

  if (urlPath === '/' || urlPath === '/index.html') {
    res.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8' });
    res.end(renderPage());
    return;
  }

  res.writeHead(404, { 'Content-Type': 'text/plain; charset=utf-8' });
  res.end('Not found. Open / or /tensiva-1.0.0.apk');
});

server.listen(PORT, '0.0.0.0', () => {
  console.log(`Tensiva APK server running:`);
  console.log(`  Local:  http://localhost:${PORT}/`);
  console.log(`  Direct: http://localhost:${PORT}/${APK_FILE}`);
  for (const ip of getLanIps()) {
    console.log(`  Wi-Fi:  http://${ip}:${PORT}/${APK_FILE}`);
  }
});
