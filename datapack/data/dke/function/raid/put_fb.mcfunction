# aviso (una vez por oleada) de que el spawn por cristal-torre fallo y se uso un respaldo
scoreboard players add $fb dke.raid 1
execute if score $fbm dke.raid matches 0 run tellraw @a[predicate=dke:dragon_lair] {"text":"[Raid] el spawn por cristal-torre fallo; usando respaldo","color":"dark_gray"}
scoreboard players set $fbm dke.raid 1
