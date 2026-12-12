# Ultimate v198: a22: aviso 1 s (1-19), sale la espada (20) y golpea (20-24), se hunde (36) y se borra (43) / ejecutor: marcador dke.cpnsw / forzar: /function dke:force/cp/a22
scoreboard players add @s dke.f1 1
execute if score @s dke.f1 matches 1 run playsound minecraft:block.chain.place hostile @a[distance=..32] ~ ~ ~ 1.5 0.6
execute if score @s dke.f1 matches 10 run playsound minecraft:block.chain.place hostile @a[distance=..32] ~ ~ ~ 1.5 0.9
execute if score @s dke.f1 matches 1..19 run particle minecraft:dust{color:[1.0,0.1,0.35],scale:1.2} ~ ~0.1 ~ 0.55 0 0.55 0 6 force @a[distance=..64]
execute if score @s dke.f1 matches 1..19 run particle minecraft:reverse_portal ~ ~0.2 ~ 0.4 0 0.4 0 2 force @a[distance=..64]
execute if score @s dke.f1 matches 20 run function dke:cpn/sw_up
execute if score @s dke.f1 matches 21 as @e[type=minecraft:item_display,tag=dke.cpnswd,distance=..0.1,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,1.6f,0f]}}
execute if score @s dke.f1 matches 20..24 positioned ~ ~1 ~ as @a[gamemode=!spectator,gamemode=!creative,distance=..1.6] run function dke:f1/cph {d:10}
execute if score @s dke.f1 matches 36 as @e[type=minecraft:item_display,tag=dke.cpnswd,distance=..0.1,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-3f,0f]}}
execute if score @s dke.f1 matches 43.. run kill @e[type=minecraft:item_display,tag=dke.cpnswd,distance=..0.1]
execute if score @s dke.f1 matches 43.. run kill @s
