
local bloco = 78
local anti_travador = false
local ant_andar_bugado = false
local ileft = false

function antitravador()
	while true do
		local x,y,z = getPlayerBlockPos()
		sleep(3000)
		local x1,y1,z1 = getPlayerBlockPos()
		if anti_travador and x==x1 and y==y1 and z==z1 then
			forward()
			left()
			right()
			back(600)
			sleep(700)
			sleep(700)
			if ileft then
				left(-1)
			else
				right(-1)
			end
		end
	end
end

function correr()
	right(-1)
	ileft = false
	while true do
		local x,y,z = getPlayerBlockPos()
		if x == -bloco then
			break
		end
		look(9,0)
		attack()
	end
	sleep(400)
	right()
end

function icorrer()
	left(-1)
	ileft = true
	while true do
		local x,y,z = getPlayerBlockPos()
		if x == bloco then
			break
		end
		look(-9,0)
		attack()
	end
	sleep(400)
	left()
end

function correri()
	left(-1)
	ileft = true
	while true do
		local x,y,z = getPlayerBlockPos()
		if x == -bloco then
			break
		end
		look(171,0)
		attack()
	end
	sleep(400)
	left()
end

function icorreri()
	right(-1)
	ileft = false
	while true do
		local x,y,z = getPlayerBlockPos()
		if x == bloco then
			break
		end
		look(-171,0)
		attack()
	end
	sleep(400)
	right()
end

function quantidade()
	local inv = openInventory()
	local map = inv.mapping.inventory
	local valor = 0
	for _,a in ipairs(map.main) do
		local item = inv.getSlot(a)
		if item and item.id=="minecraft:reeds" and item.nbt.tag.ExtraAttributes.id == "ENCHANTED_SUGAR_CANE" then
			valor = valor + item.amount*25600
		end
		if item and item.id=="minecraft:sugar" then
			valor = valor + item.amount*160
		end
	end
	for _,a in ipairs(map.hotbar) do
		local item = inv.getSlot(a)
		if item and item.id=="minecraft:reeds" and item.nbt.tag.ExtraAttributes.id == "ENCHANTED_SUGAR_CANE" then
			valor = valor + item.amount*25600
		end
		if item and item.id=="minecraft:sugar" then
			valor = valor + item.amount*160
		end
	end
	return valor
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

function guardarCogumelo()
	pick("minecraft:reeds")
	local x,y,z = getPlayerBlockPos()
	lookAt(x+1,y+0.5,z+0.5)
	waitTick()
	use()
	sleep(1000)
	local inv = openInventory()
	local map = inv.mapping["double chest"]
	if inv.getSlot(45) and inv.getSlot(45).id == "minecraft:nether_star" then
		inv.close()
		pick("minecraft:iron_hoe")
		pick("minecraft:diamond_hoe")
		return
	end
	for b = 55 ,90 do
		local item = inv.getSlot(b)
		if item and (item.nbt.tag.ExtraAttributes.id == "ENCHANTED_RED_MUSHROOM" or item.nbt.tag.ExtraAttributes.id == "ENCHANTED_BROWN_MUSHROOM") then
			inv.quick(b)
			sleep(200)
		end
	end
	for _,b in ipairs(map.hotbar) do
		local item = inv.getSlot(b)
		if item and (item.nbt.tag.ExtraAttributes.id == "ENCHANTED_RED_MUSHROOM" or item.nbt.tag.ExtraAttributes.id == "ENCHANTED_BROWN_MUSHROOM") then
			inv.quick(b)
			sleep(200)
		end
	end
	inv.close()
	sleep(500)
	pick("minecraft:iron_hoe")
	pick("minecraft:diamond_hoe")
end


function ligar()
	while true do
		local valor = quantidade()
		local tempo_inicial = os.clock()
		anti_travador = true
		local altura = getPlayer().pos[2]
		while getPlayer().pos[2] == altura do
			correr()
			forward(600)
			sleep(650)
			icorrer()
			forward(600)
			sleep(650)
		end
		anti_travador = false
		local proximo_valor = quantidade()
		local tempo_final = os.clock()
		if proximo_valor - valor == 0 then
			say("/hub")
		end
		local resultado = (proximo_valor - valor)/(tempo_final-tempo_inicial)*3600
		log(resultado)
		sleep(4000)
		anti_travador = true
		local altura = getPlayer().pos[2]
		while getPlayer().pos[2] == altura do
			correri()
			forward(600)
			sleep(650)
			icorreri()
			forward(600)
			sleep(650)
		end
		anti_travador = false
		valor = quantidade()
		if proximo_valor - valor == 0 then
			say("/hub")
		end
		tempo_inicial = os.clock()
		local resultado = (proximo_valor - valor)/(tempo_final-tempo_inicial)*3600
		log(resultado)
		sleep(4000)
	end
end

local parar = false

function checarhotbar()
	local inv = openInventory()
	local map = inv.mapping.inventory
	for _,a in ipairs(map.hotbar) do
		if inv.getSlot(a) then
			return true
		end
	end
	return false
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

local ativar = thread.new(ligar)
local antbug = thread.new(antitravador)
local verificar = thread.new(checar)
verificar.start()
antbug.start()
ativar.start()
while true do
	while not parar do
		sleep(600)
	end
	ativar.stop()
	antbug.stop()
	forward()
	back()
	left()
	right()
	while parar do
	end
	ativar = thread.new(ligar)
	antbug = thread.new(antitravador)
	antbug.start()
	ativar.start()
end
forward()
left()
right()
back()
verificar.stop()
ativar.stop()
antbug.stop()
if true then 
	return
end
