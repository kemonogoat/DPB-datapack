# DPB mod 1.0.69: parte de GHASTMINE (Prime)
# laser del raycast de TRUE ENDING (misma forma que true_ending:boss/laser/raycast) pero el dano solo afecta a jugadores.
# DPB mod 1.0.8: sin particulas: el raycast solo hace el dano y deja el final (marcador dke.gm.end) para el laser violeta del
# mod (gm/emit, mismo laser que el DEATHSTRIKE, con impacto pixelado y sin marca en el suelo). Ejecutor: ghast. Forzar: /function dke:force/ghastmine
# DPB mod 1.0.17: si el laser lleva mas de 3 ticks fuera de la isla ($o) ya no hace dano: el mod lo esta desvaneciendo
scoreboard players add $n dke.gm 1
execute if score $o dke.gm matches ..3 positioned ~ ~-1 ~ as @a[gamemode=!spectator,distance=..1.5] at @s run function dke:gm/hit
execute unless block ~ ~ ~ #true_ending:air run summon minecraft:marker ~ ~ ~ {Tags:["dke.gm.end","dke.gm.hit"]}
execute unless block ~ ~ ~ #true_ending:air run return run function dke:gm/impact
execute if score $n dke.gm matches 128.. run return run summon minecraft:marker ~ ~ ~ {Tags:["dke.gm.end"]}
execute positioned ^ ^ ^1 run function dke:gm/ray
