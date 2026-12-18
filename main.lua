shove=require('lib.shove')
lg=love.graphics

gw,gh=96,96

function love.load()
  shove.setResolution(gw,gh,{fitMethod="aspect",renderMode="layer"})
  shove.setScalingFilter("nearest")
  shove.createLayer("screen")
end

function love.update(dt)

end

function love.draw()
  shove.beginDraw()
    shove.beginLayer("screen")
      lg.clear(1,1,1)

      lg.setColor(0.1,0.5,1)
      lg.circle("fill",gw/2,gh/2,24)
    shove.endLayer()
  shove.endDraw()
end

function love.keypressed(key)

end
