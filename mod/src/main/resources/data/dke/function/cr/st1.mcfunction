# espera de 0,1 s (2 ticks, igual que el fuego) y disparo hacia la ultima marca (fuego: 1 bala instantanea; hielo v53: 1 proyectil tipo SHOCKTRAIN, cr/ice_shot)
execute if score @s dke.crv matches 0 if score @s dke.crw matches 2.. run function dke:cr/sh_shoot
execute if score @s dke.crv matches 1 if score @s dke.crw matches 2.. run function dke:cr/ice_shot
