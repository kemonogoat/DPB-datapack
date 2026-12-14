# DPB mod 1.0.69: ATAQUE OMNI-TRIDENT / CORONA SHOTGUN | Prime (fase 3) | id -
# DPB mod 1.0.69: ATAQUE que hace: cada vez que acaba su enfriamiento (aunque haga otro ataque): corona giratoria de tridentes que se lanzan, o (50 %) CORONA SHOTGUN / ejecutor: dragon / forzar: /dpb attack omnitrident
# OMNI-TRIDENT. Ejecutor: dragon real de fase 2. Forzar: /execute as @e[type=ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:omt/start
execute if score $act dke.omt matches 1 run return 0
kill @e[tag=dke.omt]
tag @s add dke.omt.mark
scoreboard players set $act dke.omt 1
scoreboard players set $t dke.omt 0
scoreboard players set $ph dke.omt 1
scoreboard players set $cy dke.omt 0
scoreboard players set $nt dke.omt 0
scoreboard players set $w dke.omt 0
scoreboard players set $et dke.omt 0
scoreboard players set $lethal dke.omt 0
# v253: variante CORONA SHOTGUN (50 %): $cs = 1 (omt/cs_*). force/omnitrident la pone a 0, force/corona_shotgun a 1
execute store result score $cs dke.omt run random value 0..1
