# DPB mod 1.0.69: parte de GOLDEN SPEAR (Prime)
summon minecraft:marker ~ ~ ~ {Rotation:[0.0f,-90.0f],CustomName:'{"text":"GOLDEN SPEAR"}',Tags:["dke.gsp","dke.gsp.w","dke.gsp.n"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.gsp.n] dke.gsp 0
tag @e[type=minecraft:marker,tag=dke.gsp.n] remove dke.gsp.n
playsound minecraft:entity.elder_guardian.curse hostile @a[distance=..64] ~ ~ ~ 2.1 1
