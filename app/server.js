// A tiny web app: one page that says which version is running and where it came from.
const http = require('http');
const os = require('os');

const port = process.env.PORT || 8080;
const version = process.env.APP_VERSION || 'dev';
const started = new Date().toISOString();

http.createServer((req, res) => {
  if (req.url === '/healthz') { res.writeHead(200); return res.end('ok'); }
  res.writeHead(200, { 'Content-Type': 'text/plain; charset=utf-8' });
  res.end(`Hello from a private registry!\nVersion:  ${version}\nReplica:  ${os.hostname()}\nStarted:  ${started}\n`);
}).listen(port, () => console.log(`Listening on ${port}, version ${version}`));
