local ui={}

function ui:control(parent,x,y,w,h,show)
  local t={}

  t.parent=parent or nil
  t.x,t.y=x or 0,y or 0
  t.w,t.h=w or 3, h or 3

  t.show=show

  if t.parent then table.insert(t.parent.children,t) end

  t.children={}

  t.update=function(se,dt)
    if se.show then
      se.hover=false

      local iv,mx,my=shove.mouseToViewport()

      if iv and cupid.pointInside(se,mx,my) then
        se.hover=true
      end

      if se.updateFunc then se:updateFunc(dt) end

      for k,v in pairs(se.children) do
        if v.update then v:update(dt) end
      end
    end
  end

  t.draw=function(se)
    if se.show then
      if se.preDraw then se:preDraw() end
      lg.push()
      lg.translate(se.x,se.y)
      for k,v in pairs(se.children) do
        if v.draw then v:draw() end
      end
      lg.pop()
    end
  end

  t.press=function(se,x,y)
    if se.show then
      if cupid.pointInside(se,x,y) then
        if se.pressFunc then se:pressFunc(x,y) end
        for k,v in pairs(se.children) do
          if v.press then v:press(x,y) end
        end
      end
    end
  end

  return t
end

function ui.drawButton(t,x,y,bc,tc)
  local f=lg.getFont()
  local tw=f:getWidth(t)
  local padding=2

  local w,h=(tw+padding),(f:getHeight()-2+padding)

  local c1={0,0,0,1}
  local c2={1,1,1,1}

  lg.setColor(0,0,0,0.5)
  lg.rectangle("fill",x+1,y+1,w,h-2,2,2)

  lg.setColor(bc or c1)
  lg.rectangle("fill",x,y,w,h-2,2,2)
  lg.setColor(tc or c2)
  lg.print(t,x+(padding/2),y-2)
  lg.setColor(1,1,1,1)

  return x,y,w,(f:getHeight()-2+padding)
end

return ui
