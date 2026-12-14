# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.34: la columna se dibuja con lines flare (fc_new); aqui solo el dano. Antes: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v216: FURIOUS EYE DASH: columna de fuego de 24 bloques: llamas y humo subiendo; quien este dentro recibe el dano del disparo de fuego (edh/fc_hit) / ejecutor: marcador dke.edh.fc / forzar: /function dke:force/furious_eye_dash
scoreboard players remove @s dke.edht 1
execute positioned ~-0.8 ~ ~-0.8 as @a[gamemode=!spectator,dx=0.6,dy=8,dz=0.6,scores={dke.edhc=..0}] at @s run function dke:edh/fc_hit
execute if score @s dke.edht matches ..0 run kill @s
