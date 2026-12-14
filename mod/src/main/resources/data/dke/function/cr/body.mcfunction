# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: jugador, en su posicion. Crea el marcador dke.cr.t en el centro de su cuerpo segun la pose (de pie +0.9, agachado +0.75, nadando/gateando +0.3, durmiendo +0.1). La altura se deduce de su hitbox (cajas de 1 bloque de alto a 0.4 / 1.2 / 1.6 de los pies).
summon minecraft:marker ~ ~0.1 ~ {Tags:["dke.cr.t"]}
execute positioned ~-0.5 ~0.4 ~-0.5 if entity @s[dx=0,dy=0,dz=0] at @s run tp @e[type=minecraft:marker,tag=dke.cr.t] ~ ~0.3 ~
execute positioned ~-0.5 ~1.2 ~-0.5 if entity @s[dx=0,dy=0,dz=0] at @s run tp @e[type=minecraft:marker,tag=dke.cr.t] ~ ~0.75 ~
execute positioned ~-0.5 ~1.6 ~-0.5 if entity @s[dx=0,dy=0,dz=0] at @s run tp @e[type=minecraft:marker,tag=dke.cr.t] ~ ~0.9 ~
