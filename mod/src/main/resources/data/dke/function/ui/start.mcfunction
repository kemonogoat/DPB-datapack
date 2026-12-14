# DPB mod 1.0.69: ATAQUE UGLY IMPACT | Prime (fase 3) | id 27
# DPB mod 1.0.69: ATAQUE que hace: 3 veces: area de radio 10 en un jugador y 2 s despues 2 espadas se cruzan en X con onda (Java UglyBlades) / ejecutor: dragon / forzar: /dpb attack ugly_impact
# UGLY IMPACT (v361). Ejecutor: dragon, en su posicion. Forzar: /function dke:force/ugly_impact
# 3 repeticiones: aparece un area (radio 10) en la posicion de un jugador, 2 s despues 2 espadas de ender blade se cruzan (X) en el centro.
# Las espadas (hitbox pequena) hacen 30 de dano player_attack; quien este dentro del area al impactar recibe nauseas y debilidad 10 s (sin dano).
execute if score $act dke.ui matches 1 run return 0
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return 0
scoreboard players set #360 dke.ui 360
scoreboard players set #4 dke.ui 4
# Ultimate v126: constantes del giro de las espadas. Forzar: /function dke:force/ugly_impact
scoreboard players set #2 dke.ui 2
scoreboard players set #6 dke.ui 6
tag @s add trueEnding_inattack
tag @s add dke.ui.mark
scoreboard players set $act dke.ui 1
scoreboard players set $n dke.ui 0
function dke:ui/rep
