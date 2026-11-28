# Ningun ataque/explosion/dragon rompe bloques mientras hay un Ender Dragon vivo en The End.
execute in minecraft:the_end positioned 0 80 0 if entity @e[type=minecraft:ender_dragon,distance=..600,limit=1] unless score $dke.nogrief dke.compat matches 1 run function dke:compat/grief_off
execute in minecraft:the_end positioned 0 80 0 unless entity @e[type=minecraft:ender_dragon,distance=..600,limit=1] if score $dke.nogrief dke.compat matches 1 run function dke:compat/grief_on
