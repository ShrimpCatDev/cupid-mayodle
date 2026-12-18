local game={}

function game:enter()

end

function game:update(dt)

end

function game:draw()
  beginDraw()
    lg.clear(0.1,0.5,1,1)
    --lg.setColor(0,0,0,1)
    --lg.print("Hello world!",1,1-4)

    --psp larp background
    for i=1,2 do
      lg.setColor(1,1,1,0.4)
      for x=0,gw do
        local y=math.cos((love.timer.getTime()/i)+(x*0.05)+i)*8+(16*i)+(math.sin((love.timer.getTime()/i)+(x*0.06)-i+2)*2)
        lg.rectangle("fill",x,gh-y,1,y)
      end
    end

    --[[lg.setColor(0.5,0.5,0.5,1)
    local s=10
    local sc=s+1
    local lx,ly=4,4

    for y=0,ly-1 do
      for x=0,lx-1 do
        lg.rectangle("fill",x*sc,y*sc,s,s)
      end
    end
    lg.setColor(1,1,1,1)]]
  endDraw()
end

function game:keypressed(k)

end

function game:textinput(k)

end

return game
