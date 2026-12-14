# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# cables: 2 s en silencio; luego sonido de electricidad (dke:omt.electric, a poner en el resourcepack) y 8 s brillando, letales
scoreboard players add $et dke.omt 1
execute if score $cs dke.omt matches 0 if score $et dke.omt matches 40 run function dke:omt/to_glow
execute if score $cs dke.omt matches 0 if score $et dke.omt matches 120 run function dke:omt/elec
execute if score $cs dke.omt matches 0 if score $et dke.omt matches 200.. run return run function dke:omt/cycle_end
# v255: Corona Shotgun: v256: 1 s de aviso (20 ticks) y 5 s letales (hasta el tick 120) con electric2 (se repite en el 104)
execute if score $cs dke.omt matches 1 if score $et dke.omt matches 20 run function dke:omt/to_glow
execute if score $cs dke.omt matches 1 if score $et dke.omt matches 104 run function dke:omt/elec
execute if score $cs dke.omt matches 1 if score $et dke.omt matches 120.. run return run function dke:omt/cycle_end
scoreboard players remove @a[scores={dke.omt=1..}] dke.omt 1
# particulas de los cables cada 6 ticks; el dano se comprueba cada 2 ticks (cooldown de 10 ticks por jugador)
scoreboard players set $c6 dke.omt 6
scoreboard players operation $pr dke.omt = $et dke.omt
scoreboard players operation $pr dke.omt %= $c6 dke.omt
execute store success score $pr dke.omt if score $pr dke.omt matches 0
execute if score $pr dke.omt matches 1 if score $cs dke.omt matches 0 as @e[type=minecraft:marker,tag=dke.omt.cb] at @s run function dke:omt/cab_line
execute unless score $pr dke.omt matches 1 if score $lethal dke.omt matches 1 if score $m2 dke.omt matches 0 if score $cs dke.omt matches 0 as @e[type=minecraft:marker,tag=dke.omt.cb] at @s run function dke:omt/cab_line

# tridentes armados desde que estan conectados por cables (toda esta fase): explotan solo si el jugador los toca
execute as @e[type=minecraft:item_display,tag=dke.omt.st] at @s run function dke:omt/axis
# v253: cables de la Corona Shotgun (rectas entre tridentes, blancos y azules); misma cadencia
execute if score $pr dke.omt matches 1 if score $cs dke.omt matches 1 as @e[type=minecraft:marker,tag=dke.omt.cb] at @s run function dke:omt/cs_line
execute unless score $pr dke.omt matches 1 if score $cs dke.omt matches 1 if score $lethal dke.omt matches 1 if score $m2 dke.omt matches 0 as @e[type=minecraft:marker,tag=dke.omt.cb] at @s run function dke:omt/cs_line
