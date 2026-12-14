# DPB mod 1.0.69: ATAQUE FURIOUS FISSION | Prime (fase 3), FURIOUS | id 25
# DPB mod 1.0.69: ATAQUE que hace: 3 ENDER FISSION seguidas; la 3.a con cubo de 60x60x60, 10 s y 10 golden spears / ejecutor: dragon / forzar: /dpb attack furious_fission
# FURIOUS FISSION (v338). Ejecutor: dragon. 3 ENDER FISSION seguidos; la 3a con el doble de radio (cubo 60x60x60) y el doble de tiempo (10 s), con 10 golden spears que caen a la vez dentro del radio
execute if score $fa dke.fi matches 1.. run return 0
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return 0
scoreboard players set $ffn dke.fi 1
function dke:fi/start
execute unless score $fa dke.fi matches 1.. run scoreboard players set $ffn dke.fi 0
