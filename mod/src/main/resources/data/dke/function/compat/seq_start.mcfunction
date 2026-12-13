# Como el dragon (fase 1 derrotada, ya sin totem), en su posicion. "Muerte" de la fase 1: SIN xp y SIN portal (el dragon no muere de verdad: se oculta).
scoreboard players set $seq dke.compat 1
scoreboard players set $seqst dke.compat 0
scoreboard players set $qt dke.compat 0
scoreboard players set $sqf dke.compat 0
scoreboard players set @s dke.seq 1
scoreboard players set @s dke.seqshow 0
tag @s add dke.seqd
tag @s remove dke.freed
tag @s remove dke.ret
kill @e[type=minecraft:marker,tag=dke.retm]
tag @s add trueEnding_dragon_noAI
scoreboard players set @s dke.phase 3
# v43: nombre neutro durante el dialogo -> el resource pack lo muestra con el modelo/textura vanilla
data modify entity @s CustomName set value '{"text":""}'
tag @s remove trueEnding_halfhealth
tag @s remove trueEnding_quarterhealth
tag @s remove trueEnding_inattack
tag @s remove trueEnding_inattack_doubledive
scoreboard players set @s trueEnding_bosstime 219
scoreboard players set @s trueEnding_bosstime2 0
scoreboard players set @s dke.phase_t 0
item replace entity @s weapon.mainhand with totem_of_undying
data modify entity @s Silent set value 1b
data modify entity @s Invulnerable set value 1b
attribute @s minecraft:generic.max_health base set 1024
data modify entity @s Health set value 1024.0f
function dke:compat/bar_hide
# huevo + bedrock (a partir de la posicion actual del dragon)
function dke:compat/egg_drop
# todos los cristales activos se destruyen
execute as @e[type=minecraft:end_crystal,nbt={ShowBottom:1b},predicate=dke:dragon_lair] at @s run function dke:compat/seq_crystal_boom
function dke:compat/seq_dragon_hold
# v70: musica: fade-out de HATE + intermission
function dke:p1s/reset
function dke:music/seq_begin
# v333: limpia el Crystal Raid (shulker/blaze/breeze y amatistas) al empezar el dialogo
function dke:cr/reset
