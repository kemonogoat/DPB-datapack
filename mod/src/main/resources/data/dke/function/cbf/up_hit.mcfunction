# Ultimate v220: el fireshot vertical golpea: dano y destello / ejecutor: item_display dke.cbf.up / forzar: /function dke:force/chimera_fire
execute positioned ~ ~-0.9 ~ as @a[gamemode=!spectator,distance=..1.3] run function dke:cbf/hit
function dke:cbf/vfx {c:"flash ~ ~ ~ ffa030 3 8"}
kill @s
