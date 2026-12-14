# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# DPB mod 1.0: disparo: estrella cian + ondas + rayitas grandes del mod (sonicburst 1.2) / ejecutor: breeze SONIC / forzar: /function dke:force/crystal_raid_mob_v {v:4}
# Ultimate v221: destello y chispas cian del mod en la boca; ejecutor: breeze SONIC / forzar: Crystal Raid o Chimera
# ejecutor: breeze. Escopeta de 8 fragmentos: el 1.o directo, los otros 7 con desvio aleatorio (yaw y pitch +-17 grados => <= 24 grados combinados; el maximo pedido es 25). $hk = sonido de impacto (1..3), $cu = id del disparo
execute unless entity @p[gamemode=!spectator,distance=..48] run return 0
# v61: particula de sonic boom justo delante, donde sostiene el sculk
execute facing entity @p[gamemode=!spectator] eyes positioned ~ ~1 ~ positioned ^ ^ ^1.2 run function dke:dv/c {c:"sonicburst ~ ~ ~ 1.2"}
scoreboard players add $cu dke.cr 1
scoreboard players set $sp dke.cr 0
function dke:cr/sn_mk
scoreboard players set $sp dke.cr 1
function dke:cr/sn_mk
function dke:cr/sn_mk
function dke:cr/sn_mk
function dke:cr/sn_mk
function dke:cr/sn_mk
function dke:cr/sn_mk
function dke:cr/sn_mk
scoreboard players set $sp dke.cr 0
