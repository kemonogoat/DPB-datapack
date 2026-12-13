# Ultimate v220: un jugador toca la vara clavada: explosion de creeper (vanilla, sin romper bloques) + efecto / ejecutor: item_display dke.cbf.st / forzar: /function dke:force/chimera_fire
summon minecraft:creeper ~ ~ ~ {Fuse:0s,ignited:1b,NoAI:1b,Silent:1b,Invulnerable:1b,Tags:["dke.cbf.e","dke.cbf.cr"]}
function dke:cbf/vfx {c:"burst ~ ~ ~ ff7a1a 3.5"}
kill @s
