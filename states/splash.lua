local splash={}

function splash:enter()
  fade:init()
  fade:fade(0.3,1,0)
  self.img=lg.newImage("assets/shrimpTitle.png")

  self.state=2

  timer.script(function(wait)
    --[[wait(1.5)
    fade:fade(0.3,0,1)
    wait(0.4)
    self.state=2
    fade:fade(0.3,1,0)]]
    wait(2)
    fade:fade(0.5,0,1,nil,function()
        gs.switch(states.title)
    end)
  end)

end

function splash:update()

end

function splash:draw()
  beginDraw()
    if self.state==1 then
      local i=self.img
      lg.draw(i,gw/2-i:getWidth()/2,gh/2-i:getHeight()/2)
    else
      cprint("For Aquaweilend",gw/2,gh/2-6)
    end
  endDraw()
end

return splash
