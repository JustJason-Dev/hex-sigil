local sigils, bucket = {}, nil
local function polygon(n, radius, step, rotation)
 local points={}
 for i=0,n do local a=rotation+2*math.pi*((i*step)%n)/n; points[#points+1]={math.cos(a)*radius,math.sin(a)*radius} end
 return points
end
local function circle(r) return polygon(Config.Segments,r,1,0) end
local shapes={
 {circle(1),circle(.86),polygon(5,.82,2,math.pi/2)},
 {circle(1),circle(.86),polygon(3,.82,1,math.pi/2),polygon(3,.82,1,-math.pi/2)},
 {circle(1),polygon(4,.9,1,0),polygon(4,.9,1,math.pi/4),circle(.3)},
 {circle(1),circle(.8),polygon(7,.76,3,math.pi/2)},
 {circle(1),circle(.88),polygon(6,.8,1,0),polygon(3,.65,1,math.pi/2),circle(.22)},
 {circle(1),polygon(8,.9,3,0),circle(.4),polygon(4,.35,1,0)}
}
local function curve(n, fn)
 local t={} for i=0,n do local x,y=fn(i/n); t[#t+1]={x,y} end return t
end
local function arc(x,y,r,a,b)
 return curve(math.max(12,math.ceil(Config.Segments*math.abs(b-a)/(2*math.pi))),function(t) local u=a+(b-a)*t; return x+r*math.cos(u),y+r*math.sin(u) end)
end
local pi=math.pi
local function ring(x,y,r) return arc(x,y,r,0,2*pi) end
local function rotate(path,a)
 local t={} for _,v in ipairs(path) do t[#t+1]={v[1]*math.cos(a)-v[2]*math.sin(a),v[1]*math.sin(a)+v[2]*math.cos(a)} end return t
end
local function add(paths) table.insert(paths,1,circle(1)); shapes[#shapes+1]=paths end
local function star(n,r,inner)
 return curve(2*n,function(t) local i=math.floor(t*2*n+.5); local a=pi/2+i*pi/n; local q=i%2==0 and r or inner; return q*math.cos(a),q*math.sin(a) end)
end
local function petals(n,r)
 return curve(Config.Segments,function(t) local a=t*2*pi; local q=r*math.sin(n*a/2); return q*math.cos(a),q*math.sin(a) end)
end
local function eye(r,h)
 return curve(64,function(t) local a=t*2*pi; return r*math.cos(a),h*math.sin(a)*math.abs(math.sin(a)) end)
end
local function crescent(x,y,r)
 return {arc(x,y,r,pi/3,5*pi/3),arc(x+r*.58,y,r*.88,2.0,4.283185307)}
end
-- 7: Triquetra (three rounded lobes)
add({curve(96,function(t) local a=t*2*pi; local r=.57+.32*math.cos(3*(a-pi/2)); return r*math.cos(a),r*math.sin(a) end),circle(.32)})
-- 8: Triskelion
local spiral=curve(64,function(t) local a=t*2*pi*1.25; local r=.04+.36*t; return .42+r*math.cos(a),r*math.sin(a) end)
add({spiral,rotate(spiral,2*pi/3),rotate(spiral,4*pi/3)})
add({eye(.86,.43),circle(.29),{{0,.92},{-.17,.43}},{{0,.92},{.17,.43}},{{0,-.92},{-.17,-.43}},{{0,-.92},{.17,-.43}}})
local m=crescent(-.12,0,.70); add({m[1],m[2],star(4,.23,.08)})
local sun={circle(.34)} for i=0,7 do sun[#sun+1]=rotate({{.43,0},{.87,0}},i*pi/4) end add(sun)
local l=crescent(-.52,0,.34); add({circle(.32),l[1],l[2],rotate(l[1],pi),rotate(l[2],pi)})
add({polygon(3,.88,1,pi/2),circle(.34),{{0,-.44},{0,.88}}})
add({polygon(3,.88,1,-pi/2),circle(.19)})
add({polygon(4,.9,1,0),polygon(4,.68,1,pi/4),circle(.24)})
local crossed={} for i=0,3 do crossed[#crossed+1]=rotate(curve(64,function(t) local a=t*2*pi; return .48*(1-math.cos(a)),.23*math.sin(a) end),i*pi/2) end add(crossed)
add({curve(96,function(t) local a=t*2*pi; return .83*math.sin(a),.43*math.sin(2*a) end)})
add({arc(0,0,.82,.25,2*pi-.25),{{.80,-.20},{.65,0},{.80,.20},{.94,0},{.80,-.20}},star(5,.52,.23)})
local bind={circle(.17)} for i=0,3 do local a=i*pi/2; bind[#bind+1]=rotate({{.17,0},{.59,0}},a); bind[#bind+1]=ring(.72*math.cos(a),.72*math.sin(a),.13) end add(bind)
add({star(8,.88,.25),circle(.15)})
add({petals(6,.88),circle(.12)})
local flower={circle(.42)} for i=0,5 do local a=i*pi/3; flower[#flower+1]=ring(.42*math.cos(a),.42*math.sin(a),.42) end add(flower)
add({eye(.84,.30),rotate(eye(.84,.30),pi/2),polygon(4,.53,1,0)})
add({curve(144,function(t) local a=t*2*pi*2.5; local r=.025+.84*t; return r*math.cos(a),r*math.sin(a) end)})
add({circle(.34),star(4,.24,.09),l[1],l[2],rotate(l[1],pi),rotate(l[2],pi)})
local elements={} for i=0,3 do local a=pi/2+i*pi/2; local q=polygon(3,.25,1,a); for _,v in ipairs(q) do v[1]=v[1]+.55*math.cos(a); v[2]=v[2]+.55*math.sin(a) end elements[#elements+1]=q end add(elements)
local triad={polygon(3,.58,1,pi/2)} for i=0,2 do local a=pi/2+i*2*pi/3; triad[#triad+1]=ring(.58*math.cos(a),.58*math.sin(a),.19) end add(triad)
local void={circle(.69),circle(.35)} for i=0,3 do void[#void+1]=rotate({{.69,0},{1,0}},i*pi/2) end add(void)
add({star(4,.89,.38),rotate(star(4,.68,.25),pi/4),polygon(4,.17,1,0)})
local gate={circle(.56)} for i=0,3 do local q=polygon(4,.15,1,0); for _,v in ipairs(q) do v[1]=v[1]+.76 end gate[#gate+1]=rotate(q,i*pi/2) end add(gate)

-- 31–50: distinct symbolic designs
local function line(...) return {...} end
local function bez(a,b,c,d)
 return curve(24,function(t) local u=1-t; return u^3*a[1]+3*u*u*t*b[1]+3*u*t*t*c[1]+t^3*d[1],u^3*a[2]+3*u*u*t*b[2]+3*u*t*t*c[2]+t^3*d[2] end)
end
-- World Tree
local tree={line({0,-.72},{0,.72})}
for _,k in ipairs({-1,1}) do
 for i=0,2 do local y=-.15+i*.25; tree[#tree+1]=bez({0,y},{k*.22,y+.04},{k*.38,y+.32},{k*(.72-i*.17),y+.36}) end
 tree[#tree+1]=bez({0,-.35},{k*.15,-.55},{k*.48,-.48},{k*.65,-.72})
 tree[#tree+1]=line({0,-.55},{k*.25,-.85})
end
add(tree)
-- Serpent
add({curve(96,function(t) return .48*math.sin(t*3*pi),-.78+1.48*t end),line({0,.70},{.22,.82},{.37,.68},{.12,.60},{0,.70}),line({.37,.68},{.53,.72})})
-- Hourglass
add({line({-.53,.72},{.53,.72},{.53,.61},{-.53,.61},{-.53,.72}),line({-.53,-.72},{.53,-.72},{.53,-.61},{-.53,-.61},{-.53,-.72}),bez({-.43,.61},{-.43,.18},{.43,-.18},{.43,-.61}),bez({.43,.61},{.43,.18},{-.43,-.18},{-.43,-.61})})
-- Lightning
add({line({.20,.88},{-.60,-.08},{-.08,.02},{-.27,-.88},{.60,.24},{.08,.13},{.20,.88})})
-- Flame
add({bez({0,.87},{.55,.36},{-.1,.30},{.50,.10}),bez({.50,.10},{.85,-.60},{.30,-.83},{0,-.82}),bez({0,-.82},{-.82,-.82},{-.72,-.13},{-.32,.25}),bez({-.32,.25},{-.35,-.13},{.25,.36},{0,.87}),bez({0,-.76},{-.40,-.40},{.20,-.25},{.12,.12}),bez({.12,.12},{.50,-.43},{.25,-.65},{0,-.76})})
-- Water Droplet
add({bez({0,.80},{-.12,.48},{-.85,-.18},{-.40,-.48}),bez({-.40,-.48},{-.20,-.78},{.20,-.78},{.40,-.48}),bez({.40,-.48},{.85,-.18},{.12,.48},{0,.80}),arc(0,-.23,.26,pi,1.5*pi)})
-- Feather
local feather={line({-.65,-.70},{.60,.70}),bez({-.50,-.50},{-.72,.05},{-.02,.65},{.60,.70}),bez({.60,.70},{.76,.12},{.10,-.56},{-.50,-.50})}
for i=0,4 do local t=.15+i*.15; local x=-.50+1.1*t; local y=-.50+1.2*t; feather[#feather+1]=line({x,y},{x-.20,y+.28}); feather[#feather+1]=line({x,y},{x+.28,y+.04}) end add(feather)
-- Key
add({ring(0,.47,.28),line({0,.19},{0,-.77},{.32,-.77},{.32,-.59},{.13,-.59},{.13,-.42},{.30,-.42})})
-- Lock
add({line({-.52,.12},{.52,.12},{.52,-.66},{-.52,-.66},{-.52,.12}),arc(0,.38,.35,0,pi),line({-.35,.38},{-.35,.12}),line({.35,.38},{.35,.12}),ring(0,-.18,.10),line({0,-.28},{0,-.45})})
-- Labyrinth
add({arc(0,0,.78,.25,2*pi-.25),arc(0,0,.55,pi+.35,3*pi-.35),arc(0,0,.32,.50,2*pi-.50),line({.78*math.cos(.25),.78*math.sin(.25)},{.32*math.cos(.50),.32*math.sin(.50)}),line({-.55*math.cos(.35),-.55*math.sin(.35)},{-.78,0})})
-- Mountain
add({line({-.88,-.35},{-.48,.20},{-.26,-.02},{.10,.66},{.82,-.35},{-.88,-.35}),line({-.08,.32},{.10,.12},{.28,.34}),arc(0,-1.02,.72,.65,pi-.65)})
-- Wave
add({bez({-.88,-.22},{-.30,-.15},{-.30,.78},{.38,.65}),bez({.38,.65},{.85,.55},{.68,.05},{.36,.20}),bez({.36,.20},{.06,.32},{.02,-.40},{.83,-.35}),bez({-.80,-.48},{-.35,-.20},{.25,-.85},{.70,-.56})})
-- Spiderweb
local web={} for i=0,7 do local a=i*pi/4; web[#web+1]=rotate(line({0,0},{.94,0}),a); for _,r in ipairs({.32,.60,.88}) do web[#web+1]=rotate(bez({r,0},{r*.68,r*.10},{r*.60,r*.30},{r/math.sqrt(2),r/math.sqrt(2)}),a) end end add(web)
-- Ankh
add({bez({0,.10},{-.65,.80},{.65,.80},{0,.10}),line({-.57,.10},{.57,.10}),line({0,.10},{0,-.80})})
-- Chalice
add({line({-.56,.65},{.56,.65}),bez({-.56,.65},{-.55,-.10},{.55,-.10},{.56,.65}),line({0,.09},{0,-.55}),line({-.38,-.65},{.38,-.65}),line({-.38,-.65},{0,-.55},{.38,-.65})})
-- Scales
local scales={line({0,-.70},{0,.75}),line({-.65,.42},{.65,.42}),line({-.36,-.70},{.36,-.70})} for _,k in ipairs({-1,1}) do scales[#scales+1]=line({k*.53,.42},{k*.78,-.16},{k*.28,-.16},{k*.53,.42}); scales[#scales+1]=bez({k*.78,-.16},{k*.70,-.48},{k*.36,-.48},{k*.28,-.16}) end add(scales)
-- Wings
local wings={} for _,k in ipairs({-1,1}) do wings[#wings+1]=bez({0,-.70},{k*.10,.20},{k*.62,.18},{k*.78,.65}); wings[#wings+1]=bez({k*.78,.65},{k*.95,-.12},{k*.50,-.62},{0,-.70}); for i=1,4 do wings[#wings+1]=bez({k*.12,-.55+i*.15},{k*.35,-.50+i*.15},{k*.58,-.40+i*.18},{k*(.48+i*.075),-.46+i*.21}) end end add(wings)
-- Arrowhead
add({line({0,.88},{-.57,-.48},{0,-.20},{.57,-.48},{0,.88}),line({0,.55},{0,-.20},{-.22,-.48},{0,-.83},{.22,-.48},{0,-.20})})
-- Eclipse
local eclipse={circle(.52),arc(.25,0,.48,1.15,5.13)} for i=0,11 do local a=i*pi/6; eclipse[#eclipse+1]=rotate(line({.62,0},{.87,0}),a) end add(eclipse)
-- Crystal Cluster
local crystals={line({0,.88},{-.24,.48},{-.20,-.58},{0,-.78},{.24,-.58},{.24,.48},{0,.88},{0,-.78}),line({-.24,.48},{0,.35},{.24,.48})} for _,k in ipairs({-1,1}) do crystals[#crystals+1]=line({k*.20,-.65},{k*.72,-.22},{k*.70,.28},{k*.36,.10},{k*.20,-.65},{k*.70,.28}) end add(crystals)

assert(#shapes == #Config.Designs, 'Hex-Sigils design count mismatch')
local function mesh(s)
 local z=s.z
 if not s.placed then
  local ok; ok,z=GetGroundZFor_3dCoord(s.x,s.y,s.z+0.5,false)
  if not ok or math.abs(z-s.z)>2 then return end
 end
 local tris={}
 local angle=math.rad(s.heading or 0)
 local cos,sin=math.cos(angle),math.sin(angle)
 local function vertex(x,y) return vector3(s.x+x*cos-y*sin,s.y+x*sin+y*cos,z+Config.GroundOffset+(s.height or 0)) end
 local function tri(a,b,c) tris[#tris+1]={a,b,c} end
 local scale=(s.size or 100)/100
 local radius=Config.Radius*scale
 local half=Config.Thickness*scale/2
 for _,path in ipairs(shapes[s.shape]) do
  for i=1,#path-1 do
   local a,b=path[i],path[i+1]; local ax,ay=a[1]*radius,a[2]*radius; local bx,by=b[1]*radius,b[2]*radius
   local dx,dy=bx-ax,by-ay; local len=math.sqrt(dx*dx+dy*dy)
   if len>0 then
    local nx,ny=-dy/len*half,dx/len*half
    local p,q,r,t=vertex(ax+nx,ay+ny),vertex(ax-nx,ay-ny),vertex(bx+nx,by+ny),vertex(bx-nx,by-ny)
    tri(p,q,r); tri(q,t,r)
    -- Round joins for sharp corners; circle segments need only small overlaps.
    if #path<20 then
     local center=vertex(ax,ay)
     for j=0,11 do local u,v=j*math.pi/6,(j+1)*math.pi/6; tri(center,vertex(ax+math.cos(u)*half,ay+math.sin(u)*half),vertex(ax+math.cos(v)*half,ay+math.sin(v)*half)) end
    end
   end
  end
 end
 return tris
end
RegisterNetEvent('hex-sigils:add',function(id,s) sigils[tostring(id)]=s end)
RegisterNetEvent('hex-sigils:remove',function(id) sigils[tostring(id)]=nil end)
RegisterNetEvent('hex-sigils:sync',function(data) sigils={} for id,s in pairs(data) do sigils[tostring(id)]=s end end)
RegisterNetEvent('hex-sigils:bucket',function(b) bucket=b end)
local menuOpen=false
local placing=nil
local function closeMenu()
 menuOpen=false; SetNuiFocus(false,false); SendNUIMessage({action='close'})
end
local function openMenu()
 placing=nil; menuOpen=true; SetNuiFocus(true,true); SendNUIMessage({action='open',shapes=shapes,names=Config.Designs,colors=Config.Colors,duration=Config.Duration,minDuration=Config.MinDuration,maxDuration=Config.MaxDuration,minSize=Config.MinSize,maxSize=Config.MaxSize,size=Config.DefaultSize,radius=Config.Radius})
end
RegisterNUICallback('close',function(_,cb) closeMenu(); cb({ok=true}) end)
RegisterNUICallback('spawn',function(data,cb)
 local shape,color=tonumber(data.shape),tonumber(data.color)
 if menuOpen and shape and color and Config.Designs[shape] and Config.Colors[color] then
  placing={shape=shape,color=color,duration=tonumber(data.duration),size=math.max(Config.MinSize,math.min(Config.MaxSize,math.floor(tonumber(data.size) or Config.DefaultSize))),placed=true,heading=0,height=0}; closeMenu()
 end
 cb({ok=true})
end)
RegisterNUICallback('clear',function(_,cb) if menuOpen then TriggerServerEvent('hex-sigils:clearNearest'); closeMenu() end; cb({ok=true}) end)
AddEventHandler('onResourceStop',function(resource) if resource==GetCurrentResourceName() and menuOpen then SetNuiFocus(false,false) end end)
RegisterCommand('sigils',openMenu,false)
RegisterCommand('sigil',function(_,args)
 if #args==0 then openMenu(); return end
 local shape,color=tonumber(args[1] or '1'),tonumber(args[2] or '6')
 if shape and color and (not args[3] or tonumber(args[3])) then TriggerServerEvent('hex-sigils:place',shape,color,tonumber(args[3])) end
end,false)
RegisterCommand('clearsigils',function() TriggerServerEvent('hex-sigils:clear') end,false)
CreateThread(function()
 TriggerServerEvent('hex-sigils:sync')
 while true do
  local p=GetEntityCoords(PlayerPedId()); local active=false
  for _,s in pairs(sigils) do
   if bucket==s.bucket and #(p-vector3(s.x,s.y,s.z))<Config.RenderDistance then
    if not s.mesh and (not s.retry or GetGameTimer()>s.retry) then s.mesh=mesh(s); s.retry=GetGameTimer()+1000 end
    if s.mesh then
     active=true; local c=Config.Colors[s.color]
     for _,t in ipairs(s.mesh) do DrawPoly(t[1].x,t[1].y,t[1].z,t[2].x,t[2].y,t[2].z,t[3].x,t[3].y,t[3].z,c[1],c[2],c[3],Config.Opacity) end
    end
   end
  end
  Wait(active and 0 or 250)
 end
end)

-- Local-only camera aimed placement. A single asynchronous ray is outstanding at a time.
CreateThread(function()
 local ray, hit, cached, previewOwner
 while true do
  if not placing then ray=nil; hit=nil; cached=nil; previewOwner=nil; Wait(100)
  else
   if previewOwner~=placing then ray=nil; hit=nil; cached=nil; previewOwner=placing end
   local ped=PlayerPedId()
   if IsEntityDead(ped) then placing=nil else
    DisableControlAction(0,38,true); DisableControlAction(0,177,true)
    for _,key in ipairs({172,173,174,175}) do DisableControlAction(0,key,true) end
    local dt=math.min(GetFrameTime(),0.1)
    local heading,height=placing.heading,placing.height
    if IsDisabledControlPressed(0,174) then heading=heading+Config.RotationSpeed*dt end
    if IsDisabledControlPressed(0,175) then heading=heading-Config.RotationSpeed*dt end
    if IsDisabledControlPressed(0,172) then height=height+Config.HeightSpeed*dt end
    if IsDisabledControlPressed(0,173) then height=height-Config.HeightSpeed*dt end
    heading=heading%360; height=math.max(Config.MinHeightOffset,math.min(Config.MaxHeightOffset,height))
    local changed=heading~=placing.heading or height~=placing.height
    placing.heading,placing.height=heading,height
    if changed then cached=nil end
    if ray then
     local status, didHit, point, normal=GetShapeTestResult(ray)
     if status~=1 then
      ray=nil; hit=nil
      if status==2 and (didHit==1 or didHit==true) and normal.z>0.65 and #(point-GetEntityCoords(ped))<=Config.PlacementDistance then hit=point end
     end
    end
    if not ray then
     local origin=GetGameplayCamCoord(); local rot=GetGameplayCamRot(2)
     local pitch,yaw=math.rad(rot.x),math.rad(rot.z)
     local dir=vector3(-math.sin(yaw)*math.cos(pitch),math.cos(yaw)*math.cos(pitch),math.sin(pitch))
     local dest=origin+dir*(Config.PlacementDistance+10)
     ray=StartShapeTestLosProbe(origin.x,origin.y,origin.z,dest.x,dest.y,dest.z,17,ped,7)
    end
    if hit and #(hit-GetEntityCoords(ped))<=Config.PlacementDistance then
     if not cached or #(hit-cached)>0.002 then
      cached=hit; placing.x=hit.x; placing.y=hit.y; placing.z=hit.z; placing.mesh=mesh(placing)
     end
     local c=Config.Colors[placing.color]
     for _,t in ipairs(placing.mesh or {}) do DrawPoly(t[1].x,t[1].y,t[1].z,t[2].x,t[2].y,t[2].z,t[3].x,t[3].y,t[3].z,c[1],c[2],c[3],Config.Opacity) end
     if IsDisabledControlJustPressed(0,38) then
      TriggerServerEvent('hex-sigils:place',placing.shape,placing.color,placing.duration,placing.size,{x=cached.x,y=cached.y,z=cached.z},placing.heading,placing.height); placing=nil
     end
    end
    BeginTextCommandDisplayHelp('STRING')
    AddTextComponentSubstringPlayerName(hit and 'Left/Right Rotate | Up/Down Height | ~INPUT_CONTEXT~ Confirm | Backspace Cancel' or 'Aim at a nearby flat floor | Backspace Cancel')
    EndTextCommandDisplayHelp(0,false,false,-1)
    if IsDisabledControlJustPressed(0,177) then placing=nil end
   end
   Wait(0)
  end
 end
end)
