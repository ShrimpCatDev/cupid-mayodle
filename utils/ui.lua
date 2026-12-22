local ui={}

function ui:control(parent,x,y,w,h,show)
  local t={}

  t.parent=parent or nil
  t.x,t.y=x or 0,y or 0
  t.w,t.h=w or 3, h or 3
  t.show=false or show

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

return ui
