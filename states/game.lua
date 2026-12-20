local game={}

function game:enter()
  self.input={}
  self.try=1
  self.tries={}
  self.outcomes={}
  self.word={"m","a","y","o"}

  self.sfx={
    right=love.audio.newSource("assets/sfx/sfxRight.wav","static"),
    wrong=love.audio.newSource("assets/sfx/sfxNo.wav","static"),
    kinda=love.audio.newSource("assets/sfx/sfxKinda.wav","static")
  }

  self.mayo=lg.newImage("assets/mayo.png")
end

function game:update(dt)

end

function game:draw()
  beginDraw()
    lg.clear(59/256, 110/256, 219/256)

    --psp larp background
    --[[for i=1,2 do
      lg.setColor(1,1,1,0.4)
      for x=0,gw do
        local y=math.cos((love.timer.getTime()/i)+(x*0.05)+i)*8+(16*i)+(math.sin((love.timer.getTime()/i)+(x*0.06)-i+2)*2)
        lg.rectangle("fill",x,gh-y,1,y)
      end
    end]]

    local w,h=48,48
    local x,y=gw/2-w/2,gh/2-h/2

    lg.setColor(0.5,0.5,0.5,1)
    lg.rectangle("fill",x,y+4,w-1,h-1,2,2)

    lg.setColor(1,1,1,1)
    lg.rectangle("fill",x,y,w-1,h-1,2,2)

    lg.setColor(0.5,0.5,0.5,1)
    local s=10
    local sc=s+1
    local lx,ly=4,4

    local ox=sc*(lx/2)+lx
    local oy=sc*(ly/2)+ly


    for y=0,ly-1 do
      for x=0,lx-1 do
        lg.rectangle("fill",x*sc+ox,y*sc+oy,s,s)
      end
    end

    lg.setColor(1,1,1,0.5)
    local p=math.min(math.max(#self.input-1,0),3)

    if self.try<=4 then
      lg.rectangle("fill",p*sc+ox,(self.try-1)*sc+oy,s,s)
    end

    lg.setColor(1,1,1,1)

    for i=1,#self.input do
        lg.print(self.input[i],(i-1)*sc+ox+2,(self.try-1)*sc+oy-3)
    end

    local colors={
      {0.3,0.3,0.3,1},
      {46/256, 191/256, 38/256},
      {224/256, 195/256, 27/256}
    }

    for y,v in ipairs(self.tries) do
      for i=1,#v do
        local c=self.outcomes[y][i]
        lg.setColor(colors[c+1])
        lg.rectangle("fill",(i-1)*sc+ox,(y-1)*sc+oy,s,s)
        lg.setColor(1,1,1,1)
        lg.print(v[i],(i-1)*sc+ox+2,(y-1)*sc+oy-3)
      end
    end

    lg.setColor(1,1,1,1)
  endDraw()
end

function game:keypressed(k)
  if k=="backspace" and #self.input>=1 then
    table.remove(self.input,#self.input)
  end

  if k=="return" and #self.input==4 then
    local t={}
    for k,v in ipairs(self.input) do
      table.insert(t,v)
    end
    table.insert(self.tries,t)

    table.insert(self.outcomes,{})
    local o=self.outcomes[#self.outcomes]
    local state="wrong"

    for k,v in ipairs(t) do
      local found=0
      table.insert(o,0)
      for i,j in ipairs(self.word) do
        if v==j then
          if k==i then
            found=1
            o[#o]=1
          else
            found=2
            o[#o]=2
          end
          state="kinda"
          break
        end
      end
    end

    self.sfx[state]:stop()
    self.sfx[state]:play()

    self.input={}
    self.try=self.try+1
  end
end

function game:textinput(k)
  if #self.input<4 then
    table.insert(self.input,k)
  end
end

return game
