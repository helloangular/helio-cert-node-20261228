// Certification test service. No secret, no AWS call.
const http = require('node:http');
const server = http.createServer((req, res) => {
  const body = req.url === '/health' ? { status: 'healthy' } : { service: 'cert-node', ok: true };
  res.writeHead(200, { 'content-type': 'application/json' });
  res.end(JSON.stringify(body));
});
if (require.main === module) server.listen(process.env.PORT || 3000);
module.exports = server;
