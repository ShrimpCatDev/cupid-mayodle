local title={}

function title:enter()
  fade:init()
  fade:fade(0.3,1,0)
  self.mayo=lg.newImage("assets/mayo1.png")

  local b=ui:control(nil,10,10,8,8,true)
  local t="Start"
  local x,y,w,h=ui.drawButton(t,gw/2,64)
  b.x,b.y,b.w,b.h=x-w/2,y,w,h

  b.colors={
    [true]={0.1,0.5,1,1},
    [false]={0.05,0.3,0.8,1}
  }

  b.preDraw=function(se)
    ui.drawButton(t,se.x,se.y,b.colors[se.hover],{1,1,1,1})
  end
  b.pressFunc=function(se)
    fade:fade(0.3,0,1,nil,function()
      gs.switch(states.game)
    end)
  end
  b.updateFunc=function(se,dt)
    se.state=se.hover
  end

  self.start=b
end

function title:update(dt)
  self.start:update(dt)
end

function title:draw()
  beginDraw()
    lg.clear(color("#db5e35"))
    lg.setColor(1,1,1,0.2)
    for y=-1,16 do
      for i=-1,16 do
        local w,h=self.mayo:getWidth(),self.mayo:getHeight()
        local d=1
        if y%2==0 then
          d=-1
        end
        local x=(i*w)
        lg.draw(self.mayo,x,y*h+math.cos(love.timer.getTime()*3+i*0.8)*4)
      end
    end
    lg.setColor(1,1,1,1)

    lg.setColor(0,0,0,0.5)
    cprint("-Mayodle-",gw/2+1,gh/2-24+1)
    lg.setColor(1,1,1,1)
    cprint("-Mayodle-",gw/2,gh/2-24)

    self.start:draw()

    fade:draw()
  endDraw()
end

function title:mousepressed(x,y)
  local iv,mx,my=shove.mouseToViewport()
  if iv and not fade.fading then
    self.start:press(mx,my)
  end
end

return title
