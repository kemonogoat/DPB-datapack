# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# fase 1: cuenta atras de 60 s
scoreboard players add $hct dke.hc 1
scoreboard players set $hcr dke.hc 1200
scoreboard players operation $hcr dke.hc -= $hct dke.hc
scoreboard players operation $hcm dke.hc = $hct dke.hc
scoreboard players operation $hcm dke.hc %= $20 dke.hc
execute if score $hcm dke.hc matches 0 run function dke:hc/focus
# v36: el dragon sigue atacando con normalidad durante la cuenta atras, salvo los primeros 10 s (aparicion) y el tramo final (hasta que no quede ningun ataque en curso)
scoreboard players set $hcbz dke.hc 0
execute if score $hct dke.hc matches ..200 run scoreboard players set $hcbz dke.hc 1
execute if score $hct dke.hc matches 1200.. run scoreboard players set $hcbz dke.hc 1
# Ultimate v122: aura y barra de carga. Forzar: /function dke:force/furious_hypercharge
execute as @e[tag=dke.hce,limit=1] at @s run function dke:hc/aura
execute if score $hct dke.hc matches 10.. unless entity @e[tag=dke.hce,limit=1] run return run function dke:hc/saved
execute if score $hct dke.hc matches 1200.. run function dke:hc/idle
execute if score $hct dke.hc matches 1200.. if score #run ender_grid matches 1 run scoreboard players set $hci dke.hc 0
execute if score $hct dke.hc matches 1200.. if score $hci dke.hc matches 1 run function dke:hc/go
