function ligar()
	while true do
		local x,y,z = getPlayerBlockPos()
		attack(-1)
		right(-1)
		forward(-1)
		while z ~= 238 do --238
			sprint(true)
			look(-44.999,34)
			x,y,z = getPlayerBlockPos()
			sleep(30)
		end
		look(0,34)
		sleep(100)
		while z ~= -47 do
			sprint(true)
			look(135.001,34)
			x,y,z = getPlayerBlockPos()
			sleep(30)
		end
		if x == -134 then
			say("/warp garden")
			sleep(100)
		else
		sleep(200)
		x,y,z = getPlayerBlockPos()
		while z ~= -46 do
			look(35,0)
			x,y,z = getPlayerBlockPos()
			sleep(30)
		end
		right(0)
		look(-90,0)
		sleep(200)
		end
	end
end

if macroTrigo then
	macroTrigo = not macroTrigo
	pcall(function()
		ativarTrigo.stop()
	end)
	forward(0)
	attack(0)
	left(0)
	right(0)
	return
end
macroTrigo = not macroTrigo
ativarTrigo = thread.new(ligar)
ativarTrigo.start()
