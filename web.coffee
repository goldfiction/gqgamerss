l= console.log
a=require "async"
http = require 'http'
fs = require 'fs'
path = require 'path'
app=require "./app.coffee"

hostname = '0.0.0.0'
port = 80

server = http.createServer (req, res) =>
    app.getFeed app.feeds,(e,result)->
      a.mapLimit result,10,(item,cb)->
        #l item.content
        cb(null,item.content)
      ,(e,result2)->
        res.writeHead(200, { 'Content-Type': 'application/json' })
        res.write(JSON.stringify(result2,null,2))
        res.end()

server.listen port,hostname,() =>
    l "Server running at http://"+hostname+":"+port+"/"
