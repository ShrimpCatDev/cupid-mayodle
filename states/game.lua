local game={}

mouse={x=0,y=0}
first=true
emojis={"⬛","🟩","🟨"}

function game:enter()
  fade:init()
  fade:fade(0.3,1,0)

  self.win=false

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

  self.endSfx={
    [true]=love.audio.newSource("assets/sfx/WIN.wav","static"),
    [false]=love.audio.newSource("assets/sfx/LOSE.wav","static")
  }

  self.mayo=lg.newImage("assets/mayo1.png")
  self.timer=timer:new()

  self.disp={}
  self.frozen=false

  self.over=ui:control(nil,0,0,gw,gh,false)
  self.over.txts={
    [true]="Genius! w0w!",
    [false]="YOU IDIOT"
  }
  self.over.txt="meow"
  self.over.preDraw=function(se)
    lg.setColor(0,0,0,0.7)
    lg.rectangle("fill",0,0,gw,gh)
    lg.setColor(1,1,1,1)
    cprint(se.txt,gw/2,16)
  end

  self.over.pressFunc=function(se)

  end

  local b=ui:control(self.over,10,10,8,8,true)
  local t="Share"

  local x,y,w,h=ui.drawButton(t,gw/2,64) --WHY DID I DO THIS TwT
  b.x,b.y,b.w,b.h=x-w/2,y,w,h

  b.colors={
    [true]={0.1,0.5,1,1},
    [false]={0.05,0.3,0.8,1}
  }
  b.state=1
  b.preDraw=function(se)
    ui.drawButton(t,se.x,se.y,se.colors[se.state],{1,1,1,1})
  end
  b.pressFunc=function(se)
    click:play()
    print("meow :3")
    local a={
      [true]=#self.outcomes,
      [false]='X'
    }

    local t="Mayodle "..date.." "..a[self.win].."/4"
    t=t.."\n"
    for k,v in ipairs(self.outcomes) do
      t=t.."\n"
      for i,j in ipairs(v) do
        print(j)
        t=t..emojis[j+1]
      end
    end
    print(t)
    love.system.setClipboardText(t)
  end
  b.updateFunc=function(se,dt)
    se.state=se.hover
  end
end

function game:update(dt)
  self.timer:update(dt)
  for k,v in ipairs(self.disp) do
    if v.update then v:update(dt) end
  end
  killStuff(self.disp)
  self.over:update(dt)
end

local colors={
  {0.3,0.3,0.3,1},
  {46/256, 191/256, 38/256},
  {224/256, 195/256, 27/256}
}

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

    lg.setColor(1,1,1,0.2)
    for y=-1,16 do
      for i=-1,16 do
        local w,h=self.mayo:getWidth(),self.mayo:getHeight()
        local d=1
        if y%2==0 then
          d=-1
        end
        local x=(i*w)+((love.timer.getTime()*d*4)%w)
        lg.draw(self.mayo,x,y*h)
      end
    end
    lg.setColor(1,1,1,1)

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

    if not self.frozen then
      lg.setColor(1,1,1,0.5)
      local p=math.min(#self.input,3)

      if self.try<=4 then
        lg.rectangle("fill",p*sc+ox,(self.try-1)*sc+oy,s,s)
      end
    end

    lg.setColor(1,1,1,1)

    for i=1,#self.input do
        lg.print(self.input[i],(i-1)*sc+ox+2,(self.try-1)*sc+oy-3)
    end

    for k,v in ipairs(self.disp) do
        if v.draw then v:draw() end
    end

    for y,v in ipairs(self.tries) do
      for i=1,#v do
        if y<#self.tries or not self.frozen then
          local c=self.outcomes[y][i]
          lg.setColor(colors[c+1])
          lg.rectangle("fill",(i-1)*sc+ox,(y-1)*sc+oy,s,s)
        end
        lg.setColor(1,1,1,1)
        lg.print(v[i],(i-1)*sc+ox+2,(y-1)*sc+oy-3)
      end
    end

    lg.setColor(1,1,1,1)
    self.over:draw()
  endDraw()
end

function game:keypressed(k)
  if not self.frozen and not self.over.show then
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

      self.frozen=true

      local s=10
      local sc=s+1
      local lx,ly=4,4

      local ox=sc*(lx/2)+lx
      local oy=sc*(ly/2)+ly

      self.disp={}
      self.timer:script(function(wait)
        for i=1,4 do
          local t={
              draw=function(se)
                local c=self.outcomes[#self.outcomes][i]
                lg.setColor(colors[c+1])
                lg.rectangle("fill",(i-1)*sc+ox,(#self.outcomes-1)*sc+oy,se.w,se.h)
              end,
              w=0,
              h=s
          }
          table.insert(self.disp,t)
          self.timer:tween(0.1,t,{w=s},"out-quad",function()

          end)
          wait(0.08)
        end
        wait(0.2)
        self.frozen=false

        self.win=false
        local did=0
        for i,j in ipairs(self.word) do
          print(t[i],j)
          if t[i]==j then
            did=did+1
          end
        end
        self.win=did>=4

        print(self.win)

        if self.try>4 or self.win then
          self.over.txt=self.over.txts[self.win]
          self.over.show=true
          self.endSfx[self.win]:play()
        end
      end)

      self.input={}
      self.try=self.try+1
      print(inspect(self.outcomes))
    end
  end
end

function game:textinput(k)
  if not self.frozen and not self.over.show then
    if #self.input<4 then
      table.insert(self.input,string.lower(k))
    end
  end
end

function game:mousepressed(x,y)
  local iv,mx,my=shove.mouseToViewport()
  if iv then
    self.over:press(mx,my)
  end
end

return game
