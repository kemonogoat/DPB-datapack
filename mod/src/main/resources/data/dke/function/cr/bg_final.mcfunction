# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: breeze, fin del tiempo: dispara solo si el jugador objetivo tiene >= 5 cargas
scoreboard players operation $bgp dke.cr = @s dke.crp
execute as @a[gamemode=!spectator] if score @s dke.pid = $bgp dke.cr if score @s dke.cgc matches 5.. run function dke:cr/bg_fire
