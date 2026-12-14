# DPB mod 1.0.69: ATAQUE FURIOUS DRILL | Prime (fase 3), FURIOUS | id 32
# DPB mod 1.0.69: ATAQUE que hace: SOUL DRILL con grietas al doble (reusa sd/) / ejecutor: dragon / forzar: /dpb attack furious_drill
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v200: FURIOUS DRILL (Prime, id 32, interruptor $p2fdr dke.compat, usado $ufdr dke.sq): SOUL DRILL con grietas al doble, explosion de creeper cargado y salto hacia el jugador cada 3 grietas (2 veces) y volcan de obsidiana al final / ejecutor: dragon / forzar: /function dke:force/furious_drill
execute if score $act dke.sd matches 1 run return 0
function dke:sd/start
execute unless score $act dke.sd matches 1 run return 0
scoreboard players set $fur dke.sd 1
scoreboard players set $jn dke.sd 0
scoreboard players set $kc dke.sd 0
playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.5
playsound minecraft:entity.ravager.roar hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.6
dpbvfx puff star ~ ~2 ~ 3 2 3 0 20 1.2 FF3030
dpbvfx puff glow ~ ~2 ~ 4 2 4 0 80 2.5 [1.0,0.15,0.3]
