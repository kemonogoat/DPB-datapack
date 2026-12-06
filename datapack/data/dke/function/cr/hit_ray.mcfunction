# Ultimate v221: impacto con chispas y destello del mod; ejecutor: jugador / forzar: Crystal Raid o Chimera
# ejecutor: jugador alcanzado por el disparo del shulker ($cv: 0 fuego, 1 hielo)
# fuego: 20 de dano (player_attack) + ceguera 0,5 s + Veneno I 2 s + sonido de entidad en llamas apagada con agua
execute if score $cv dke.cr matches 0 run damage @s 20 minecraft:player_attack
execute if score $cv dke.cr matches 0 run effect give @s minecraft:blindness 1 0 true
execute if score $cv dke.cr matches 0 run effect give @s minecraft:poison 2 0 true
execute if score $cv dke.cr matches 0 run scoreboard players set @s dke.crb 10
execute if score $cv dke.cr matches 0 run playsound minecraft:entity.generic.extinguish_fire hostile @a[distance=..48] ~ ~1 ~ 1 1
execute if score $cv dke.cr matches 0 run function dke:dv/c {c:"sparks ~ ~1 ~ ffa020 18 0.45 18"}
execute if score $cv dke.cr matches 0 run function dke:dv/c {c:"flash ~ ~1 ~ ff8a1a 2.5 7"}
# hielo (por bala): 4 de dano (player_attack) + Hambre III 2 s (sin ceguera) + cristal rompiendose a bajo volumen
execute if score $cv dke.cr matches 1 run damage @s 4 minecraft:player_attack
execute if score $cv dke.cr matches 1 run effect give @s minecraft:hunger 2 2 true
execute if score $cv dke.cr matches 1 run playsound minecraft:block.glass.break hostile @a[distance=..48] ~ ~1 ~ 0.35 1
execute if score $cv dke.cr matches 1 run function dke:dv/c {c:"sparks ~ ~1 ~ dff4ff 18 0.4 18"}
execute if score $cv dke.cr matches 1 run function dke:dv/c {c:"flash ~ ~1 ~ 8fd8ff 2.2 7"}
