if(areiaLigada) then
	areiaLigada = not areiaLigada
	forward()
	left()
	right()
	attack(0)
	return
end
areiaLigada = true

local function checarinv()
	local inv = openInventory()
	local map = inv.mapping.inventory
	local valor = 0
	for _,a in ipairs(map.main) do
		local item = inv.getSlot(a)
		if item and item.id=="minecraft:sand" and item.nbt.tag.ExtraAttributes.id ~= "ENCHANTED_SAND" then
			valor = valor + item.amount
		end
	end
	for _,a in ipairs(map.hotbar) do
		local item = inv.getSlot(a)
		if item and item.id=="minecraft:sand" and item.nbt.tag.ExtraAttributes.id ~= "ENCHANTED_SAND" then
			valor = valor + item.amount
		end
	end
	if valor > 1500 then
		forward(0)
		left(0)
		say("/craft")
		sleep(1000)
		item = inv.getSlot(17)
		if item and item.nbt.tag.ExtraAttributes.id == "ENCHANTED_SAND" then
			item = inv.getSlot(17)
			for a=1,6 do
				item = inv.getSlot(17)
				if item and item.nbt.tag.ExtraAttributes.id == "ENCHANTED_SAND" then
					inv.quick(17)
				end
				sleep(500)
			end
		end
	end
	inv.close()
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

local locais = {}
locais[1] = {
	x = 296,
	z = -357
}
locais[2] = {
	x = 302,
	z = -378
}
locais[3] = {
	x = 311,
	z = -385
}
locais[4] = {
	x = 321,
	z = -368
}
locais[5] = {
	x = 309,
	z = -354
}

local function calcyawto(x,z)
	local x1,y,z1 = getPlayerPos()
	resposta = math.deg(math.atan((z-z1)/(x-x1)))
	if x-x1 > 0 then
		resposta = resposta-90
	else
		resposta = resposta+90
	end
	return resposta
end

while areiaLigada do
	waitTick()
	pick("minecraft:golden_sword")
	waitTick()
	use()
	waitTick()
	pick("minecraft:diamond_shovel")
	waitTick()

	forward(-1)
	left(-1)
	sprint(true)
	for _,spots in ipairs(locais) do
		while areiaLigada do
			look(calcyawto(spots.x,spots.z)+45,30)
			local x,y,z = getPlayerPos()
			if math.abs(x-spots.x) < 1 then
				break
			end
			attack()
			sleep(5)
		end
		if not areiaLigada then
			break
		end
	end
	checarinv()
end

