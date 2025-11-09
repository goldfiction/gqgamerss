l=console.log
Parser = require 'rss-parser'
parser = new Parser()
a = require 'async'
_=require 'underscore'

feeds=['http://www.pcgamer.com/rss',
  'https://feedx.net/rss/3dmgame.xml',
  'http://feeds.feedburner.com/gameranx',
  'http://www.techradar.com/rss/news/gaming',
  'http://www.techradar.com/rss/news/gaming']

len=100

getFeed=(feeds,cb) =>
  a.mapLimit feeds,10,(url,cb1)->
    feed = await parser.parseURL(url)
    #l feed
    #l(feed.title)

    a.mapLimit feed.items,10,(item,cb2) =>    
      #console.log(item.title + ':' + item.link)
      item.content=item.title.slice(0,len)+" ("+feed.title+")"
      #l content
      cb2(null,item)
    ,cb1
  ,(e,result)->
    #l _.flatten(result)
    cb e,_.flatten(result,true)

@getFeed=getFeed
@feeds=feeds

#getFeed feeds,(e,result)->
#  a.eachLimit result,10,(item,cb)->
#    l item.content
#    cb(null)
#  ,(e,r)->
#    process.exit()