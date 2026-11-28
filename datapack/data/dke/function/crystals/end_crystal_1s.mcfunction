scoreboard players operation @s dke.edk = $$dke.global dke.edk
scoreboard players operation @s dke.difficulty = $$dke.global dke.difficulty
scoreboard players operation @s dke.ominous = $$dke.global dke.ominous
scoreboard players add @s dke.state 0
scoreboard players add @s dke.time 0
scoreboard players add @s dke.time 1
execute unless score $p2off dke.compat matches 1 if entity @s[tag=dke.cursed_aura] run function dke:crystals/curse_trigger
execute if score @s dke.difficulty matches ..2 run scoreboard players set @s dke.count 1
execute if score @s dke.difficulty matches 3 run scoreboard players set @s dke.count 2
execute if score @s dke.difficulty matches 4.. run scoreboard players set @s dke.count 3
execute unless score $dke.f1 dke.compat matches 1 unless score $seq dke.compat matches 1 unless score $p1s dke.compat matches 1 unless score $p3 dke.compat matches 1 if score @s dke.state <= @s dke.count if score @s dke.time matches 5..14 unless score $dke.regen_cd dke.compat matches 1.. if predicate dke:chance/1 run function dke:crystals/regenerate
execute unless score $dke.f1 dke.compat matches 1 unless score $seq dke.compat matches 1 unless score $p1s dke.compat matches 1 unless score $p3 dke.compat matches 1 if score @s dke.state <= @s dke.count if score @s dke.time matches 15.. unless score $dke.regen_cd dke.compat matches 1.. run function dke:crystals/regenerate
execute if entity @e[predicate=dke:end_crystal/cursed,distance=..2,limit=1] run tag @s add dke.cursed_aura
# v41: el cristal brilla (glow) en lugar de los ladrillos-sombrero (ahora invisibles)
execute if entity @s[predicate=dke:dragon_lair] run data modify entity @s Glowing set value 1b
