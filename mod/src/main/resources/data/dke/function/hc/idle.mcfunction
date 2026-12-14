# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# $hci = 1 si ningun ataque de la cadena sigue activo
scoreboard players set $hci dke.hc 1
execute if score $act dke.ebl matches 1 run scoreboard players set $hci dke.hc 0
execute if score $act dke.ui matches 1 run scoreboard players set $hci dke.hc 0
execute if score $act dke.lzr matches 1 run scoreboard players set $hci dke.hc 0
execute if score $act dke.vrt matches 1 run scoreboard players set $hci dke.hc 0
execute if score $fa dke.fi matches 1.. run scoreboard players set $hci dke.hc 0
execute if score $fsa dke.fs matches 1.. run scoreboard players set $hci dke.hc 0
execute if score $dgt dke.dg matches 1.. run scoreboard players set $hci dke.hc 0
execute if score $ska dke.sk matches 1.. run scoreboard players set $hci dke.hc 0
