const net = require('net')
const listen = net.Server.prototype.listen
net.Server.prototype.listen = function (...args) {
  if (typeof args[0] === 'object' && args[0]?.port != null) args[0] = {...args[0],host:'127.0.0.1'}
  else if (/^\d+$/.test(String(args[0]))) {
    if (typeof args[1] === 'string') args[1]='127.0.0.1'
    else args.splice(1,0,'127.0.0.1')
  }
  return listen.apply(this,args)
}
// Allow the local Web client to read the local streaming API.
const http = require('http')
const emit = http.Server.prototype.emit
http.Server.prototype.emit = function (event, req, res, ...rest) {
  if (event === 'request' && req.socket.localPort === 11470 &&
      req.headers.origin === 'http://127.0.0.1:8080' && req.headers.host === '127.0.0.1:11470') {
    res.setHeader('Access-Control-Allow-Origin', req.headers.origin)
    if (req.method === 'OPTIONS') {
      res.setHeader('Access-Control-Allow-Methods', 'GET, HEAD, POST, OPTIONS, DELETE, PUT')
      res.setHeader('Access-Control-Allow-Headers', req.headers['access-control-request-headers'] || 'Content-Type')
      res.writeHead(204)
      res.end()
      return true
    }
  }
  return emit.apply(this, arguments)
}
