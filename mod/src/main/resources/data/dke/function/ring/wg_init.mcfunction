# Ultimate v172: VIENTO: rafaga nueva: mira en la direccion del giro del anillo (tangente, siempre el mismo sentido), altura 0,5..3,5 y desplazamiento -4..4 hacia dentro/fuera al azar / ejecutor: marcador dke.rwg recien creado / forzar: Set of Fools
tag @s remove dke.rwgn
scoreboard players set @s dke.rpt 0
execute store result score #r dke.compat run random value 0..6
execute if score #r dke.compat matches 0 facing 0.0 ~ 0.0 run tp @s ^ ^0.5 ^-4 ~90 0
execute if score #r dke.compat matches 1 facing 0.0 ~ 0.0 run tp @s ^ ^1.5 ^-2 ~90 -3
execute if score #r dke.compat matches 2 facing 0.0 ~ 0.0 run tp @s ^ ^2.5 ^ ~90 3
execute if score #r dke.compat matches 3 facing 0.0 ~ 0.0 run tp @s ^ ^3.5 ^2 ~90 -2
execute if score #r dke.compat matches 4 facing 0.0 ~ 0.0 run tp @s ^ ^1 ^4 ~90 2
execute if score #r dke.compat matches 5 facing 0.0 ~ 0.0 run tp @s ^ ^2 ^-1 ~90 0
execute if score #r dke.compat matches 6 facing 0.0 ~ 0.0 run tp @s ^ ^3 ^1 ~90 -4
