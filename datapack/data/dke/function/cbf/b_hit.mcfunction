# Ultimate v220: la vara gigante golpea a un jugador: el doble de dano (cbf/bhit) y estalla (efecto) / ejecutor: item_display dke.cbf.bp / forzar: /function dke:force/chimera_fire
execute at @s positioned ~ ~-0.9 ~ as @a[gamemode=!spectator,distance=..2.4] run function dke:cbf/bhit
execute at @s run function dke:cbf/vfx {c:"burst ~ ~ ~ ffa020 2.5"}
kill @s
