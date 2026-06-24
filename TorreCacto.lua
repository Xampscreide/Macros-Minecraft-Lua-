local slot_cactus = 0
local slot_sand = 0
local slot_dirt = 0
local inicio_x,inicio_y,inicio_z = getPlayerBlockPos()
local first = true

local function escolherSlots(recheck)
	local inv = openInventory()
	local map = inv.mapping.inventory
	slot_cactus = nil
	slot_sand = nil
	slot_dirt = nil
	local cactus = 0
	local dirt = 0
	local sand = 0
	for slot,a in ipairs(map.hotbar) do
		local item = inv.getSlot(a)
		if item and item.id=="minecraft:sand" then
			if not slot_sand and item.amount > 3 then
				slot_sand = slot
			end
			sand = sand + item.amount
		elseif item and item.id=="minecraft:cactus" then
			if not slot_cactus and item.amount > 7 then
				slot_cactus = slot
			end
			cactus = cactus + item.amount
		elseif item and item.id=="minecraft:dirt" then
			if not slot_dirt and item.amount > 7 then
				slot_dirt = slot
			end
			dirt = dirt + item.amount
		end
	end
	if not slot_dirt or not slot_cactus or not slot_sand then
		for slot,a in ipairs(map.main) do
			local item = inv.getSlot(a)
			if item and item.id=="minecraft:sand" then
				if sand < 65 then
					inv.quick(a)
					sleep(500)
				end
				sand = sand + item.amount
			elseif item and item.id=="minecraft:cactus" then
				if cactus < 65 then
					inv.quick(a)
					sleep(500)
				end
				cactus = cactus + item.amount
			elseif item and item.id=="minecraft:dirt" then
				if dirt < 129 then
					inv.quick(a)
					sleep(500)
				end
				dirt = dirt + item.amount
			end
		end
		if not recheck then
			escolherSlots(true)
		else
			local dirt_hotbar = 0
			local cactus_hotbar = 0
			local sand_hotbar = 0
			for slot,a in ipairs(map.hotbar) do
				local item = inv.getSlot(a)
				if item and item.id=="minecraft:sand" then
					sand_hotbar = sand_hotbar + item.amount
				elseif item and item.id=="minecraft:cactus" then
					cactus_hotbar = cactus_hotbar + item.amount
				elseif item and item.id=="minecraft:dirt" then
					dirt_hotbar = dirt_hotbar + item.amount
				end
			end
			for a=1,6 do
				if dirt > 960 then
					break
				end
				say("/storage")
				while true do
					local q = inv.getTotalSlots()
					if q == 90 then
						sleep(200)
						break
					end
				end
				inv.click(27+a,0)
				while true do
					local q = inv.getTotalSlots()
					if q == 81 then
						sleep(200)
						break
					end
				end
				for b=10,45 do
					if dirt > 960 then
						break
					end
					local item = inv.getSlot(b)
					if item and item.id == "minecraft:dirt" then
						dirt = dirt + item.amount
						if dirt_hotbar < 129 then
							inv.quick(b)
							dirt_hotbar = dirt_hotbar + item.amount
							sleep(500)
						else
							for c=46,72 do
								local item = inv.getSlot(c)
								if not item then
									inv.swap(b,c)
									sleep(300)
									break
								end
							end
						end
					end
				end
			end
			if dirt < 8 then
				CactuLigado = not CactuLigado
			end
			for a=7,9 do
				if sand > 512 then
					break
				end
				say("/storage")
				while true do
					local q = inv.getTotalSlots()
					if q == 90 then
						sleep(200)
						break
					end
				end
				inv.click(27+a,0)
				while true do
					local q = inv.getTotalSlots()
					if q == 81 then
						sleep(200)
						break
					end
				end
				for b=10,45 do
					if sand > 512 then
						break
					end
					local item = inv.getSlot(b)
					if item and item.id == "minecraft:sand" then
						sand = sand + item.amount
						if sand_hotbar < 65 then
							inv.quick(b)
							sand_hotbar = sand_hotbar + item.amount
							sleep(500)
						else
							for c=46,72 do
								local item = inv.getSlot(c)
								if not item then
									inv.swap(b,c)
									sleep(300)
									break
								end
							end
						end
					end
				end
			end
			if sand < 4 then
				CactuLigado = not CactuLigado
			end
			for a=10,12 do
				if cactus > 512 then
					break
				end
				say("/storage")
				while true do
					local q = inv.getTotalSlots()
					if q == 90 then
						sleep(200)
						break
					end
				end
				inv.click(27+a,0)
				while true do
					local q = inv.getTotalSlots()
					if q == 81 then
						sleep(200)
						break
					end
				end
				for b=10,45 do
					if cactus > 512 then
						break
					end
					local item = inv.getSlot(b)
					if item and item.id == "minecraft:cactus" then
						cactus = cactus + item.amount
						if cactus_hotbar < 65 then
							inv.quick(b)
							cactus_hotbar = cactus_hotbar + item.amount
							sleep(500)
						else
							for c=46,72 do
								local item = inv.getSlot(c)
								if not item then
									inv.swap(b,c)
									sleep(300)
									break
								end
							end
						end
					end
				end
			end
			if cactus < 8 then
				CactuLigado = not CactuLigado
			end
			inv.close()
			sleep(200)
			for slot,a in ipairs(map.hotbar) do
				local item = inv.getSlot(a)
				if item and item.id=="minecraft:sand" and item.amount > 3 then
					slot_sand = slot
				elseif item and item.id=="minecraft:cactus" and item.amount > 7 then
					slot_cactus = slot
				elseif item and item.id=="minecraft:dirt" and item.amount > 7 then
					slot_dirt = slot
				end
			end
		end
	end
end

function pick(item)
	local inventario = openInventory().mapping.inventory.hotbar
	for a,b in pairs(inventario) do
		if openInventory().getSlot(b) and openInventory().getSlot(b).id == item then
			setHotbar(a)
			break
		end
	end
end

local function andarcantoPrimeiro()
	look(45,65)
	back(-1)
	while true do
		local x,y,z = getPlayerPos()
		local a = math.floor(inicio_x-x)
		local b = math.abs(math.fmod(x,1))
		local c = math.floor(inicio_z-z)
		local d = math.abs(math.fmod(z,1))
		if a < -1 or c > -1 then
			sneak(-1)
			if a < -1 and c > -1 and b < 0.75 and d < 0.75 then
				break
			end
		end
		waitTick()
	end
	back(0)
	while true do
		local player = getPlayer().velocity
		local x,z = player[1],player[3]
		if x==0 and z==0 then
			break
		end
		waitTick()
	end
	sneak(0)
end

local function andarcantoSegundo()
	look(-135,65)
	back(-1)
	while true do
		local x,y,z = getPlayerPos()
		local a = math.floor(inicio_x-x)
		local b = math.abs(math.fmod(x,1))
		local c = math.floor(inicio_z-z)
		local d = math.abs(math.fmod(z,1))
		if a > -1 or c < -1 then
			sneak(-1)
			if a > -1 and c < -1 and b < 0.75 and d < 0.75 then
				break
			end
		end
		waitTick()
	end
	back(0)
	while true do
		local player = getPlayer().velocity
		local x,z = player[1],player[3]
		if x==0 and z==0 then
			break
		end
		waitTick()
	end
	sneak(0)
end

local function pilar3()
	local x,y,z = getPlayerBlockPos()
	if first then
		first = false
		look(math.random(0,3600)/10,90)
	elseif x > inicio_x then
		look(45,65)
	else
		look(-135,65)
	end
	waitTick()
	setHotbar(slot_dirt)
	waitTick()
	while true do
		jump()
		use()
		sleep(50)
		local block = getBlock(inicio_x,y+2,inicio_z)
		if block.name == "Dirt" then
			break
		end
		waitTick()
	end
	while true do
		local x,y,z = getPlayerPos()
		if math.fmod(y,1) == 0 then
			break
		end
		waitTick()
	end
end

local function pilar1()
	local x,y,z = getPlayerBlockPos()
	if x > inicio_x then
		look(45,65)
	else
		look(-135,65)
	end
	waitTick()
	while true do
		jump()
		use()
		sleep(50)
		local block = getBlock(inicio_x,y,inicio_z)
		if block.name == "Dirt" then
			break
		end
		waitTick()
	end 
	while true do
		local x,y,z = getPlayerPos()
		if math.fmod(y,1) == 0 then
			break
		end
		waitTick()
	end
end

local function quebrar()
	local x,y,z = getPlayerBlockPos()
	pick("minecraft:diamond_shovel")
	if x > inicio_x then
		lookAt(inicio_x+1,y-1.5,inicio_z)
	else
		lookAt(inicio_x,y-1.5,inicio_z+1)
	end
	sleep(100)
	attack()
	sleep(300)
end

local function colocarCactoPrimeiro()
	local x,y,z = getPlayerBlockPos()
	setHotbar(slot_cactus)
	lookAt(inicio_x+1.5,y-2,inicio_z+.5)
	waitTick()
	use(0)
	waitTick()
	lookAt(inicio_x+.5,y-2,inicio_z-.5)
	waitTick()
	use(0)
	waitTick()
	lookAt(inicio_x-.88,y-2,inicio_z+.07)
	waitTick()
	use(0)
	waitTick()
	lookAt(inicio_x+.92,y-2,inicio_z+1.8)
	use(0)
	waitTick()
end

local function colocarCactoSegundo()
	local x,y,z = getPlayerBlockPos()
	setHotbar(slot_cactus)
	lookAt(inicio_x-.5,y-2,inicio_z+.5)
	waitTick()
	use(0)
	waitTick()
	lookAt(inicio_x+.5,y-2,inicio_z+1.5)
	waitTick()
	use(0)
	waitTick()
	lookAt(inicio_x+1.88,y-2,inicio_z+.92)
	waitTick()
	use(0)
	waitTick()
	lookAt(inicio_x+.1,y-2,inicio_z-0.90)
	waitTick()
	use(0)
	waitTick()
end

local function colocarPrimeiro()
	local x,y,z = getPlayerBlockPos()
	lookAt(inicio_x+.5,y-2.5,inicio_z)
	waitTick()
	use(0)
	waitTick()
	lookAt(inicio_x+1,y-2.5,inicio_z+.5)
	waitTick()
	use(0)
	waitTick()
	setHotbar(slot_sand)
	waitTick()
	lookAt(inicio_x+1.5,y-2,inicio_z+.5)
	waitTick()
	use(0)
	waitTick()
	lookAt(inicio_x+.5,y-2,inicio_z-.5)
	waitTick()
	use(0)
	waitTick()
	setHotbar(slot_dirt)
end

local function colocarSegundo()
	local x,y,z = getPlayerBlockPos()
	lookAt(inicio_x+.5,y-2.5,inicio_z+1)
	waitTick()
	use(0)
	waitTick()
	lookAt(inicio_x,y-2.5,inicio_z+.5)
	waitTick()
	use(0)
	waitTick()
	setHotbar(slot_sand)
	waitTick()
	lookAt(inicio_x-.5,y-2,inicio_z+.5)
	waitTick()
	use(0)
	waitTick()
	lookAt(inicio_x+.5,y-2,inicio_z+1.5)
	waitTick()
	use(0)
	waitTick()
	setHotbar(slot_dirt)
end

local function mudarTorre()
	if inicio_x == 81 then
		return true
	end
	look(-90,0)
	local x,y,z = getPlayerBlockPos()
	sneak(-1)
	if z ~= inicio_z then
		while true do
			local x,y,z = getPlayerBlockPos()
			if z < inicio_z then
				right(1)
			else
				left(1)
			end
			sleep(100)
			if z==inicio_z then
				break
			end
		end
	end
	sneak(0)
	while true do
		local x1,y1,z1 = getPlayerBlockPos()
		if x1 > inicio_x+3 then
			break
		end
		forward(100)
		sleep(200)
	end
	while true do
		local player = getPlayer().velocity
		local y = player[2]
		if y > -0.1 then
			sleep(1000)
			break
		end
	end
	look(90,0)
	sneak(-1)
	while true do
		local x1,y1,z1 = getPlayerBlockPos()
		if x1 == inicio_x+4 then
			break
		end
		forward(1)
		sleep(20)
	end
	inicio_x,inicio_y,inicio_z = getPlayerBlockPos()
	first = true
end

local function ligar()
	while true do
		local andares = math.floor((255-inicio_y)/4)
		local concluidos = 0
		local vez = true
		local tempo1 = os.clock()
		while concluidos ~= andares do
			if vez then
				escolherSlots()
				pilar3()
				andarcantoPrimeiro()
				colocarPrimeiro()
				andarcantoSegundo()
				colocarSegundo()
				pilar1()
				quebrar()
				colocarCactoSegundo()
				vez = not vez
			else
				escolherSlots()
				pilar3()
				andarcantoSegundo()
				colocarSegundo()
				andarcantoPrimeiro()
				colocarPrimeiro()
				pilar1()
				quebrar()
				colocarCactoPrimeiro()
				vez = not vez
			end
			concluidos = concluidos + 1
		end
		if mudarTorre() then
			CactuLigado = not CactuLigado
			log(os.clock()-tempo1," ",andares)
			break
		end
		log(os.clock()-tempo1," ",andares)
	end
end

--[[inicio_x = -59
inicio_z = -71
quebrar()
mudarTorre()
if true then return end]]
if CactuLigado then
	CactuLigado = not CactuLigado
	return
end
CactuLigado = true
local ativar = thread.new(ligar)
ativar.start()
while CactuLigado do
	sleep(200)
end
ativar.stop()
forward(0)
back(0)
jump(0)
sneak(0)