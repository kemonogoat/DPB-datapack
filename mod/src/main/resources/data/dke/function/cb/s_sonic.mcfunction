function dke:cb/body
execute unless entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] run return 0
# ejecutor: breeze. Escopeta de 8 fragmentos: el 1.o directo, los otros 7 con desvio aleatorio (yaw y pitch +-17 grados => <= 24 grados combinados; el maximo pedido es 25). $hk = sonido de impacto (1..3), $cu = id del disparo
# v61: particula de sonic boom justo delante, donde sostiene el sculk
execute facing entity @p[gamemode=!spectator] eyes positioned ~ ~1 ~ positioned ^ ^ ^1.2 run particle minecraft:sonic_boom ~ ~ ~ 0 0 0 0 1 force @a[distance=..64]
scoreboard players add $cu dke.cr 1
scoreboard players set $sp dke.cr 0
function dke:cb/sn_mk
scoreboard players set $sp dke.cr 1
function dke:cb/sn_mk
function dke:cb/sn_mk
function dke:cb/sn_mk
function dke:cb/sn_mk
function dke:cb/sn_mk
function dke:cb/sn_mk
function dke:cb/sn_mk
scoreboard players set $sp dke.cr 0
kill @e[type=minecraft:marker,tag=dke.cr.t]
