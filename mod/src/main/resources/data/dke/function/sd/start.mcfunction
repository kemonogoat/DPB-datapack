# DPB mod 1.0.69: ATAQUE SOUL DRILL | Prime (fase 3) | id 31
# DPB mod 1.0.69: ATAQUE que hace: dispara una esfera al suelo y alli se forma un taladro de almas / ejecutor: dragon / forzar: /dpb attack soul_drill
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v136: el dragon dispara una esfera (dke.sd.s) al punto donde se formara el taladro (dke.sd.c ya esta alli). Antes v133: taladro x2 inclinado a 75 grados (viene del lado del dragon). Antes v132: SOUL DRILL (id 31): el dragon lanza un taladro-piramide de obsidiana (filas que giran alternando sentido) que vuela sobre el jugador, cae recto, taladra 20 s haciendo grietas hacia el jugador (fuego, gateway cada 3 bloques: 20 de dano + quema) y lanza bloques (5 de dano). Ejecutor: dragon. Forzar: /function dke:force/soul_drill
execute if score $act dke.sd matches 1 run return 0
# Ultimate v200: SOUL DRILL normal: sin modo FURIOUS DRILL ($fur dke.sd) / ejecutor: dragon / forzar: /function dke:force/soul_drill
scoreboard players set $fur dke.sd 0
# Ultimate v201: sin espera de salto pendiente / ejecutor: dragon / forzar: /function dke:force/soul_drill
scoreboard players set $jw dke.sd 0
scoreboard players set $kw dke.sd 0
# Ultimate v204: quita la posicion guardada del salto / forzar: /function dke:force/furious_drill
kill @e[type=minecraft:marker,tag=dke.fdr.rt]
tag @a remove dke.sd.t
tag @p[gamemode=!spectator,predicate=dke:dragon_lair] add dke.sd.t
execute unless entity @a[tag=dke.sd.t,limit=1] run return 0
function dke:sd/clean
tag @s add trueEnding_inattack
tag @s add dke.sd.mark
scoreboard players set $act dke.sd 1
scoreboard players set $ph dke.sd 1
scoreboard players set $t dke.sd 0
scoreboard players set $kn dke.sd 0
scoreboard players set $kl dke.sd 0
execute rotated ~ 0 positioned ^ ^1 ^-6 run summon minecraft:marker ~ ~ ~ {Tags:["dke.sd.c"]}
execute as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] at @s facing entity @a[tag=dke.sd.t,limit=1] feet run tp @s ~ ~ ~ ~ 75
execute rotated ~ 0 positioned ^ ^1 ^-6 run summon minecraft:marker ~ ~ ~ {Tags:["dke.sd.s"]}
execute at @a[tag=dke.sd.t,limit=1] positioned over motion_blocking rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] positioned ^ ^ ^-31 as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run tp @s ~ ~ ~
scoreboard players set $f dke.sd 0
scoreboard players set $pul dke.sd 0
scoreboard players set $fa dke.sd 0
scoreboard players set $fb dke.sd 0
playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.7
playsound minecraft:entity.ender_dragon.shoot hostile @a[distance=..128] ~ ~ ~ 3 0.6
execute at @e[type=minecraft:marker,tag=dke.sd.s,limit=1] run playsound minecraft:block.respawn_anchor.charge hostile @a[distance=..96] ~ ~ ~ 3 0.5
execute at @e[type=minecraft:marker,tag=dke.sd.s,limit=1] run dpbvfx puff portal ~ ~ ~ 2 3 2 0.1 120 1 00E5FF
execute at @e[type=minecraft:marker,tag=dke.sd.s,limit=1] run dpbvfx puff soul ~ ~ ~ 2 3 2 0.05 60 1 3FD0FF
