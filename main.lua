shove=require('lib.shove')
cupid=require("cupid")
lg=love.graphics
date=os.date("%m.%d.%Y")

click=love.audio.newSource("assets/sfx/click.ogg","static")

gw,gh=96,96

require('lib.require')

--yoinked from a different game im working on :3
function killStuff(root)
    for i=#root,1,-1 do
        local b=root[i]
        if b.kill then
            table.remove(root,i)
        end
    end
end

function love.load()
  color=require("lib.hex2color")
  require("utils.func")
  inspect=require('lib.inspect')

  shove.setResolution(gw,gh,{fitMethod="pixel",renderMode="layer"})
  shove.setWindowMode(480, 480, {resizable = true})
  shove.setScalingFilter("nearest")
  shove.createLayer("screen")

  lg.setLineStyle("rough")

  font=lg.newFont('assets/fonts/monogram.ttf',16)
  lg.setFont(font)

  gs=require('hump.gamestate')
  gs.registerEvents()

  states=require.tree('states')

  timer=require("hump.timer")

  ui=require("utils.ui")
  fade=require("utils.fade")

  gs.switch(states.splash)
end

function beginDraw()
  shove.beginDraw()
  shove.beginLayer("screen")
end

function endDraw()
  fade:draw()
  shove.endLayer()
  shove.endDraw()
end

function love.update(dt)
  timer.update(dt)
end

function love.draw()

end

function love.keypressed(key)

end
