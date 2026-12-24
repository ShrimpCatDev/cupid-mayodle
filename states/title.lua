local title={}

function title:enter()
  fade:init()
  fade:fade(0.3,1,0)
  self.mayo=lg.newImage("assets/mayo1.png")
end

function title:update()

end

function title:draw()
  beginDraw()
    lg.clear(color("#2fad59"))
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

    fade:draw()
  endDraw()
end

return title
