function getIdRel(x,y,z)
	local a,b,c = getPlayerBlockPos()
	return getBlock(a+x,b+y,c+z)
end

function pickcana(item)
	local inventario = openInventory().mapping.inventory.hotbar
	for a,b in pairs(inventario) do
		if openInventory().getSlot(b) and openInventory().getSlot(b).id == item and openInventory().getSlot(b).amount > 10 then
			setHotbar(a)
			break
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

function verificarQuantidade()
	while true do
		local inventario = openInventory().mapping.inventory.hotbar
		local quantia = 0
		for a,b in pairs(inventario) do
			if openInventory().getSlot(b) and openInventory().getSlot(b).id == "minecraft:reeds" and openInventory().getSlot(b).amount > 10 then
				quantia = quantia + openInventory().getSlot(b).amount
			end
		end
		if quantia < 280 then
			say("/pickupstash")
		end
		sleep(3000)
	end
end

function puxar()
	forward(-1)
	sprint(true)
	while getPlayer().pos[1] < 79 do
		look(-90,90)
		pickcana("minecraft:reeds")
		use()
		sleep(60)
	end
	forward()
	sneak(600)
end

function ipuxar()
	forward(-1)
	sprint(true)
	while getPlayer().pos[1] >  -79 do
		look(90,90)
		pickcana("minecraft:reeds")
		use()
		sleep(60)
	end
	forward()
	sneak(600)
end

function ligar()
	while getPlayer().pos[3] < 79 do
	
		pick("minecraft:golden_sword")
		waitTick()
		use()
		waitTick()
		
		puxar()
		local z = math.floor(getPlayer().pos[3])
		while math.floor(getPlayer().pos[3]) - z <= 0 do
			sneak(-1)
			right(-1)
		end
		right()
		sneak(0)
		
		pick("minecraft:golden_sword")
		waitTick()
		use()
		waitTick()

		ipuxar()
		
		local z = math.floor(getPlayer().pos[3])
		while math.floor(getPlayer().pos[3]) - z <= 1.2 do
			sneak(-1)
			left(-1)
		end
		back(-1)
		sleep(500)
		while getPlayer().velocity[1] == 0 do
			left(-1)
		end
		left()
		right(300)
		sleep(300)
		back(0)
		sneak(0)
	end
end

if ligado then
	ligado = false
	return
end
ligado = true

local ativar = thread.new(ligar)
ativar.start()
local verificar = thread.new(verificarQuantidade)
verificar.start()
while ligado do
	sleep(350)
end
ativar.stop()
verificar.stop()
if true then 
	return
end


