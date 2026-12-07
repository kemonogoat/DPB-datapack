# Ultimate v89: nombre invisible en Set of Fools y antes de empezar. Ejecutor: global (despues de TRU.E). Forzar: automatico cada tick
# v44: la Fase 1 solo queda fija mientras dke.hp>=206 (>35 % de 1024); al bajar de ahi el dragon se libera (sigue siendo fase 1).
# Fase 1 (Chaos Prison) y Fase 4 (The Final Roar): el dragon REAL queda totalmente quieto en el centro (sobre el punto de aterrizaje elevado).
# Los senuelos del dive (trueEnding_mirrordragon) quedan excluidos. En la fase 4 se suelta cuando TRU.E inicia su fase final (bosstime >= 3000).
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!dke.freed,scores={dke.phase=1,dke.hp=513..}] run data modify entity @s DragonPhase set value 10
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!dke.freed,scores={dke.phase=1,dke.hp=513..,dke.intro=206..}] in minecraft:the_end positioned 0 0 0 if loaded 0 64 0 positioned over motion_blocking_no_leaves positioned ~ ~12 ~ run tp @s ~ ~ ~
# Ultimate v89: dragon del End sin nombre y aun sin iniciar (antes de Set of Fools): nombre invisible para que la barra vanilla no ponga "Ender Dragon"
execute if score $p1on dke.compat matches 1 in minecraft:the_end as @e[type=minecraft:ender_dragon,tag=!dke.started,tag=!trueEnding_mirrordragon,x=0,y=0,z=0,distance=..400] unless data entity @s CustomName run data modify entity @s CustomName set value '{"font":"dke:blank","text":"Set of Fools"}'
# v177: fase 1 "¿?" (id 0): el dragon real queda oculto bajo la isla (como en el dialogo del interludio), quieto, invulnerable y con la vida al maximo
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=0}] run data modify entity @s DragonPhase set value 10
# Ultimate v155: el dragon que baja por el portal (dke.p1dsc, p1s/s4) no se esconde / ejecutor: servidor / forzar: automatico
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=0},tag=!dke.p1dsc] in minecraft:the_end run tp @s 0 -50 0
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=0},tag=!dke.seqhide,tag=!dke.p1dsc] run data modify entity @s Invisible set value 1b
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=0}] run data modify entity @s Silent set value 1b
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=0}] run data modify entity @s CustomName set value '{"font":"dke:blank","text":"Set of Fools"}'
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=0}] run data modify entity @s Invulnerable set value 1b
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=0}] store result entity @s Health float 1 run attribute @s minecraft:generic.max_health get
# v8: reafirma la invulnerabilidad DESPUES de TRU.E (que pone Invulnerable:0b varias veces). Fase 1 mientras dure el escudo; fase 4 durante los 100 s.
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=1,dke.shield=1}] run data modify entity @s Invulnerable set value 1b
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=4,dke.phase_t=..1999,trueEnding_bosstime=..2999}] run data modify entity @s Invulnerable set value 1b
# v9: ademas de Invulnerable (que no vale contra creativo / dano que lo ignora), la vida se restablece cada tick mientras dure el escudo de la Fase 1.
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=1,dke.shield=1}] store result entity @s Health float 1 run attribute @s minecraft:generic.max_health get
# v8: rango normal (no bajo tierra / no muy lejos)
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon] at @s run function dke:compat/dragon_bounds
# v13: Fases 2-3: al posarse (DragonPhase 5-7) el dragon sube gradualmente 12 bloques (1/tick) en vez de usar un barrier; al dejar de estar posado se reinicia.
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon] unless score @s dke.lift matches 0.. run scoreboard players set @s dke.lift 0
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=2..3,trueEnding_dragonphase=5..7,dke.lift=..11}] at @s run function dke:compat/perch_lift
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon] unless score @s trueEnding_dragonphase matches 5..7 run scoreboard players set @s dke.lift 0
# v45: regreso al centro a los 40 HP
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=dke.ret,scores={dke.phase=1,dke.seq=0}] at @s run function dke:compat/phase_return
# v44: liberacion al 35 %
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!dke.freed,scores={dke.phase=1,dke.hp=..512,dke.seq=0}] at @s run function dke:compat/phase_free

# v319: el dragon es invulnerable durante DEATHSTRIKE (kanji previo + ataque). Se reafirma aqui, despues de TRU.E (que pone Invulnerable:0b); ds/unmark lo quita al terminar
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=dke.ds.mark] run data modify entity @s Invulnerable set value 1b
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=dke.ds.pm] run data modify entity @s Invulnerable set value 1b
# v362: PERCHING (fases 2-3): cuando el dragon va a posarse (DragonPhase 2 = aproximacion, 3 = aterrizaje) se teletransporta directamente al centro (punto de aterrizaje) para no perder tiempo corrigiendo la ruta
# DPB mod 1.0: sin el tp al centro si la IA de vuelo del mod esta encendida (planea hasta el pincho)
execute unless score $brain dke.compat matches 1 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!trueEnding_inattack,scores={dke.phase=2..3,trueEnding_dragonphase=2..3}] in minecraft:the_end positioned 0 0 0 if loaded 0 64 0 positioned over motion_blocking_no_leaves run tp @s ~ ~ ~
# Ultimate v110: PERCHING rapido en Prime: al aproximarse (DragonPhase 2) pasa directo a aterrizar (3) y se teletransporta al centro (linea v362); posado (5..7) solo 2 s (40 ticks) y despega (DragonPhase 4). Ejecutor: dragon real. Forzar: esperar a que el dragon se pose
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!trueEnding_inattack,scores={dke.phase=3,trueEnding_dragonphase=2}] run data modify entity @s DragonPhase set value 3
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon] unless score @s trueEnding_dragonphase matches 5..7 run scoreboard players set @s dke.perch 0
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!trueEnding_inattack,scores={dke.phase=3,trueEnding_dragonphase=5..7}] run scoreboard players add @s dke.perch 1
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!trueEnding_inattack,scores={dke.phase=3,dke.perch=40..}] run data modify entity @s DragonPhase set value 4
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.perch=40..}] run scoreboard players set @s dke.perch 0
