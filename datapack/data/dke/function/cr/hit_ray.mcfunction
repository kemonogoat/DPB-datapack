# ejecutor: jugador alcanzado por el disparo del shulker ($cv: 0 fuego, 1 hielo)
# fuego: 20 de dano (player_attack) + ceguera 0,5 s + Veneno I 2 s + sonido de entidad en llamas apagada con agua
execute if score $cv dke.cr matches 0 run damage @s 20 minecraft:player_attack
execute if score $cv dke.cr matches 0 run effect give @s minecraft:blindness 1 0 true
execute if score $cv dke.cr matches 0 run effect give @s minecraft:poison 2 0 true
execute if score $cv dke.cr matches 0 run scoreboard players set @s dke.crb 10
execute if score $cv dke.cr matches 0 run playsound minecraft:entity.generic.extinguish_fire hostile @a[distance=..48] ~ ~1 ~ 1 1
execute if score $cv dke.cr matches 0 run particle minecraft:flame ~ ~1 ~ 0.3 0.5 0.3 0.05 20 force @a[distance=..64]
# hielo (por bala): 4 de dano (player_attack) + Hambre III 2 s (sin ceguera) + cristal rompiendose a bajo volumen
execute if score $cv dke.cr matches 1 run damage @s 4 minecraft:player_attack
execute if score $cv dke.cr matches 1 run effect give @s minecraft:hunger 2 2 true
execute if score $cv dke.cr matches 1 run playsound minecraft:block.glass.break hostile @a[distance=..48] ~ ~1 ~ 0.35 1
execute if score $cv dke.cr matches 1 run particle minecraft:snowflake ~ ~1 ~ 0.3 0.5 0.3 0.05 20 force @a[distance=..64]
