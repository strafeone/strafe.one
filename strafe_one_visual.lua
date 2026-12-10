-- strafe.one UI recreation / visual mockup only.
-- Roblox client Luau. Uses PlayerGui and standard Roblox UI APIs only.
-- No game modifications, ESP, aim logic, injection, remote requests or filesystem access.
local Players = game:GetService('Players')
local UIS = game:GetService('UserInputService')
local player = Players.LocalPlayer
assert(player, 'Run on the Roblox client')
local pg = player:WaitForChild('PlayerGui')
local old = pg:FindFirstChild('strafe_one_visual')
if old then old:Destroy() end
local C = {
    bg = Color3.fromRGB(20,20,20), header = Color3.fromRGB(20,20,20),
    section = Color3.fromRGB(28,28,28), edge = Color3.fromRGB(37,37,37),
    field = Color3.fromRGB(31,31,31), check = Color3.fromRGB(32,32,32),
    text = Color3.fromRGB(128,128,128), muted = Color3.fromRGB(97,97,97),
    bright = Color3.fromRGB(181,181,181), accent = Color3.fromRGB(177,194,218),
    white = Color3.fromRGB(255,255,255)
}
local function make(class, parent, props)
    local o = Instance.new(class)
    for k,v in pairs(props or {}) do o[k] = v end
    o.Parent = parent
    return o
end
local function rect(parent,x,y,w,h,color,z)
    return make('Frame',parent,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundColor3=color or C.bg,BorderSizePixel=0,ZIndex=z or 2})
end
local function round(o,r) make('UICorner',o,{CornerRadius=UDim.new(0,r or 2)}) end
local function stroke(o,col,th) return make('UIStroke',o,{Color=col or C.edge,Thickness=th or 1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border}) end
local function label(parent,text,x,y,w,h,col,size,z)
    return make('TextLabel',parent,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundTransparency=1,Text=text,TextColor3=col or C.text,Font=Enum.Font.Arial,TextSize=size or 9,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=z or 3})
end
local function button(parent,text,x,y,w,h,col,bg,z)
    return make('TextButton',parent,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundColor3=bg or C.bg,BackgroundTransparency=bg and 0 or 1,BorderSizePixel=0,Text=text,TextColor3=col or C.text,TextSize=9,Font=Enum.Font.Arial,AutoButtonColor=false,ZIndex=z or 4})
end
local function box(parent,text,x,y,w,h,z)
    local b=make('TextBox',parent,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundColor3=C.field,BorderSizePixel=0,Text=text,TextColor3=C.bright,Font=Enum.Font.Arial,TextSize=9,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,ZIndex=z or 4})
    make('UIPadding',b,{PaddingLeft=UDim.new(0,4),PaddingRight=UDim.new(0,4)})
    return b
end
local gui=make('ScreenGui',pg,{Name='strafe_one_visual',ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=999,ZIndexBehavior=Enum.ZIndexBehavior.Global})
local root=make('Frame',gui,{Name='Window',Size=UDim2.fromOffset(494,306),Position=UDim2.fromOffset(0,0),BackgroundColor3=C.bg,BorderSizePixel=0,Active=true,ZIndex=2})
round(root,5); stroke(root,Color3.fromRGB(35,42,51),1)
local scale=make('UIScale',root,{Scale=1})
local header=rect(root,4,4,486,25,C.header,3); round(header,3)
local brand=label(header,'strafe.one',34,0,85,24,C.accent,9,5); brand.Font=Enum.Font.ArialBold
-- Silhouette traced from the supplied original screenshot; contiguous runs, no emoji or asset dependency.
local bunny={
    '0000000000000000000000',
    '0000000100011000000000',
    '0000000111111100000000',
    '0000000111111110000000',
    '0000000011111110000000',
    '0000000011111110000000',
    '0000000001111111000000',
    '0000000000111111000000',
    '0000000000001111110000',
    '0000000010111111111000',
    '0000011111111111111000',
    '0000111111111111111000',
    '0001111111111111111000',
    '0001111111111111111000',
    '0011111111111111100000',
    '0011111111111110000000',
    '0011111111111110000000',
    '0011111111111111000000',
    '0001111111100011000000',
    '0000000000000000000000',
 }
for y,line in ipairs(bunny) do
    local x=1
    while x<=#line do
        if line:sub(x,x)=='1' then
            local start=x
            repeat x=x+1 until x>#line or line:sub(x,x)~='1'
            rect(header,10+start-1,1+y-1,x-start,1,C.accent,5)
        else x=x+1 end
    end
end
-- Geometric monochrome icons (avoid Roblox emoji/fallback glyphs).
local function segment(p,x1,y1,x2,y2,col,z,width)
    local dx,dy=x2-x1,y2-y1
    local len=math.sqrt(dx*dx+dy*dy)
    local t=rect(p,(x1+x2-len)/2,(y1+y2-(width or 1))/2,len,width or 1,col,z)
    t.Rotation=math.deg(math.atan2(dy,dx))
    return t
end
local function path(p,pts,col,z,width)
    for i=1,#pts-1 do segment(p,pts[i][1],pts[i][2],pts[i+1][1],pts[i+1][2],col,z,width) end
end
local function ring(p,x,y,r,col,z)
    local o=rect(p,x-r,y-r,r*2,r*2,col,z); o.BackgroundTransparency=1; round(o,r); stroke(o,col,1); return o
end
local function drawIcon(p,name,x,y,col,z)
    local f=rect(p,x,y,12,12,C.bg,z); f.BackgroundTransparency=1
    local function l(a,b,c,d,w) segment(f,a,b,c,d,col,z+1,w or 1) end
    local function poly(pts) path(f,pts,col,z+1,1) end
    if name=='enemy' then
        l(2,2,10,10,1.4); l(10,2,2,10,1.4); l(1,7,5,11); l(7,11,11,7)
    elseif name=='team' then
        poly({{6,1},{10,3},{10,7},{9,9},{6,11},{3,9},{2,7},{2,3},{6,1}})
    elseif name=='world' or name=='gear' then
        local r=name=='gear' and 3.2 or 2.5; ring(f,6,6,r,col,z+1)
        for i=0,7 do local a=i*math.pi/4; local ca,sa=math.cos(a),math.sin(a); l(6+ca*(r+1),6+sa*(r+1),6+ca*5,6+sa*5) end
    elseif name=='local' or name=='agents' then
        ring(f,6,3,2,col,z+1); poly({{2,11},{2,9},{4,7},{8,7},{10,9},{10,11}})
    elseif name=='weapons' then
        poly({{1,3},{11,3},{11,5},{7,5},{6,9},{3,9},{4,5},{1,5},{1,3}})
    elseif name=='knives' then
        l(2,10,9,3,1.5); poly({{5,4},{11,1},{9,7},{5,8}}); l(2,6,6,10)
    elseif name=='gloves' then
        poly({{2,10},{2,5},{4,5},{4,2},{6,2},{6,5},{7,2},{9,3},{10,7},{8,11},{4,11},{2,10}})
    else
        poly({{1,3},{11,3},{11,10},{1,10},{1,3}}); l(1,6,11,6)
    end
end
local body=rect(root,8,33,478,264,C.bg,3)
local resize=button(root,'',478,290,15,15,nil,nil,25)
segment(resize,4,12,12,4,Color3.fromRGB(60,64,68),26,1)
local state, defaults, profiles = {}, {}, {}
local connections={}
local function connect(signal,fn) local c=signal:Connect(fn); table.insert(connections,c); return c end
local alive=true
local function deep(t) local out={} for k,v in pairs(t) do out[k]=type(v)=='table' and deep(v) or v end return out end
local function get(k,default)
    if defaults[k]==nil then defaults[k]=type(default)=='table' and deep(default) or default end
    if state[k]==nil then state[k]=type(default)=='table' and deep(default) or default end
    return state[k]
end
local popup, keyCapture, sliderDrag, windowDrag
local active='visual'
local sub={visual='enemy',skins='weapons'}
local chosenWeapon=''
local render
local tabButtons={}
local function closePopup() if popup then popup:Destroy(); popup=nil end end
local function clearInteractions()
    closePopup()
    if keyCapture and keyCapture.b.Parent then keyCapture.b.Text=state[keyCapture.k] end
    keyCapture=nil; sliderDrag=nil
end
local function pointer(input) return Vector2.new(input.Position.X,input.Position.Y) end
local function rootPoint(obj) return (obj.AbsolutePosition-root.AbsolutePosition)/scale.Scale end
local function popAt(anchor,w,h)
    closePopup()
    local p=rootPoint(anchor)
    local x=math.clamp(p.X+anchor.AbsoluteSize.X/scale.Scale-w,4,490-w)
    local y=p.Y+anchor.AbsoluteSize.Y/scale.Scale+3
    if y+h>300 then y=math.max(30,p.Y-h-3) end
    popup=rect(root,x,y,w,h,Color3.fromRGB(25,25,25),40); round(popup,3); stroke(popup)
    return popup
end
local function section(parent,x,y,w,name)
    local p=rect(parent,x,y,w,17,C.section,4)
    rect(p,0,0,2,17,C.accent,5)
    label(p,name,6,0,w-8,17,C.bright,9,5)
    return p
end
local function plain(parent,text,x,y,w,h,cb,z)
    local b=button(parent,text,x,y,w,h,C.text,C.field,z); round(b,1); stroke(b,C.edge)
    b.Activated:Connect(cb or function() end)
    b.MouseEnter:Connect(function() b.TextColor3=C.bright end)
    b.MouseLeave:Connect(function() b.TextColor3=C.text end)
    return b
end
local function color3(v) return Color3.fromRGB(v[1],v[2],v[3]) end
local function colorswatch(parent,k,x,y,default)
    local v=get(k,default or {255,255,255})
    local b=button(parent,'',x,y,17,9,nil,color3(v),7); round(b,1); stroke(b,Color3.fromRGB(60,60,60),.5)
    b.Activated:Connect(function()
        if popup and popup.Name==k then closePopup(); return end
        local p=popAt(b,155,111); p.Name=k
        label(p,'color',6,3,100,15,C.bright,10,41)
        local preview=rect(p,123,5,24,12,color3(state[k]),42); round(preview,2)
        local vals={}
        local function refreshColor()
            local cv=state[k]; local cc=color3(cv); b.BackgroundColor3=cc; preview.BackgroundColor3=cc
            for i=1,3 do vals[i].fill.Size=UDim2.fromScale(cv[i]/255,1); vals[i].n.Text=tostring(cv[i]) end
        end
        local channelColors={Color3.fromRGB(160,75,75),Color3.fromRGB(80,155,90),Color3.fromRGB(75,105,180)}
        for i=1,3 do
            label(p,({'r','g','b'})[i],7,20+(i-1)*20,12,16,C.text,10,42)
            local track=rect(p,21,26+(i-1)*20,100,3,C.edge,42)
            local fill=rect(track,0,0,100,3,channelColors[i],43)
            local n=label(p,'',126,20+(i-1)*20,26,16,C.bright,10,42)
            local hit=button(p,'',19,20+(i-1)*20,104,16,nil,nil,45)
            vals[i]={fill=fill,n=n}
            hit.InputBegan:Connect(function(input)
                if input.UserInputType==Enum.UserInputType.MouseButton1 then
                    local function update(pos)
                        if not p.Parent then sliderDrag=nil; return end
                        state[k][i]=math.floor(math.clamp((pos.X-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)*255+.5); refreshColor()
                    end
                    sliderDrag=update; update(pointer(input))
                end
            end)
        end
        plain(p,'white',7,84,44,17,function() state[k]={255,255,255}; refreshColor() end,44)
        plain(p,'reset',55,84,44,17,function() state[k]=deep(defaults[k]); refreshColor() end,44)
        plain(p,'ok',103,84,44,17,closePopup,44)
        refreshColor()
    end)
    return b
end
local function keybind(parent,k,x,y,w,default)
    local b=plain(parent,get(k,default or 'none'),x,y,w or 34,13,nil,7)
    b.Activated:Connect(function() clearInteractions(); keyCapture={k=k,b=b}; b.Text='...' end)
    return b
end
local function gear(parent,k,x,y)
    local b=button(parent,'',x,y,12,12,C.muted,C.field,7); round(b,2); drawIcon(b,'gear',0,0,C.muted,8)
    b.Activated:Connect(function()
        local p=popAt(b,118,66)
        label(p,'display options',6,3,106,14,C.bright,10,41)
        for i,mode in ipairs({'always','visible only','hidden only'}) do
            local a=button(p,mode,5,18+(i-1)*14,108,14,get(k..'.mode','always')==mode and C.accent or C.text,C.field,43)
            a.Activated:Connect(function() state[k..'.mode']=mode; closePopup() end)
        end
    end)
end
local function toggle(parent,k,text,x,y,w,opts)
    opts=opts or {}; local enabled=get(k,opts.default or false)
    local check=rect(parent,x,y+3,9,9,C.check,5); round(check,1); stroke(check,Color3.fromRGB(42,42,42),.5)
    local dot=rect(check,2,2,5,5,C.accent,6); dot.Visible=enabled
    local title=label(parent,text,x+15,y,w-18,15,enabled and C.bright or C.muted,9,5)
    local endx=x+w
    if opts.gear then endx=endx-14; gear(parent,k,endx,y+1) elseif opts.colors and opts.alignGear then endx=endx-14 end
    if opts.colors then
        for i=opts.colors,1,-1 do endx=endx-22; colorswatch(parent,k..'.color'..i,endx,y+3,opts.palette and opts.palette[i]) end
    end
    if opts.key then endx=endx-35; keybind(parent,k..'.key',endx,y+1,34,opts.bind) end
    title.Size=UDim2.fromOffset(math.max(10,endx-x-17),15)
    local hit=button(parent,'',x,y,math.max(12,endx-x-1),15,nil,nil,6)
    hit.Activated:Connect(function() state[k]=not state[k]; dot.Visible=state[k]; title.TextColor3=state[k] and C.bright or C.muted end)
    hit.MouseEnter:Connect(function() title.TextColor3=C.bright end)
    hit.MouseLeave:Connect(function() title.TextColor3=state[k] and C.bright or C.muted end)
end
local function dropdown(parent,k,x,y,w,choices,default)
    local b=plain(parent,get(k,default or choices[1]),x,y,w,13,nil,7); b.TextXAlignment=Enum.TextXAlignment.Left
    make('UIPadding',b,{PaddingLeft=UDim.new(0,4)})
    label(b,'▾',w-12,0,10,13,C.muted,9,8)
    b.Activated:Connect(function()
        if popup and popup.Name==k then closePopup(); return end
        local p=popAt(b,w,#choices*15+6); p.Name=k
        for i,v in ipairs(choices) do
            local a=button(p,v,3,3+(i-1)*15,w-6,14,v==state[k] and C.accent or C.text,C.field,43)
            a.Activated:Connect(function() state[k]=v; b.Text=v; closePopup() end)
        end
    end)
    return b
end
local function slider(parent,k,text,x,y,w,min,max,default,step)
    step=step or 1; get(k,default)
    label(parent,text,x,y,w,13,C.text,9,5)
    local track=rect(parent,x,y+15,w,2,C.edge,5)
    local fill=rect(track,0,0,0,2,C.accent,6)
    local knob=rect(parent,x,y+13,3,6,C.bright,7); round(knob,1)
    local val=label(parent,'',x,y+19,w,13,C.bright,9,5)
    local hit=button(parent,'',x,y+10,w,15,nil,nil,8)
    local function draw()
        local f=(state[k]-min)/(max-min)
        fill.Size=UDim2.fromScale(f,1); knob.Position=UDim2.fromOffset(x+f*(w-3),y+13)
        val.Text=string.format('%.2f',state[k]); val.Position=UDim2.fromOffset(x+math.clamp(f*w-15,0,w-39),y+19); val.Size=UDim2.fromOffset(39,13)
    end
    hit.InputBegan:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.MouseButton1 then
            local function update(pos)
                if not hit.Parent then sliderDrag=nil; return end
                local f=math.clamp((pos.X-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)
                state[k]=math.clamp(min+math.floor(f*(max-min)/step+.5)*step,min,max); draw()
            end
            sliderDrag=update; update(pointer(input))
        end
    end)
    draw()
end
local function scroll(parent,x,y,w,h,canvas)
    local s=make('ScrollingFrame',parent,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),CanvasSize=UDim2.fromOffset(0,canvas),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,ScrollBarImageColor3=Color3.fromRGB(58,58,58),ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=4,ClipsDescendants=true})
    return s
end
local function side(items,icons,width)
    width=width or 78
    for i,name in ipairs(items) do
        local y=(i-1)*24; local selected=sub[active]==name
        local b=button(body,'',0,y,width,19,nil,selected and C.section or nil,5)
        if selected then rect(b,0,0,1,19,C.accent,6) end
        drawIcon(b,name,9,3,selected and C.bright or C.muted,6)
        label(b,name,25,0,width-26,19,selected and C.bright or C.muted,9,6)
        b.Activated:Connect(function() sub[active]=name; render() end)
    end
end
local function visual()
    side({'enemy','team','world','local'},{'⚔','⬡','☼','♙'},75)
    local cat=sub.visual; local prefix='visual.'..cat..'.'
    section(body,81,0,194,cat=='enemy' and 'enemy esp' or cat=='team' and 'team esp' or cat=='world' and 'world esp' or 'local visuals')
    section(body,281,0,197,cat=='enemy' and 'enemy chams' or cat=='team' and 'team chams' or cat=='world' and 'world options' or 'local chams')
    local function a(k,t,i,o) toggle(body,prefix..k,t,87,22+(i-1)*19,187,o) end
    local function b(k,t,i,o) toggle(body,prefix..k,t,287,22+(i-1)*19,190,o) end
    if cat=='enemy' or cat=='team' then
        a('enable','enable esp',1); a('box','box',2,{colors=2}); a('health','health bar',3,{colors=2,gear=true}); a('armor','armor bar',4,{colors=2,gear=true}); a('name','name',5,{colors=1,gear=true}); a('weapon','weapon',6,{colors=1,gear=true}); a('distance','distance',7,{colors=1,gear=true}); a('bones','bones',8,{colors=2})
        b('chams','enable chams',1,{colors=2,gear=true}); b('glow','enable glow',2,{colors=1})
    elseif cat=='world' then
        a('enable','enable esp',1); a('weapons','dropped weapons',2,{colors=1}); a('grenades','grenades',3,{colors=1}); a('bomb','bomb',4,{colors=1}); a('projectiles','projectiles',5,{colors=1})
        b('night','night mode',1,{colors=1}); b('sky','sky color',2,{colors=1}); b('fog','fog color',3,{colors=1}); slider(body,prefix..'brightness','brightness',287,88,183,0,100,100,1)
    else
        a('crosshair','crosshair',1,{colors=1}); a('thirdperson','third person',2,{key=true}); a('fov','fov changer',3); slider(body,prefix..'viewfov','viewmodel fov',87,84,182,40,140,90,1)
        b('hands','hands chams',1,{colors=1}); b('weapon','weapon chams',2,{colors=1}); b('glow','local glow',3,{colors=1})
    end
end
local function aimbot()
    section(body,0,0,232,'main settings'); section(body,239,0,239,'targeting')
    local s=scroll(body,1,20,232,243,313)
    local rows={{'enable','enable aimbot',{key=true,bind='m1'}},{'prefer','prefer body'},{'silent','silent'},{'visible','only visible',{default=true}},{'nospread','nospread'},{'override','override visible',{key=true}},{'chicken','aim at chickens'}}
    for i,r in ipairs(rows) do toggle(s,'aim.'..r[1],r[2],5,(i-1)*18,218,r[3]) end
    slider(s,'aim.fov','fov',5,127,218,0,180,6,.1); slider(s,'aim.smooth','smoothing',5,164,218,0,30,4,.1)
    section(s,0,202,227,'recoil control'); toggle(s,'aim.rcs','enable recoil control',5,224,218); slider(s,'aim.rcsx','horizontal',5,244,218,0,100,50,1); slider(s,'aim.rcsy','vertical',5,278,218,0,100,50,1)
    dropdown(body,'aim.hitbox',244,22,158,{'None','head','neck','chest','stomach','pelvis'},'None'); label(body,'hitbox',407,22,68,13,C.text,9,5)
    section(body,239,42,239,'triggerbot'); toggle(body,'aim.trigger','enable triggerbot',245,62,228,{key=true}); slider(body,'aim.delay','delay (ms)',245,85,226,0,250,50,1); slider(body,'aim.chance','hitchance',245,124,226,0,100,50,1)
end
local function misc()
    section(body,0,0,233,'movement'); section(body,239,0,239,'other')
    local move={{'bhop','bhop',{default=true}},{'edgejump','edge jump',{key=true}},{'edgebug','edge bug',{key=true}},{'longjump','long jump',{key=true}},{'minijump','mini jump',{key=true}},{'ladder','fast ladder',{key=true}},{'jumpbug','jump bug',{key=true}},{'pixelsurf','pixelsurf',{key=true}}}
    for i,r in ipairs(move) do toggle(body,'misc.'..r[1],r[2],5,21+(i-1)*18,224,r[3]) end
    local s=scroll(body,239,19,239,244,293)
    local opts={{'velocity','velocity indicator',{colors=2,palette={{255,255,255},{77,77,77}}}},{'keyind','keybind indicator',{colors=2,palette={{255,255,255},{43,211,52}}}},{'keystrokes','keystrokes',{colors=1}},{'keylist','keybind list'},{'spec','spectator list'},{'practice','practice'},{'pixel','pixelsurf helper',{colors=1}},{'watermark','watermark',{default=true}},{'accent','custom menu accent',{colors=1,palette={{177,194,218}}}},{'menu','custom menu key',{key=true,bind='ins'}}}
    for i,r in ipairs(opts) do toggle(s,'misc.'..r[1],r[2],5,(i-1)*18,229,r[3]) end
    section(s,0,184,234,'removals')
    for i,v in ipairs({'remove smoke','remove flash','remove scope','remove fog','remove shadows'}) do toggle(s,'misc.removal.'..v,v,5,204+(i-1)*17,224) end
end
local lists={weapons={'Desert Eagle','Dual Berettas','Five-SeveN','Glock-18','AK-47','AUG','AWP','FAMAS','G3SG1','Galil AR','M249','M4A4','MAC-10','P90','MP5-SD','UMP-45','XM1014','PP-Bizon','MAG-7','Negev','Sawed-Off','Tec-9','P2000','MP7','MP9','Nova','P250','SCAR-20','SG 553','SSG 08','M4A1-S','USP-S','CZ75-Auto','R8 Revolver'},knives={'Bayonet','Butterfly Knife','Karambit','M9 Bayonet','Talon Knife','Flip Knife','Gut Knife','Huntsman Knife','Stiletto Knife','Skeleton Knife','Ursus Knife','Kukri Knife'},gloves={'Sport Gloves','Driver Gloves','Specialist Gloves','Moto Gloves','Hand Wraps','Bloodhound Gloves','Hydra Gloves','Broken Fang Gloves'},agents={'Default','Special Agent Ava','Number K','The Doctor','Cmdr. Mae','Sir Bloody Miami Darryl'},inventory={'Demo item 01','Demo item 02'}}
local function skins()
    side({'weapons','knives','gloves','agents','inventory'},{'⚑','♢','♧','♙','▤'},79)
    section(body,81,0,170,'items'); section(body,257,0,221,'skin options')
    local cat=sub.skins; local list=lists[cat]
    local search=box(body,get('skins.search.'..cat,''),87,22,158,14); search.PlaceholderText=''
    local s=scroll(body,87,40,159,218,#list*13)
    local function redrawList()
        s:ClearAllChildren(); local filter=string.lower(search.Text); local n=0
        for _,name in ipairs(list) do
            if filter=='' or string.find(string.lower(name),filter,1,true) then
                local b=button(s,name,1,n*13,154,13,chosenWeapon==name and C.accent or C.bright,chosenWeapon==name and C.section or nil,6); b.TextXAlignment=Enum.TextXAlignment.Left
                make('UIPadding',b,{PaddingLeft=UDim.new(0,3)})
                if chosenWeapon==name then rect(b,0,0,1,13,C.accent,7) end
                b.Activated:Connect(function() chosenWeapon=name; render() end); n=n+1
            end
        end
        s.CanvasSize=UDim2.fromOffset(0,n*13)
    end
    search:GetPropertyChangedSignal('Text'):Connect(function() state['skins.search.'..cat]=search.Text; redrawList() end); redrawList()
    if chosenWeapon=='' or not table.find(list,chosenWeapon) then label(body,'select a weapon on the left',278,43,190,15,C.muted,9,5); return end
    local p='skins.'..cat..'.'..chosenWeapon..'.'
    label(body,chosenWeapon,264,22,207,17,C.bright,9,5)
    toggle(body,p..'enabled','enable skin',264,43,207)
    label(body,'finish',264,64,65,14,C.text,9,5); dropdown(body,p..'finish',329,64,141,{'Default','Doppler','Fade','Marble Fade','Slaughter','Case Hardened','Crimson Web','Vanilla'},'Default')
    slider(body,p..'wear','wear',264,86,206,0,1,.05,.01); slider(body,p..'seed','pattern seed',264,124,206,0,1000,0,1)
    toggle(body,p..'stattrak','stattrak',264,164,205)
    local tag=box(body,get(p..'name',''),264,185,206,15); tag.PlaceholderText='name tag'; tag.FocusLost:Connect(function() state[p..'name']=tag.Text end)
    plain(body,'apply (preview)',264,208,206,18,function() state[p..'applied']=true end)
end
local currentProfile=''
local function settings()
    section(body,0,0,230,'config manager'); section(body,237,0,241,'lua engine - coming soon...')
    local s=scroll(body,5,22,221,176,176)
    local names={} for name in pairs(profiles) do table.insert(names,name) end table.sort(names)
    if #names==0 then table.insert(names,'preset') end
    s.CanvasSize=UDim2.fromOffset(0,math.max(176,#names*14))
    for i,name in ipairs(names) do
        local b=button(s,name,0,(i-1)*14,220,13,C.bright,(currentProfile==name or (#names==1 and currentProfile=='')) and Color3.fromRGB(53,53,53) or C.field,6); b.TextXAlignment=Enum.TextXAlignment.Left
        b.Activated:Connect(function() currentProfile=name; render() end)
    end
    local nameBox=box(body,currentProfile~='' and currentProfile or get('config.name','cfg1337'),5,201,220,15)
    local status=label(body,'',5,237,220,15,C.muted,9,5)
    local function name() return nameBox.Text:match('^%s*(.-)%s*$') end
    plain(body,'save',5,220,69,14,function() local n=name(); if n~='' then profiles[n]=deep(state); currentProfile=n; render() end end)
    plain(body,'load',78,220,69,14,function() local n=currentProfile~='' and currentProfile or name(); if profiles[n] then state=deep(profiles[n]); render() else status.Text='no saved profile' end end)
    plain(body,'delete',151,220,74,14,function() local n=currentProfile~='' and currentProfile or name(); profiles[n]=nil; currentProfile=''; render() end)
    -- Empty Lua-engine panel intentionally matches the reference.
end
local builders={aimbot=aimbot,visual=visual,misc=misc,skins=skins,settings=settings}
render=function()
    clearInteractions(); body:ClearAllChildren()
    for name,t in pairs(tabButtons) do t.b.TextColor3=name==active and C.bright or C.muted; t.line.Visible=name==active end
    builders[active]()
end
local tabs={'aimbot','visual','misc','skins','settings'}
local widths={56,54,52,52,53}; local tx=211
for i,name in ipairs(tabs) do
    local w=widths[i]; local b=button(header,name,tx,0,w,24,C.muted,nil,6)
    local line=rect(b,math.floor(w/2)-9,22,18,1,C.accent,7); line.Visible=false
    tabButtons[name]={b=b,line=line}
    b.Activated:Connect(function() active=name; render() end); tx=tx+w
end
local function viewport()
    local v=gui.AbsoluteSize
    if v.X>0 and v.Y>0 then return v end
    local cam=workspace.CurrentCamera; return cam and cam.ViewportSize or Vector2.new(1280,720)
end
local function setPosition(x,y)
    local v=viewport(); local s=scale.Scale
    root.Position=UDim2.fromOffset(math.clamp(x,0,math.max(0,v.X-494*s)),math.clamp(y,0,math.max(0,v.Y-306*s)))
end
local function initialPosition()
    -- The source window covers 494/1423 of the screen width, not 494 Roblox logical pixels.
    local v=viewport(); scale.Scale=math.min(v.X*(494/1423)/494,v.Y*(306/799)/306); setPosition((v.X-494*scale.Scale)/2,(v.Y-306*scale.Scale)/2)
end
initialPosition()
local dragArea=button(header,'',0,0,210,25,nil,nil,9)
dragArea.InputBegan:Connect(function(i)
    if i.UserInputType==Enum.UserInputType.MouseButton1 then closePopup(); windowDrag={mode='move',start=pointer(i),pos=Vector2.new(root.Position.X.Offset,root.Position.Y.Offset)} end
end)
resize.InputBegan:Connect(function(i)
    if i.UserInputType==Enum.UserInputType.MouseButton1 then closePopup(); windowDrag={mode='size',start=pointer(i),s=scale.Scale} end
end)
connect(UIS.InputChanged,function(i)
    if i.UserInputType~=Enum.UserInputType.MouseMovement then return end
    local p=pointer(i)
    if windowDrag then
        local delta=p-windowDrag.start
        if windowDrag.mode=='move' then setPosition(windowDrag.pos.X+delta.X,windowDrag.pos.Y+delta.Y)
        else
            local v=viewport(); local max=math.min(2.4,v.X/494,v.Y/306); local change=(delta.X*494+delta.Y*306)/(494*494+306*306)
            scale.Scale=math.clamp(windowDrag.s+change,math.min(.35,max),max); setPosition(root.Position.X.Offset,root.Position.Y.Offset)
        end
    elseif sliderDrag then sliderDrag(p) end
end)
connect(UIS.InputEnded,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then windowDrag=nil; sliderDrag=nil end end)
connect(UIS.InputBegan,function(i,processed)
    if not alive then return end
    if keyCapture and (i.UserInputType==Enum.UserInputType.Keyboard or i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.MouseButton2 or i.UserInputType==Enum.UserInputType.MouseButton3) then
        local k=keyCapture; keyCapture=nil
        if i.UserInputType~=Enum.UserInputType.Keyboard then
            state[k.k]='m'..i.UserInputType.Name:sub(-1)
        elseif i.KeyCode~=Enum.KeyCode.Escape then
            state[k.k]=(i.KeyCode==Enum.KeyCode.Backspace or i.KeyCode==Enum.KeyCode.Delete) and 'none' or string.lower(i.KeyCode.Name)
        end
        if k.b.Parent then k.b.Text=state[k.k] end; return
    end
    if i.UserInputType==Enum.UserInputType.Keyboard and i.KeyCode==Enum.KeyCode.Insert then
        if UIS:GetFocusedTextBox() then return end
        gui.Enabled=not gui.Enabled; clearInteractions(); windowDrag=nil; return
    end
    if popup and i.UserInputType==Enum.UserInputType.MouseButton1 then
        local p=pointer(i); local a=popup.AbsolutePosition; local b=a+popup.AbsoluteSize
        if p.X<a.X or p.Y<a.Y or p.X>b.X or p.Y>b.Y then closePopup() end
    end
end)
connect(gui.Destroying,function() alive=false; for _,c in ipairs(connections) do c:Disconnect() end end)
render()
