# DPB mod 1.0.69: parte de FURIOUS BLAST (Prime)
# Ultimate v131: bloque de grieta (anillo 1) con magic fire encima: obsidiana + fuego + marcador dke.fbl.b con tag dke.fbl.f. Ejecutor: centro del bloque (fbl/sh_*). Forzar: /function dke:force/furious_blast
function dke:fbl/blk_1
execute if block ~ ~1 ~ minecraft:air run setblock ~ ~1 ~ illagerinvasion:magic_fire
tag @e[type=minecraft:marker,tag=dke.fbl.b,distance=..0.1] add dke.fbl.f
