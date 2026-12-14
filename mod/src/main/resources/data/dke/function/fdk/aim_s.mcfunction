# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207: calcula la punta del disco $(i) ($v$(i) + $(d), modulo 3) y pone ahi su marcador dke.fdk.$(tg)$(i) (fdk/aim) / ejecutor: global / forzar: /function dke:force/furious_disk
$scoreboard players operation $nv dke.fdk = $v$(i) dke.fdk
$scoreboard players add $nv dke.fdk $(d)
scoreboard players operation $nv dke.fdk %= $3 dke.fdk
execute store result storage dke:fdk a.v int 1 run scoreboard players get $nv dke.fdk
$data modify storage dke:fdk a.i set value $(i)
$data modify storage dke:fdk a.tg set value "$(tg)"
function dke:fdk/aim with storage dke:fdk a
