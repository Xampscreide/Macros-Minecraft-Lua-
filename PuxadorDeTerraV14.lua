function getIdRel(x,y,z)
	local a,b,c = getPlayerBlockPos()
	return getBlock(a+x,b+y,c+z)
end

function getDistance()
	for i = 1 , 12 do
		if getIdRel(i,0,-1).name == "Dirt" then
			local x,y,z = getPlayerBlockPos()
			return x+i
		end
	end
	return false
end

local longe = 6

function andardecostas(tempo)
	back(tempo)
	local t = os.clock()
	while os.clock() - t < tempo/1000 do
		if getPlayer().pos[1] < -79 then
			back()
			sneak(100)
			break
		end
	end
	back()
	while getPlayer().velocity[1] ~= 0 do
	end
end

function colocar()
	while true do
		local distancia = getDistance()
		local x,y,z = getPlayerBlockPos()
		if distancia - x < 2 then
			return
		end
		lookAt(distancia,y+0.5,z-0.5-longe*3)
		waitTick()
		for i = longe , 0 , -1 do
			lookAt(distancia,y+0.5,z-0.98-i*3)
			use()
			waitTick()
			--sleep(1000)
		end
		lookAt(distancia,y+0.5,z+2.98+longe*3)
		waitTick()
		for i = longe , 0 , -1 do
			lookAt(distancia,y+0.5,z+2.98+i*3)
			use()
			waitTick()
			--sleep(1000)
		end
	end
end


repeat
	colocar()
	look(-90,0)
	andardecostas(2000)
until getPlayer().pos[1] < -79