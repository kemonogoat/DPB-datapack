# DPB mod 1.0.69: parte de FURIOUS DIVE (Prime)
# ejecutor: brazo (marker en el CENTRO), cada tick (desde p2/sched, aunque FURIOUS DIVE ya haya terminado). Gira -1 grado/tick como los brazos de EVOLVED VORTEX. v343: el beacon se aleja 223 ticks (0,45 b/tick) y VUELVE al centro otros 223 ticks (en espiral) y al llegar EXPLOTA de nuevo (fd_rboom). El viaje de vuelta ya no cuenta como ataque en curso.
scoreboard players set $45 dke.ev 45
scoreboard players set $446 dke.ev 446
tp @s ~ ~ ~ ~-1 ~
scoreboard players add @s dke.hzang 1
scoreboard players operation $mid dke.ev = @s dke.evid
execute if score @s dke.hzang matches 446.. run return run function dke:p2/fd_rboom
scoreboard players operation $q dke.ev = @s dke.hzang
execute if score @s dke.hzang matches 224.. run scoreboard players operation $q dke.ev = $446 dke.ev
execute if score @s dke.hzang matches 224.. run scoreboard players operation $q dke.ev -= @s dke.hzang
scoreboard players operation $q dke.ev *= $45 dke.ev
scoreboard players operation $f dke.ev = $q dke.ev
scoreboard players operation $q dke.ev /= $100 dke.ev
scoreboard players operation $f dke.ev %= $100 dke.ev
scoreboard players operation $f dke.ev /= $10 dke.ev
scoreboard players set $has dke.ev 0
execute as @e[type=minecraft:item_display,tag=dke.fdb] if score @s dke.evid = $mid dke.ev run function dke:p2/fd_bk
execute if score $has dke.ev matches 0 run return run kill @s
