# Ultimate v203: la linea sigue el suelo y llega hasta la pared de la otra torre (osl/ln_next) / ejecutor: suelo bajo el disco / forzar: /function dke:force/obsidian_slash
# Ultimate v202: recorre la linea del disco a la torre siguiente (paso de 1 bloque, maximo 200): la dibuja cada 4 ticks y desde t20 mira si la cruza un jugador ($cx) / ejecutor: centro del disco, suelo bajo el disco, mirando en horizontal a dke.osl.ax2 / forzar: /function dke:force/obsidian_slash
scoreboard players set $ls dke.osl 200
scoreboard players set $cx dke.osl 0
scoreboard players operation $m dke.osl = $t dke.osl
scoreboard players operation $m dke.osl %= $4 dke.osl
function dke:osl/ln_step
execute if score $cx dke.osl matches 1 run function dke:osl/cross
