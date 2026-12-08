# v95 / DPB mod 1.0.6: beacon lanzado de VIRTUE-V (y los 3 de FURIOUS VIRTUE-V). Ejecutor: el display, en su posicion.
# 1.0.6: AMAGA: no viaja recto desde el principio. Ticks 1-56: desaparece y reaparece 4 veces (14, 28, 42, 56) por delante de
# hacia donde se mueve el jugador mas cercano (vrt/mv_jump), sin dano y sin arrastrarse: donde aparece se queda quieto.
# 57-76: en su sitio final se alza el brillo (pilar de luz del mod) 1 s. 77+: sale disparado hacia el jugador (1,1 b/tick,
# furioso 1,5) con dano, rastro de fuego y explosion al tocar. Forzar: /function dke:force/virtue_v o furious_virtue_v
scoreboard players add @s dke.hzang 1
execute positioned 0 ~ 0 unless entity @s[distance=..170] run return run kill @s
execute if score @s dke.hzang matches 14 run return run function dke:vrt/mv_jump
execute if score @s dke.hzang matches 28 run return run function dke:vrt/mv_jump
execute if score @s dke.hzang matches 42 run return run function dke:vrt/mv_jump
execute if score @s dke.hzang matches 56 run return run function dke:vrt/mv_jump
execute if score @s dke.hzang matches ..56 run return 0
# brillo que se alza (el pilar del mod sustituye al beacon de item: fade in de 1 s) y sigue mientras viaja
dpbvfx pillar @s ff4fd8
execute if score @s dke.hzang matches 57 run playsound minecraft:block.beacon.power_select hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.7
execute if score @s dke.hzang matches 57 run playsound minecraft:block.respawn_anchor.charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.8
execute if score @s dke.hzang matches ..76 run return 0
execute if score @s dke.hzang matches 77 if entity @p[gamemode=!spectator,distance=..200] facing entity @p[gamemode=!spectator] feet run tp @s ~ ~ ~ ~ 0
execute if score @s dke.hzang matches 77 run playsound minecraft:block.beacon.activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 1.4
execute if score @s dke.hzang matches 77 run playsound minecraft:entity.wither.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 0.8
execute if entity @s[tag=!dke.vrv.fu] run tp @s ^ ^ ^1.1
execute if entity @s[tag=dke.vrv.fu] run tp @s ^ ^ ^1.5
execute if score @s dke.hzang matches 200.. run return run kill @s
function dke:f1/bm_fire
tag @a remove dke.f1bhit
execute positioned ~-1.5 -64 ~-1.5 as @a[dx=3,dy=400,dz=3,gamemode=!spectator,limit=1] at @s run function dke:vrt/mv_hit
execute if entity @a[tag=dke.f1bhit,limit=1] run kill @s
tag @a remove dke.f1bhit
