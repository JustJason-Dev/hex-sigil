local sigils, last, serial = {}, {}, 0
local function remove(id)
 sigils[id] = nil
 TriggerClientEvent('hex-sigils:remove', -1, id)
end
RegisterNetEvent('hex-sigils:place', function(shape,color,duration,size,pos,heading,height)
 local src = source
 if type(shape) ~= 'number' or shape%1 ~= 0 or shape<1 or not Config.Designs[shape] or type(color)~='number' or color%1~=0 or not Config.Colors[color] then return end
 duration = duration == nil and Config.Duration or duration
 if type(duration) ~= "number" or duration ~= duration or duration % 1 ~= 0 or duration < Config.MinDuration or duration > Config.MaxDuration then return end
 local now=os.time()
 if last[src] and now-last[src]<Config.Cooldown then return end
 local count=0
 for _,s in pairs(sigils) do if s.owner==src then count=count+1 end end
 if count>=Config.MaxPerPlayer then return end
 local ped=GetPlayerPed(src)
 if ped==0 then return end
 local p=GetEntityCoords(ped)
 size=size or Config.DefaultSize
 if type(size)~='number' or size%1~=0 or size<Config.MinSize or size>Config.MaxSize then return end
 heading=heading or 0; height=height or 0
 if type(heading)~="number" or heading~=heading or math.abs(heading)>360 then return end
 if type(height)~="number" or height~=height or height<Config.MinHeightOffset or height>Config.MaxHeightOffset then return end
 if pos==nil then heading=0; height=0 end
 if pos~=nil then
  if type(pos)~='table' then return end
  for _,k in ipairs({'x','y','z'}) do if type(pos[k])~='number' or pos[k]~=pos[k] or math.abs(pos[k])>20000 then return end end
  local target=vector3(pos.x,pos.y,pos.z)
  if #(target-p)>Config.PlacementDistance+1 then return end
  p=target
 end
 serial=serial+1; last[src]=now
 local s={owner=src,x=p.x,y=p.y,z=p.z,shape=shape,color=color,size=size,heading=heading,height=height,placed=pos~=nil,expires=now+duration,bucket=GetPlayerRoutingBucket(src)}
 sigils[serial]=s
 TriggerClientEvent('hex-sigils:add',-1,serial,s)
end)
RegisterNetEvent('hex-sigils:clear',function()
 local src=source
 for id,s in pairs(sigils) do if s.owner==src then remove(id) end end
end)
-- Remove only the closest owned sigil in the player's current routing bucket.
RegisterNetEvent('hex-sigils:clearNearest',function()
 local src=source
 local ped=GetPlayerPed(src)
 if ped==0 then return end
 local p=GetEntityCoords(ped)
 local bucket=GetPlayerRoutingBucket(src)
 local nearest, best
 local now=os.time()
 for id,s in pairs(sigils) do
  if s.owner==src and s.bucket==bucket and s.expires>now then
   local distance=#(vector3(s.x,s.y,s.z+(s.height or 0))-p)
   if not best or distance<best or (distance==best and id<nearest) then
    nearest,best=id,distance
   end
  end
 end
 if nearest then remove(nearest) end
end)
RegisterNetEvent('hex-sigils:sync',function() TriggerClientEvent('hex-sigils:sync',source,sigils) end)
AddEventHandler('playerDropped',function() local src=source; last[src]=nil; for id,s in pairs(sigils) do if s.owner==src then remove(id) end end end)
CreateThread(function()
 while true do
  Wait(1000)
  for id,s in pairs(sigils) do if os.time()>=s.expires then remove(id) end end
  for _,p in ipairs(GetPlayers()) do TriggerClientEvent('hex-sigils:bucket',tonumber(p),GetPlayerRoutingBucket(p)) end
 end
end)

-- Restricted server command: ACE command.adminsigilremove (console also allowed).
RegisterCommand('adminsigilremove', function(src)
 local function notify(message)
  print(('[hex-sigils] adminsigilremove (%s): %s'):format(src,message))
  if src ~= 0 then TriggerClientEvent('chat:addMessage',src,{args={'Hex-Sigils',message}}) end
 end
 local count=0
 for _ in pairs(sigils) do count=count+1 end
 sigils={}
 TriggerClientEvent('hex-sigils:sync',-1,{})
 notify(('Removed %d sigils, in total.'):format(count))
end,true)
