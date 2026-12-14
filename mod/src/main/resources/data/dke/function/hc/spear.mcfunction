# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# ejecutor: jugador, en su posicion. GOLDEN SPEAR instantanea sobre el (cae y se clava al momento: gsp/fall)
tag @s add dke.egs
summon minecraft:marker ~ ~ ~ {Rotation:[0.0f,-90.0f],CustomName:'{"text":"GOLDEN SPEAR"}',Tags:["dke.gsp","dke.gsp.w","dke.gsp.n","dke.gsp.h"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.gsp.n] dke.gsp 0
execute as @e[type=minecraft:marker,tag=dke.gsp.n] at @s run function dke:gsp/fall
tag @e[type=minecraft:marker,tag=dke.gsp.n] remove dke.gsp.n
