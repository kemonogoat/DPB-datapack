# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.16: la rueda ya no desaparece ni se parte al golpear a alguien: sigue de largo (cada jugador, un golpe por segundo como mucho: dke.edhc). La furiosa conserva lo suyo (edh/f_hit) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
# Ultimate v216: la rueda furiosa (dke.edh.f) no se parte: llama a edh/f_hit / ejecutor: rueda dke.edh.w / forzar: /function dke:force/furious_eye_dash
# Ultimate v213: choca tambien con jugadores en creativo (se parte igual; el juego no les quita vida) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
# Ultimate v211: EYE DASH: choque con jugadores (radio desde el suelo bajo el centro: 3 / 2.4 / 1.1); dano 30 / 20 / 10 y la rueda se parte (split) / ejecutor: rueda dke.edh.w (en su posicion) / forzar: /function dke:force/eye_dash
execute if score @s dke.edhl matches 1 positioned ~ ~-3.1 ~ as @a[gamemode=!spectator,distance=..3,scores={dke.edhc=..0}] run function dke:edh/hit {d:30}
execute if score @s dke.edhl matches 2 positioned ~ ~-2.33 ~ as @a[gamemode=!spectator,distance=..2.4,scores={dke.edhc=..0}] run function dke:edh/hit {d:20}
execute if score @s dke.edhl matches 3 positioned ~ ~-0.78 ~ as @a[gamemode=!spectator,distance=..1.1,scores={dke.edhc=..0}] run function dke:edh/hit {d:10}
scoreboard players set @a[tag=dke.edh.ph] dke.edhc 20
execute if entity @a[tag=dke.edh.ph,limit=1] if entity @s[tag=dke.edh.f] run function dke:edh/f_hit
# DPB mod 1.0.34: la rueda normal tambien reacciona al chocar con un jugador (edh/n_hit) en vez de seguir hasta salirse / ejecutor: rueda / forzar: /dpbhook chest eye
execute if entity @a[tag=dke.edh.ph,limit=1] if entity @s[tag=!dke.edh.f] run function dke:edh/n_hit
tag @a remove dke.edh.ph
