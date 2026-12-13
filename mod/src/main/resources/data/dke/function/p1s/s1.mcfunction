# Etapa 1: los cristales atacan (ataques de torre de f1/run con el doble de espera). Paridad para que la recarga de las habilidades propias corra a mitad de velocidad
execute store result score $p1g dke.compat run time query gametime
scoreboard players operation $p1h dke.compat = $p1g dke.compat
scoreboard players operation $p1h dke.compat %= $2 dke.compat
function dke:raid/tick
# DPB mod 1.0.20: sin cristales en Set of Fools: se pasa al ojo del centro al ganar la raid ($rd 2: murio el wither de la oleada 7) / ejecutor: dragon / forzar: function dke:force/raid_skip
# DPB mod 1.0.47: espera a que las llamaradas del final lleguen al centro ($rfx 2, Java RaidChest.finale), como mucho 200 ticks / ejecutor: dragon / forzar: function dke:force/raid_skip
execute if score $rd dke.raid matches 2 run scoreboard players add $rft dke.raid 1
execute if score $rd dke.raid matches 2 if score $rfx dke.raid matches 2 run return run function dke:p1s/to_s2
execute if score $rd dke.raid matches 2 if score $rft dke.raid matches 200.. run function dke:p1s/to_s2
