import http from 'node:http';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const MIME = {
  '.html': 'text/html; charset=utf-8',
  '.css': 'text/css; charset=utf-8',
  '.js': 'application/javascript; charset=utf-8',
  '.json': 'application/json; charset=utf-8',
  '.png': 'image/png',
  '.svg': 'image/svg+xml'
};

function start(port) {
  const server = http.createServer((req, res) => {
    const cleanUrl = (req.url || '/').split('?')[0];
    const relPath = cleanUrl === '/' ? 'stage1-vue3-axios.html' : cleanUrl.replace(/^\/+/, '');
    const filePath = path.resolve(__dirname, relPath);

    if (!filePath.startsWith(__dirname) || !fs.existsSync(filePath) || fs.statSync(filePath).isDirectory()) {
      res.writeHead(404, { 'Content-Type': 'text/plain; charset=utf-8' });
      res.end('404 Not Found');
      return;
    }

    const ext = path.extname(filePath);
    res.writeHead(200, { 'Content-Type': MIME[ext] || 'application/octet-stream' });
    fs.createReadStream(filePath).pipe(res);
  });

  server.on('error', (err) => {
    if (err.code === 'EADDRINUSE') {
      start(port + 1);
      return;
    }
    throw err;
  });

  server.listen({ host: '127.0.0.1', port, exclusive: true }, () => {
    console.log(`MyStudyHub Stage 1 preview running at http://127.0.0.1:${port}/`);
    console.log(`  1) HTML/CSS 笔记原型: http://127.0.0.1:${port}/stage1-html-css.html`);
    console.log(`  2) Vue3+Axios 笔记原型: http://127.0.0.1:${port}/stage1-vue3-axios.html`);
  });
}

start(4177);
