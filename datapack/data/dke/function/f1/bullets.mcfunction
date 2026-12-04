# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# v116: 12 balas de shulker RECTAS hacia el jugador (dke:sb/*), una cada 4 ticks, desde un racimo a 16 bloques y +4 de altura (fuera del hitbox del dragon). Antes: anillo teledirigido (pared).
function dke:fx/cp/void
function dke:sb/volley {d:16,h:4}
tag @e[type=minecraft:shulker_bullet,tag=dke.sbn] add dke.fxt
tag @e[type=minecraft:shulker_bullet,tag=dke.sbn] remove dke.sbn
execute unless entity @a[gamemode=!creative,gamemode=!spectator,predicate=dke:dragon_lair,limit=1] run kill @e[type=minecraft:shulker_bullet,tag=dke.bullet]
