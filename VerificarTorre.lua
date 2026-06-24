local x,y,z = -79,19,-79
if verificarTorre then
	log("&4Desligou")
	verificarTorre = not verificarTorre
	for _,b in ipairs(blocos) do
		b.destroy()
	end
	return
end
verificarTorre = true
blocos = {}
for a=39,41 do
	for b=1,41 do
		for c=1,59 do
			local bloco = getBlock(x+b*4-3,y+c*4-2,z+a*4-4)
			if bloco.id ~= "minecraft:cactus" then
				blocos[#blocos+1] = hud3D.newBlock(x+b*4-3,y+c*4-2,z+a*4-4)
				blocos[#blocos].changeTexture("block:minecraft:blocks/redstone_block")
				blocos[#blocos].xray(true)
			end
			local bloco = getBlock(x+b*4-4,y+c*4-2,z+a*4-3)
			if bloco.id ~= "minecraft:cactus" then
				blocos[#blocos+1] = hud3D.newBlock(x+b*4-4,y+c*4-2,z+a*4-3)
				blocos[#blocos].changeTexture("block:minecraft:blocks/redstone_block")
				blocos[#blocos].xray(true)
			end
			local bloco = getBlock(x+b*4-5,y+c*4-2,z+a*4-4)
			if bloco.id ~= "minecraft:cactus" then
				blocos[#blocos+1] = hud3D.newBlock(x+b*4-5,y+c*4-2,z+a*4-4)
				blocos[#blocos].changeTexture("block:minecraft:blocks/redstone_block")
				blocos[#blocos].xray(true)
			end
			local bloco = getBlock(x+b*4-4,y+c*4-2,z+a*4-5)
			if bloco.id ~= "minecraft:cactus" then
				blocos[#blocos+1] = hud3D.newBlock(x+b*4-4,y+c*4-2,z+a*4-5)
				blocos[#blocos].changeTexture("block:minecraft:blocks/redstone_block")
				blocos[#blocos].xray(true)
			end
		end
	end
end
log(#blocos)
for _,b in ipairs(blocos) do
	b.enableDraw()
end
