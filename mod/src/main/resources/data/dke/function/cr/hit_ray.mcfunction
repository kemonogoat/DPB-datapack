# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v230: fuego: ademas del impacto 3D, sprite 2D pixelado fire_impact (estrella de 8 puntas, modo dir: fijo de cara al blaze) / ejecutor: jugador / forzar: /function dke:force/crystal_raid_mob_v {v:0}
# Ultimate v229: impacto de fuego 1 bloque delante del pecho hacia el blaze (con el cono abierto del mod 2.6.0 se ve de frente como estrella) / ejecutor: jugador / forzar: /function dke:force/crystal_raid_mob_v {v:0}
# Ultimate v227: fuego = impacto 3D del mod (/dpbvfx impact: rayos en cono hacia el tirador desde el pecho) en vez del sprite plano / ejecutor: jugador (giro = disparo) / forzar: /function dke:force/crystal_raid_mob_v {v:0}
# Ultimate v226: impacto propio del mod (sprite modo dir: fijo, de cara al tirador, 1,2 bloques delante del jugador hacia el disparo; solo se ve mirando al disparo): fuego = impact amarillo, hielo = copo snowflake azul / ejecutor: jugador (giro = direccion del disparo) / forzar: /function dke:force/crystal_raid_mob_v {v:0|1}
# Ultimate v221: impacto con chispas y destello del mod; ejecutor: jugador / forzar: Crystal Raid o Chimera
# ejecutor: jugador alcanzado por el disparo del shulker ($cv: 0 fuego, 1 hielo)
# fuego: 20 de dano (player_attack) + ceguera 0,5 s + Veneno I 2 s + sonido de entidad en llamas apagada con agua
execute if score $cv dke.cr matches 0 run damage @s 20 minecraft:player_attack
execute if score $cv dke.cr matches 0 run effect give @s minecraft:blindness 1 0 true
execute if score $cv dke.cr matches 0 run effect give @s minecraft:poison 2 0 true
execute if score $cv dke.cr matches 0 run scoreboard players set @s dke.crb 10
execute if score $cv dke.cr matches 0 run playsound minecraft:entity.generic.extinguish_fire hostile @a[distance=..48] ~ ~1 ~ 1 1
execute if score $cv dke.cr matches 0 run function dke:dv/c {c:"sparks ~ ~1 ~ ffa020 18 0.45 18"}
execute if score $cv dke.cr matches 0 positioned ~ ~0.9 ~ positioned ^ ^ ^-1.2 run function dke:dv/c {c:"flash ~ ~ ~ ff8a1a 2.5 7"}
execute if score $cv dke.cr matches 0 positioned ~ ~0.9 ~ positioned ^ ^ ^-1.0 run function dke:dv/c {c:"impact ~ ~ ~ ffd23a 2.4 10"}
execute if score $cv dke.cr matches 0 positioned ~ ~0.9 ~ positioned ^ ^ ^-1.0 run function dke:dv/c {c:"sprite ~ ~ ~ fire_impact ffffff 6 1.4 2.6 9 dir"}
# hielo (por bala): 4 de dano (player_attack) + Hambre III 2 s (sin ceguera) + cristal rompiendose a bajo volumen
execute if score $cv dke.cr matches 1 run damage @s 4 minecraft:player_attack
execute if score $cv dke.cr matches 1 run effect give @s minecraft:hunger 2 2 true
execute if score $cv dke.cr matches 1 run playsound minecraft:block.glass.break hostile @a[distance=..48] ~ ~1 ~ 0.35 1
execute if score $cv dke.cr matches 1 run function dke:dv/c {c:"sparks ~ ~1 ~ dff4ff 18 0.4 18"}
# DPB mod 1.0.5: impacto pixelado SPLIT WAVE (media luna azul) del hielo
execute if score $cv dke.cr matches 1 positioned ~ ~0.9 ~ positioned ^ ^ ^-0.8 run function dke:dv/c {c:"phit ~ ~ ~ 2 1"}
execute if score $cv dke.cr matches 1 positioned ~ ~0.9 ~ positioned ^ ^ ^-1.2 run function dke:dv/c {c:"flash ~ ~ ~ 8fd8ff 2.2 7"}
execute if score $cv dke.cr matches 1 positioned ~ ~0.9 ~ positioned ^ ^ ^-1.2 run function dke:dv/c {c:"sprite ~ ~ ~ snowflake 4aa8ff 8 1.2 3 14 dir"}
