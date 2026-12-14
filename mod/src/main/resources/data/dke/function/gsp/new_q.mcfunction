# DPB mod 1.0.69: parte de GOLDEN SPEAR (Prime)
# GOLDEN SPEAR silenciosa (FURIOUS FISSION): igual que gsp/new pero sin sonido propio (dke.gsp.q: tampoco suena al caer) y marcada dke.gsp.f para borrarse con la explosion
summon minecraft:marker ~ ~ ~ {Rotation:[0.0f,-90.0f],CustomName:'{"text":"GOLDEN SPEAR"}',Tags:["dke.gsp","dke.gsp.w","dke.gsp.n","dke.gsp.f","dke.gsp.q"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.gsp.n] dke.gsp 0
tag @e[type=minecraft:marker,tag=dke.gsp.n] remove dke.gsp.n
