if not mods["pypostprocessing"] then return end
data.raw.recipe["blueprint-shotgun"].ingredients = {
    {type = "item", name = "iron-plate", amount = 15},
    {type = "item", name = "copper-plate", amount = 10},
    {type = "item", name = "iron-gear-wheel", amount = 15},
}

data.raw.technology["blueprint-shotgun"].prerequisites = {"steam-power"}

for i = 1, 8 do
	data.raw.technology["blueprint-shotgun-upgrade-"..i].unit.count = 25*i
	if i > 4 then
        data.raw.technology["blueprint-shotgun-upgrade-"..i].unit.ingredients[2] =  {"py-science-pack-1", 1}
    end
end 
