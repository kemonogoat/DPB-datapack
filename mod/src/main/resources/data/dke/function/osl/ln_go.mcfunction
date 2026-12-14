# DPB mod 1.0.69: parte de OBSIDIAN DISK (Prime)
# DPB mod 1.0.16: cada cuanto se redibuja la linea ($m12: cada 12 ticks; el mod la mantiene entre medias) y un tramo por cada 2 bloques ($e2) / ejecutor: igual que antes / forzar: /function dke:force/obsidian_disk
# Ultimate v203: la linea sigue el suelo y llega hasta la pared de la otra torre (osl/ln_next) / ejecutor: suelo bajo el disco / forzar: /function dke:force/obsidian_disk
# Ultimate v202: recorre la linea del disco a la torre siguiente (paso de 1 bloque, maximo 200): la dibuja cada 4 ticks y desde t20 mira si la cruza un jugador ($cx) / ejecutor: centro del disco, suelo bajo el disco, mirando en horizontal a dke.osl.ax2 / forzar: /function dke:force/obsidian_disk
scoreboard players set $ls dke.osl 200
scoreboard players set $12 dke.osl 12
scoreboard players set $2 dke.osl 2
scoreboard players operation $m12 dke.osl = $t dke.osl
scoreboard players operation $m12 dke.osl %= $12 dke.osl
scoreboard players set $cx dke.osl 0
scoreboard players operation $m dke.osl = $t dke.osl
scoreboard players operation $m dke.osl %= $4 dke.osl
function dke:osl/ln_step
execute if score $cx dke.osl matches 1 run function dke:osl/cross
