function antitravador()
	while true do
		local x,y,z = getPlayerBlockPos()
		sleep(300)
		local x1,y1,z1 = getPlayerBlockPos()
		if x==x1 and y==y1 and z==z1 then
			forward(0)
			left(0)
			back(-1)
			sleep(400)
			back(0)
			left(-1)
			forward(-1)
		end
	end
end

function ligar()
	while true do
		local x,y,z = getPlayerBlockPos()
		attack(-1)
		left(-1)
		forward(-1)
		while z ~= -50 do
			look(90,10)
			x,y,z = getPlayerBlockPos()
			sleep(30)
		end
		while z ~= -239 do
			look(-90,10)
			x,y,z = getPlayerBlockPos()
			sleep(30)
		end
		if x == -56 then
			say("/warp garden")
			sleep(500)
		else
		sleep(500)
		left(-1)
		forward(-1)
		sleep(100)
		x,y,z = getPlayerBlockPos()
		while z ~= -238 do
			look(10,0)
			x,y,z = getPlayerBlockPos()
			sleep(30)
		end
		forward(0)
		end
	end
end

function checar()
	while true do
		while true do
			local world = getWorld()
			if not world or not (world.spawn[2] == 100) then
				break
			end
			sleep(500)
		end
		sleep(1000)
		parar = true
		repeat
			local world = getWorld()
			if world then
				if world.spawn[2] == 70 then
					say("/warp home")
				elseif world.spawn[2] == 100 then
					break
				elseif checarhotbar() then
					say("/skyblock")
				elseif	not checarhotbar() then
					say("/lobby")
				end
			end
			sleep(4000)
		until false
		parar = false
		sneak(500)
	end
end	

if macroTrigo then
	macroTrigo = not macroTrigo
	pcall(function()
		ativarTrigo.stop()
		threadTrigoAntBug.stop()
	end)
	forward(0)
	attack(0)
	left(0)
	right(0)
	return
end
macroTrigo = not macroTrigo
threadTrigoAntBug = thread.new(antitravador)
threadTrigoAntBug.start()
ativarTrigo = thread.new(ligar)
ativarTrigo.start()
