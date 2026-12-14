# DPB mod 1.0.69: parte de ABYSSAL CHARGES (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 2E9BFF, blanco -> FFA62E; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# ejecutor: marcador de fuego. 140 ticks: fuego morado (se repone cada segundo), aliento de dragon y wither
scoreboard players add @s dke.cgt 1
scoreboard players operation #chm dke.compat = @s dke.cgt
scoreboard players operation #chm dke.compat %= #20 dke.compat
execute if score #chm dke.compat matches 1 if score @s dke.cgr matches 2 run function dke:p2/chg_f2p
execute if score #chm dke.compat matches 1 if score @s dke.cgr matches 4 run function dke:p2/chg_f4p
execute if score #chm dke.compat matches 1 if score @s dke.cgr matches 6 run function dke:p2/chg_f6p
execute if score @s dke.cgr matches 2 run particle minecraft:dragon_breath ~ ~0.3 ~ 0.9 0.25 0.9 0.02 4 force @a[distance=..110]
execute if score @s dke.cgr matches 4 run particle minecraft:dragon_breath ~ ~0.3 ~ 2.4 0.3 2.4 0.02 14 force @a[distance=..110]
execute if score @s dke.cgr matches 6 run particle minecraft:dragon_breath ~ ~0.3 ~ 3.8 0.3 3.8 0.02 30 force @a[distance=..110]
execute if score @s dke.cgr matches 2 run particle minecraft:dust_color_transition{from_color:[0.18,0.608,1.0],to_color:[0.098,0.333,0.549],scale:1.3} ~ ~0.4 ~ 0.9 0.3 0.9 0 2 force @a[distance=..110]
execute if score @s dke.cgr matches 4 run particle minecraft:dust_color_transition{from_color:[0.18,0.608,1.0],to_color:[0.098,0.333,0.549],scale:1.3} ~ ~0.4 ~ 2.4 0.3 2.4 0 8 force @a[distance=..110]
execute if score @s dke.cgr matches 6 run particle minecraft:dust_color_transition{from_color:[0.18,0.608,1.0],to_color:[0.098,0.333,0.549],scale:1.3} ~ ~0.4 ~ 3.8 0.3 3.8 0 16 force @a[distance=..110]
execute if score #chm dke.compat matches 0 if score @s dke.cgr matches 2 run effect give @a[distance=..2.6,gamemode=!spectator,gamemode=!creative] minecraft:wither 3 1 false
execute if score #chm dke.compat matches 0 if score @s dke.cgr matches 4 run effect give @a[distance=..4.6,gamemode=!spectator,gamemode=!creative] minecraft:wither 3 1 false
execute if score #chm dke.compat matches 0 if score @s dke.cgr matches 6 run effect give @a[distance=..6.6,gamemode=!spectator,gamemode=!creative] minecraft:wither 3 1 false
execute if score @s dke.cgt matches 140.. run function dke:p2/chg_clr
execute if score @s dke.cgt matches 140.. run kill @s
