# DPB mod 1.0.51: sin el atomo: la TNT la dibuja el mod siguiendo a la entidad / ejecutor: item_display dke.f1eye / forzar: automatico en Chaos Prison
# Ultimate v99: particulas forzadas solo a jugadores a <=96 bloques (rendimiento). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# v333: ojo de ender recto del dragon de Chaos Prison (ejecutor: el ojo). 1 bloque/tick (antes 2: -50 %), ATRAVIESA los bloques y solo explota si toca a un jugador. Vive 80 ticks (mismo alcance de 80 bloques). NO es teledirigido.
scoreboard players add @s dke.cooldown 1
# DPB mod 1.0.33: ATOMO de lineas del mod (lines atom: nucleo, 3 orbitas y electrones, cian y su complementario) en vez del ojo de ender y sus particulas; se refresca cada tick con la clave del proyectil. Ejecutor: el proyectil. Forzar: /dpb attack cp/all_a
tp @s ^ ^ ^1
execute if entity @a[distance=..3,gamemode=!spectator,gamemode=!creative,limit=1] run return run function dke:f1/eye_hit
execute if score @s dke.cooldown matches 80.. run kill @s
