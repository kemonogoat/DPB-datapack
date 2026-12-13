scoreboard players add @s dke.phase 1
# Fase 2 eliminada (v28): 1 -> 3 directamente (ids internos 1 / 3 / 4)
execute if score @s dke.phase matches 2 run scoreboard players set @s dke.phase 3
effect clear @s
item replace entity @s weapon.mainhand with totem_of_undying
# reinicia el estado de ataques de TRU.E (vida extra TRU, tags de escalada)
execute if score @s trueEnding_health_extra_max matches 1.. run scoreboard players operation @s trueEnding_health_extra = @s trueEnding_health_extra_max
tag @s remove trueEnding_halfhealth
tag @s remove trueEnding_quarterhealth
tag @s remove trueEnding_inattack
tag @s remove trueEnding_inattack_doubledive
scoreboard players set @s trueEnding_bosstime 219
scoreboard players set @s trueEnding_bosstime2 0
scoreboard players set @s dke.phase_t 0
data modify entity @s Invulnerable set value 0b
data modify entity @s DragonPhase set value 0
# vida, nombre y barra de la nueva fase
function dke:compat/phase_apply
# Fase 4 (The Final Roar): 1 HP, invulnerable 45 s, quieto en el centro
execute if score @s dke.phase matches 4 run function dke:compat/final_roar_start
function dke:compat/phase_intro
particle minecraft:totem_of_undying ~ ~2 ~ 2 2 2 0.5 80 force
playsound minecraft:item.totem.use hostile @a[distance=..128] ~ ~ ~ 4 1
