# DPB mod 1.0.38: sin encantamientos ni objetos del DKE (borrados para un botin propio) / ejecutor: cada jugador / forzar: corre solo
scoreboard players add @s dke.cooldown 0
execute if score @s dke.cooldown matches 1.. run scoreboard players remove @s dke.cooldown 1
