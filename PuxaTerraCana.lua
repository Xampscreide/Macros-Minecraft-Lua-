function getidrel(x,y,z)
	local a,b,c = getPlayerBlockPos()
	return getBlock(a+x,b+y,c+z)
end

local Adicional = 5
local tempo = 120

--[[while true do
	log(getPlayer().velocity[1]*36.628541)
end]]

function ligar()
while true do
	look(-90,0)
	back(-1)
	sleep(50)
	while getPlayer().pos[1] > -85 do
		back(-1)
		for i = 1 , 15 do
			if getidrel(i,0,0).name == "Dirt" then
				if i < 5 then
					break
				end
				local x,y,z = getPlayerBlockPos()
				local int,frac = math.modf(z-getPlayer().pos[3])
				lookAt(x+i+0.5,y+0.1,z-frac)
				use(0)
				sleep(tempo-5*i)
				break
			end
		end
	end
	back()
	local t = os.clock()
	while os.clock() - t < 1 do
		for i = 1 , 15 do
			if getidrel(i,0,0).name == "Dirt" then
				if i < 5 then
					break
				end
				local x,y,z = getPlayerBlockPos()
				local int,frac = math.modf(z-getPlayer().pos[3])
				lookAt(x+i,y+0.1,z-frac)
				use(0)
				sleep(tempo-5*i)
				break
			end
		end
	end
	local x,y,z = getPlayerBlockPos()
	while true do
		local a,b,c = getPlayerBlockPos()
		if c - z > 5 then
			break
		end
		right(-1)
	end
	right()
	while getPlayer().velocity[3] > 0 do
		left(-1)
	end
	left()
	while getPlayer().velocity[3] ~= 0 do
	end
	local a,b,c = getPlayerBlockPos()
	if c - z ~= 6 then
		if c - z > 6 then
			while true do
				local a,b,c = getPlayerBlockPos()
				if c - z == 6 then
					left()
					break
				end
				left(10)
				sleep(600)
			end
		else
			while true do
				local a,b,c = getPlayerBlockPos()
				if c - z == 6 then
					right()
					break
				end
				right(10)
				sleep(600)
			end
		end
	end
	while true do
		local x,y,z = getPlayerBlockPos()
		if x > -79 then
			break
		end
		forward(50)
		sleep(100)
	end
	forward()
	while getPlayer().velocity[1] > 0 do
		back(50)
		sleep(1)
	end
	back()
	while getPlayer().velocity[1] == 0 do
	end
	local x,y,z = getPlayerBlockPos()
	lookAt(-79.5,y,z+0.5)
	sleep(150)
	use()
	sleep(150)
	look(90,0)
	
	

	while getPlayer().pos[1] < 85 do
		back(-1)
		for i = -1 , -15 , -1 do
			if getidrel(i,0,0).name == "Dirt" then
				if i > -6 then
					break
				end
				local x,y,z = getPlayerBlockPos()
				local int,frac = math.modf(z-getPlayer().pos[3])
				lookAt(x+i,y+0.1,z-frac)
				use()
				sleep(tempo+5*i)
				break
			end
		end
	end
	back()
	local t = os.clock()
	while os.clock() - t < 1 do
		for i = -1 , -15 , -1 do
			if getidrel(i,0,0).name == "Dirt" then
				if i > -6 then
					break
				end
				local x,y,z = getPlayerBlockPos()
				local int,frac = math.modf(z-getPlayer().pos[3])
				lookAt(x+i,y+0.1,z-frac)
				use()
				sleep(tempo+5*i)
				break
			end
		end
	end
	local x,y,z = getPlayerBlockPos()
	while true do
		local a,b,c = getPlayerBlockPos()
		if c - z > 6 then
			break
		end
		left(-1)
	end
	left()
	while getPlayer().velocity[3] > 0 do
		right(-1)
	end
	right()
	while getPlayer().velocity[3] ~= 0 do
	end
	local a,b,c = getPlayerBlockPos()
	if c - z ~= 6 then
		if c - z > 6 then
			while true do
				local a,b,c = getPlayerBlockPos()
				if c - z == 6 then
					right()
					break
				end
				right(10)
				sleep(600)
			end
		else
			while true do
				local a,b,c = getPlayerBlockPos()
				if c - z == 6 then
					left()
					break
				end
				left(10)
				sleep(600)
			end
		end
	end
	while true do
		local x,y,z = getPlayerBlockPos()
		if x < 79 then
			break
		end
		forward(50)
		sleep(100)
	end
	forward()
	while getPlayer().velocity[1] < 0 do
		back(50)
		sleep(1)
	end
	back()
	while getPlayer().velocity[1] == 0 do
	end
	local x,y,z = getPlayerBlockPos()
	lookAt(80.5,y,z+0.5)
	sleep(150)
	use()
	sleep(150)
	look(-90,0)
end
end

if ligado then
	ligado = false
	return
end
ligado = true

local ativar = thread.new(ligar)
ativar.start()
while ligado do
	
end
ativar.stop()
if true then 
	return
end
