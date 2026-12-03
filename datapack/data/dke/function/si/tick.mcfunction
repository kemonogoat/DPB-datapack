# Ultimate v184: INVOCACION NUEVA (sustituye la del mod BEI): perlas de ender en el borde del portal y animacion sincronizada con el intro theme / ejecutor: servidor (gate/tick) / forzar: function dke:force/summon_intro (animacion) | dke:force/summon_pearls (perlas)
execute if score $si dke.si matches 1 run scoreboard players set $idl dke.gate 0
execute if score $si dke.si matches 1 run return run function dke:si/run
scoreboard players add $pc dke.si 1
execute if score $pc dke.si matches 20.. run function dke:si/pl_chk
execute as @e[type=minecraft:item_display,tag=dke.si.pl] at @s run function dke:si/pl_tick
