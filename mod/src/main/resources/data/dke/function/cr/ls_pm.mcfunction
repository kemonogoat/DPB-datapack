# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
scoreboard players set $ok dke.cr 1
# v58: cada 2 particulas que salen, el jugador oye a la bruja bebiendo
execute if score $m dke.cr matches 0 run playsound minecraft:entity.witch.drink master @a[distance=..1.5] ~ ~ ~ 1.5 1
summon minecraft:marker ~ ~ ~ {Tags:["dke.ls.p","dke.ls.new"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.ls.new,distance=..0.1] dke.lst 0
tag @e[type=minecraft:marker,tag=dke.ls.new,distance=..0.1] remove dke.ls.new
