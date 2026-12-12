# entrada $q, salida $sr = raiz entera aproximada (Newton, 6 iteraciones desde $sg)
scoreboard players operation $sr dke.cb = $sg dke.cb
execute if score $sr dke.cb matches ..0 run scoreboard players set $sr dke.cb 1
scoreboard players operation $sd dke.cb = $q dke.cb
scoreboard players operation $sd dke.cb /= $sr dke.cb
scoreboard players operation $sr dke.cb += $sd dke.cb
scoreboard players operation $sr dke.cb /= $c2 dke.cb
execute if score $sr dke.cb matches ..0 run scoreboard players set $sr dke.cb 1
scoreboard players operation $sd dke.cb = $q dke.cb
scoreboard players operation $sd dke.cb /= $sr dke.cb
scoreboard players operation $sr dke.cb += $sd dke.cb
scoreboard players operation $sr dke.cb /= $c2 dke.cb
execute if score $sr dke.cb matches ..0 run scoreboard players set $sr dke.cb 1
scoreboard players operation $sd dke.cb = $q dke.cb
scoreboard players operation $sd dke.cb /= $sr dke.cb
scoreboard players operation $sr dke.cb += $sd dke.cb
scoreboard players operation $sr dke.cb /= $c2 dke.cb
execute if score $sr dke.cb matches ..0 run scoreboard players set $sr dke.cb 1
scoreboard players operation $sd dke.cb = $q dke.cb
scoreboard players operation $sd dke.cb /= $sr dke.cb
scoreboard players operation $sr dke.cb += $sd dke.cb
scoreboard players operation $sr dke.cb /= $c2 dke.cb
execute if score $sr dke.cb matches ..0 run scoreboard players set $sr dke.cb 1
scoreboard players operation $sd dke.cb = $q dke.cb
scoreboard players operation $sd dke.cb /= $sr dke.cb
scoreboard players operation $sr dke.cb += $sd dke.cb
scoreboard players operation $sr dke.cb /= $c2 dke.cb
execute if score $sr dke.cb matches ..0 run scoreboard players set $sr dke.cb 1
scoreboard players operation $sd dke.cb = $q dke.cb
scoreboard players operation $sd dke.cb /= $sr dke.cb
scoreboard players operation $sr dke.cb += $sd dke.cb
scoreboard players operation $sr dke.cb /= $c2 dke.cb
