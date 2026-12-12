# v116: 12 balas de shulker RECTAS hacia el jugador (dke:sb/*), una cada 4 ticks, desde un racimo a 10 bloques del dragon. Antes: anillo de 13 teledirigidas (pared).
playsound entity.shulker.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3.5 0.85 1
function dke:sb/volley {d:10,h:0}
tag @e[type=minecraft:shulker_bullet,tag=dke.sbn] remove dke.sbn
execute unless entity @a[gamemode=!creative,gamemode=!spectator,predicate=dke:dragon_lair,limit=1] run kill @e[type=minecraft:shulker_bullet,tag=dke.bullet]
