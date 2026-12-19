shove=require('lib.shove')
lg=love.graphics

gw,gh=96,96

require('lib.require')

function love.load()
  inspect=require('lib.inspect')
  
  shove.setResolution(gw,gh,{fitMethod="aspect",renderMode="layer"})
  shove.setWindowMode(480, 480, {resizable = true})
  shove.setScalingFilter("nearest")
  shove.createLayer("screen")

  lg.setLineStyle("rough")

  font=lg.newFont('assets/fonts/monogram.ttf',16)
  lg.setFont(font)

  gs=require('hump.gamestate')
  gs.registerEvents()

  states=require.tree('states')

  gs.switch(states.game)
end

function beginDraw()
  shove.beginDraw()
  shove.beginLayer("screen")
end

function endDraw()
  shove.endLayer()
  shove.endDraw()
end

function love.update(dt)

end

function love.draw()

end

function love.keypressed(key)

end
