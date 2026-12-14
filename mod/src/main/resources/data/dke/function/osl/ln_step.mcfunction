# DPB mod 1.0.69: parte de OBSIDIAN DISK (Prime)
# DPB mod 1.0.16: la linea roja es una cinta de luz del mod con pulsos (antes polvo de particulas) / ejecutor: igual que antes / forzar: /function dke:force/obsidian_disk
# Ultimate v203: un punto de la linea (a ras de suelo): particula cada 4 ticks, desde t20 detecta jugador a <=1.6 y pasa al siguiente bloque (osl/ln_next); maximo 200 / ejecutor: punto de la linea, mirando en horizontal a la torre / forzar: /function dke:force/obsidian_disk
scoreboard players operation $e2 dke.osl = $ls dke.osl
scoreboard players operation $e2 dke.osl %= $2 dke.osl
execute if score $m12 dke.osl matches 0 if score $e2 dke.osl matches 0 run dpbvfx fx seg ~ ~0.15 ~ ^ ^0.15 ^2 ff2a4a 1 18
execute if score $t dke.osl matches 20.. positioned ~ ~1 ~ if entity @a[gamemode=!spectator,distance=..1.6,limit=1] run scoreboard players set $cx dke.osl 1
scoreboard players remove $ls dke.osl 1
execute if score $ls dke.osl matches 1.. positioned ^ ^ ^1 run function dke:osl/ln_next
