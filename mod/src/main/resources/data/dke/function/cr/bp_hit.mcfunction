# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: proyectil, en su posicion (rincon de la caja). Marca muerto y llama al impacto del jugador mas cercano de la caja
scoreboard players set @s dke.cpd 1
scoreboard players operation $hu dke.cr = @s dke.cpu
scoreboard players operation $hk dke.cr = @s dke.cpk
execute if score @s dke.cpt matches 3 as @p[gamemode=!spectator,dx=2.2,dy=2.2,dz=2.2] at @s run function dke:cr/bt_hit
execute if score @s dke.cpt matches 4 as @p[gamemode=!spectator,dx=0.8,dy=0.8,dz=0.8] at @s run function dke:cr/sn_hit
