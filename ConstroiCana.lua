function getIdRel(x,y,z)
	local a,b,c = getPlayerBlockPos()
	return getBlock(a+x,b+y,c+z)
end

--[[while true do
	jump()
end]]

function puxar()
	back(-1)
	while true do
		look(-90,0)
		local player = getPlayer()
		if player.pos[1] < -81 then
			break
		end
		if player.lookingAt[1] - player.pos[1] > 5 then
			use()
			sleep(30)
		end
		sleep(40)
	end
	back()
	local t = os.clock()
	while os.clock() - t < 0.5 do
		use()
		look(-90,0)
	end
end

function ipuxar()
	back(-1)
	local altura = getPlayer().lookingAt[2]
	while true do
		look(90,0)
		local player = getPlayer()
		local x,y,z = getPlayerBlockPos()
		if player.pos[1] > 82 then
			break
		end
		if player.lookingAt[1] - player.pos[1] < -5 then
			use()
			sleep(30)
		end
		sleep(40)
	end
	back()
	local t = os.clock()
	while os.clock() - t < 0.5 do
		use()
		look(90,0)
	end
end

function ligar()
while true do
	puxar()
	
	forward(-1)
	sleep(100)
	while getPlayer().velocity[1] ~= 0 do
		look(-90,0)
	end
	local altura = getPlayer().lookingAt[2]
	while getPlayer().velocity[1] == 0 do
		right(-1)
		look(-90,0)
	end
	forward()
	right()
	left(-1)
	sleep(200)
	while getPlayer().velocity[3] ~= 0 do
		left(-1)
	end
	left()
	forward(300)
	sleep(150)
	while getPlayer().velocity[1] ~= 0 do
	end
	local x,y,z = getPlayerBlockPos()
	lookAt(-79.5,altura+0.5,z)
	sleep(150)
	use()
	sleep(150)
	
	ipuxar()
	
	
	forward(-1)
	sleep(100)
	while getPlayer().velocity[1] ~= 0 do
		look(90,0)
	end
	local altura = getPlayer().lookingAt[2]
	while getPlayer().velocity[1] == 0 do
		left(-1)
		look(90,0)
	end
	forward()
	left()
	right(-1)
	sleep(200)
	while getPlayer().velocity[3] ~= 0 do
		right(-1)
	end
	right()
	forward(300)
	sleep(150)
	while getPlayer().velocity[1] ~= 0 do
	end
	local altura = getPlayer().lookingAt[2]
	while getPlayer().lookingAt[2] ~= altura-1 do
		sneak(50)
		sleep(500)
	end
	local x,y,z = getPlayerBlockPos()
	lookAt(80.5,altura,z-0.5)
	sleep(150)
	use()
	sleep(150)
	lookAt(80.5,altura-0.5,z)
	sleep(150)
	use()
	sleep(150)
	
	puxar()
	
	forward(-1)
	sleep(100)
	while getPlayer().velocity[1] ~= 0 do
		look(-90,0)
	end
	local altura = getPlayer().lookingAt[2]
	while getPlayer().velocity[1] == 0 do
		right(-1)
		look(-90,0)
	end
	forward()
	right()
	left(-1)
	sleep(200)
	while getPlayer().velocity[3] ~= 0 do
		left(-1)
	end
	left()
	forward(300)
	sleep(150)
	while getPlayer().velocity[1] ~= 0 do
	end
	local x,y,z = getPlayerBlockPos()
	lookAt(-79.5,altura+0.5,z)
	sleep(150)
	use()
	sleep(150)
	look(90,0)
	local altura = getPlayer().lookingAt[2]
	while getPlayer().lookingAt[2] ~= altura+1 do
		key("SPACE",50)
		sleep(500)
	end
	lookAt(-79.5,altura+1,z+0.5)
	sleep(150)
	use()
	sleep(150)
	
	ipuxar()
	
	forward(-1)
	sleep(100)
	while getPlayer().velocity[1] ~= 0 do
		look(90,0)
	end
	local altura = getPlayer().lookingAt[2]
	while getPlayer().velocity[1] == 0 do
		left(-1)
		look(90,0)
	end
	forward()
	left()
	right(-1)
	sleep(200)
	while getPlayer().velocity[3] ~= 0 do
		right(-1)
	end
	right()
	forward(300)
	sleep(150)
	while getPlayer().velocity[1] ~= 0 do
	end
	local x,y,z = getPlayerBlockPos()
	lookAt(80.5,altura+0.5,z)
	sleep(150)
	use()
	sleep(150)
	
	puxar()
	
	forward(-1)
	sleep(100)
	while getPlayer().velocity[1] ~= 0 do
		look(-90,0)
	end
	local altura = getPlayer().lookingAt[2]
	while getPlayer().velocity[1] == 0 do
		right(-1)
		look(-90,0)
	end
	forward()
	right()
	left(-1)
	sleep(200)
	while getPlayer().velocity[3] ~= 0 do
		left(-1)
	end
	left()
	forward(300)
	sleep(150)
	while getPlayer().velocity[1] ~= 0 do
	end
	local altura = getPlayer().lookingAt[2]
	while getPlayer().lookingAt[2] ~= altura-1 do
		sneak(50)
		sleep(500)
	end
	local x,y,z = getPlayerBlockPos()
	lookAt(-79.5,altura,z-0.5)
	sleep(150)
	use()
	sleep(150)
	lookAt(-79.5,altura-0.5,z)
	sleep(150)
	use()
	sleep(150)
	
	ipuxar()
	
	forward(-1)
	sleep(100)
	while getPlayer().velocity[1] ~= 0 do
		look(90,0)
	end
	local altura = getPlayer().lookingAt[2]
	while getPlayer().velocity[1] == 0 do
		left(-1)
		look(90,0)
	end
	forward()
	left()
	right(-1)
	sleep(200)
	while getPlayer().velocity[3] ~= 0 do
		right(-1)
	end
	right()
	forward(300)
	sleep(150)
	while getPlayer().velocity[1] ~= 0 do
	end
	local x,y,z = getPlayerBlockPos()
	lookAt(80.5,altura+0.5,z)
	sleep(150)
	use()
	sleep(150)
	look(-90,0)
	while getPlayer().lookingAt[2] ~= altura+1 do
		key("SPACE",50)
		sleep(500)
	end
	lookAt(80.5,altura+1,z+0.5)
	sleep(150)
	use()
	sleep(150)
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
