# ender_attacks:trilinear/ball/col_t3_t5 (GENERADO) colision t3 vs t5 (xyz); R = 3.5 bloques
scoreboard players operation #cx ender_tri = #t3x ender_tri
scoreboard players operation #cx ender_tri -= #t5x ender_tri
scoreboard players operation #ax ender_tri = #cx ender_tri
execute if score #ax ender_tri matches ..-1 run scoreboard players operation #ax ender_tri *= #m1 ender_tri
scoreboard players operation #cy ender_tri = #t3y ender_tri
scoreboard players operation #cy ender_tri -= #t5y ender_tri
scoreboard players operation #ay ender_tri = #cy ender_tri
execute if score #ay ender_tri matches ..-1 run scoreboard players operation #ay ender_tri *= #m1 ender_tri
scoreboard players operation #cz ender_tri = #t3z ender_tri
scoreboard players operation #cz ender_tri -= #t5z ender_tri
scoreboard players operation #az ender_tri = #cz ender_tri
execute if score #az ender_tri matches ..-1 run scoreboard players operation #az ender_tri *= #m1 ender_tri
execute unless score #ax ender_tri matches ..349 run return 0
execute unless score #ay ender_tri matches ..349 run return 0
execute unless score #az ender_tri matches ..349 run return 0
scoreboard players operation #tx ender_tri = #t3dx ender_tri
scoreboard players operation #tx ender_tri -= #t5dx ender_tri
scoreboard players operation #tx ender_tri *= #cx ender_tri
scoreboard players operation #ty ender_tri = #t3dy ender_tri
scoreboard players operation #ty ender_tri -= #t5dy ender_tri
scoreboard players operation #ty ender_tri *= #cy ender_tri
scoreboard players operation #tz ender_tri = #t3dz ender_tri
scoreboard players operation #tz ender_tri -= #t5dz ender_tri
scoreboard players operation #tz ender_tri *= #cz ender_tri
scoreboard players set #done ender_tri 0
execute if score #ax ender_tri >= #ay ender_tri if score #ax ender_tri >= #az ender_tri if score #done ender_tri matches 0 if score #tx ender_tri matches ..-1 run scoreboard players operation #sw ender_tri = #t3dx ender_tri
execute if score #ax ender_tri >= #ay ender_tri if score #ax ender_tri >= #az ender_tri if score #done ender_tri matches 0 if score #tx ender_tri matches ..-1 run scoreboard players operation #t3dx ender_tri = #t5dx ender_tri
execute if score #ax ender_tri >= #ay ender_tri if score #ax ender_tri >= #az ender_tri if score #done ender_tri matches 0 if score #tx ender_tri matches ..-1 run scoreboard players operation #t5dx ender_tri = #sw ender_tri
execute if score #ax ender_tri >= #ay ender_tri if score #ax ender_tri >= #az ender_tri if score #done ender_tri matches 0 if score #tx ender_tri matches ..-1 run scoreboard players set #t3b ender_tri 2
execute if score #ax ender_tri >= #ay ender_tri if score #ax ender_tri >= #az ender_tri if score #done ender_tri matches 0 if score #tx ender_tri matches ..-1 run scoreboard players set #t5b ender_tri 2
execute if score #ax ender_tri >= #ay ender_tri if score #ax ender_tri >= #az ender_tri if score #done ender_tri matches 0 if score #tx ender_tri matches ..-1 run scoreboard players set #done ender_tri 1
execute if score #ay ender_tri > #ax ender_tri if score #ay ender_tri >= #az ender_tri if score #done ender_tri matches 0 if score #ty ender_tri matches ..-1 run scoreboard players operation #sw ender_tri = #t3dy ender_tri
execute if score #ay ender_tri > #ax ender_tri if score #ay ender_tri >= #az ender_tri if score #done ender_tri matches 0 if score #ty ender_tri matches ..-1 run scoreboard players operation #t3dy ender_tri = #t5dy ender_tri
execute if score #ay ender_tri > #ax ender_tri if score #ay ender_tri >= #az ender_tri if score #done ender_tri matches 0 if score #ty ender_tri matches ..-1 run scoreboard players operation #t5dy ender_tri = #sw ender_tri
execute if score #ay ender_tri > #ax ender_tri if score #ay ender_tri >= #az ender_tri if score #done ender_tri matches 0 if score #ty ender_tri matches ..-1 run scoreboard players set #t3b ender_tri 2
execute if score #ay ender_tri > #ax ender_tri if score #ay ender_tri >= #az ender_tri if score #done ender_tri matches 0 if score #ty ender_tri matches ..-1 run scoreboard players set #t5b ender_tri 2
execute if score #ay ender_tri > #ax ender_tri if score #ay ender_tri >= #az ender_tri if score #done ender_tri matches 0 if score #ty ender_tri matches ..-1 run scoreboard players set #done ender_tri 1
execute if score #az ender_tri > #ax ender_tri if score #az ender_tri > #ay ender_tri if score #done ender_tri matches 0 if score #tz ender_tri matches ..-1 run scoreboard players operation #sw ender_tri = #t3dz ender_tri
execute if score #az ender_tri > #ax ender_tri if score #az ender_tri > #ay ender_tri if score #done ender_tri matches 0 if score #tz ender_tri matches ..-1 run scoreboard players operation #t3dz ender_tri = #t5dz ender_tri
execute if score #az ender_tri > #ax ender_tri if score #az ender_tri > #ay ender_tri if score #done ender_tri matches 0 if score #tz ender_tri matches ..-1 run scoreboard players operation #t5dz ender_tri = #sw ender_tri
execute if score #az ender_tri > #ax ender_tri if score #az ender_tri > #ay ender_tri if score #done ender_tri matches 0 if score #tz ender_tri matches ..-1 run scoreboard players set #t3b ender_tri 2
execute if score #az ender_tri > #ax ender_tri if score #az ender_tri > #ay ender_tri if score #done ender_tri matches 0 if score #tz ender_tri matches ..-1 run scoreboard players set #t5b ender_tri 2
execute if score #az ender_tri > #ax ender_tri if score #az ender_tri > #ay ender_tri if score #done ender_tri matches 0 if score #tz ender_tri matches ..-1 run scoreboard players set #done ender_tri 1
execute if score #done ender_tri matches 0 if score #tx ender_tri matches ..-1 run scoreboard players operation #sw ender_tri = #t3dx ender_tri
execute if score #done ender_tri matches 0 if score #tx ender_tri matches ..-1 run scoreboard players operation #t3dx ender_tri = #t5dx ender_tri
execute if score #done ender_tri matches 0 if score #tx ender_tri matches ..-1 run scoreboard players operation #t5dx ender_tri = #sw ender_tri
execute if score #done ender_tri matches 0 if score #tx ender_tri matches ..-1 run scoreboard players set #t3b ender_tri 2
execute if score #done ender_tri matches 0 if score #tx ender_tri matches ..-1 run scoreboard players set #t5b ender_tri 2
execute if score #done ender_tri matches 0 if score #tx ender_tri matches ..-1 run scoreboard players set #done ender_tri 1
execute if score #done ender_tri matches 0 if score #ty ender_tri matches ..-1 run scoreboard players operation #sw ender_tri = #t3dy ender_tri
execute if score #done ender_tri matches 0 if score #ty ender_tri matches ..-1 run scoreboard players operation #t3dy ender_tri = #t5dy ender_tri
execute if score #done ender_tri matches 0 if score #ty ender_tri matches ..-1 run scoreboard players operation #t5dy ender_tri = #sw ender_tri
execute if score #done ender_tri matches 0 if score #ty ender_tri matches ..-1 run scoreboard players set #t3b ender_tri 2
execute if score #done ender_tri matches 0 if score #ty ender_tri matches ..-1 run scoreboard players set #t5b ender_tri 2
execute if score #done ender_tri matches 0 if score #ty ender_tri matches ..-1 run scoreboard players set #done ender_tri 1
execute if score #done ender_tri matches 0 if score #tz ender_tri matches ..-1 run scoreboard players operation #sw ender_tri = #t3dz ender_tri
execute if score #done ender_tri matches 0 if score #tz ender_tri matches ..-1 run scoreboard players operation #t3dz ender_tri = #t5dz ender_tri
execute if score #done ender_tri matches 0 if score #tz ender_tri matches ..-1 run scoreboard players operation #t5dz ender_tri = #sw ender_tri
execute if score #done ender_tri matches 0 if score #tz ender_tri matches ..-1 run scoreboard players set #t3b ender_tri 2
execute if score #done ender_tri matches 0 if score #tz ender_tri matches ..-1 run scoreboard players set #t5b ender_tri 2
execute if score #done ender_tri matches 0 if score #tz ender_tri matches ..-1 run scoreboard players set #done ender_tri 1
scoreboard players set #flx ender_tri 0
scoreboard players set #fly ender_tri 0
scoreboard players set #flz ender_tri 0
execute if score #ax ender_tri >= #ay ender_tri if score #ax ender_tri >= #az ender_tri if score #done ender_tri matches 0 if score #t3dx ender_tri = #t5dx ender_tri run scoreboard players set #flx ender_tri 1
execute if score #ay ender_tri > #ax ender_tri if score #ay ender_tri >= #az ender_tri if score #done ender_tri matches 0 if score #t3dy ender_tri = #t5dy ender_tri run scoreboard players set #fly ender_tri 1
execute if score #az ender_tri > #ax ender_tri if score #az ender_tri > #ay ender_tri if score #done ender_tri matches 0 if score #t3dz ender_tri = #t5dz ender_tri run scoreboard players set #flz ender_tri 1
execute if score #flx ender_tri matches 1 run scoreboard players operation #t3dx ender_tri *= #m1 ender_tri
execute if score #flx ender_tri matches 1 run scoreboard players set #t3b ender_tri 2
execute if score #flx ender_tri matches 1 run scoreboard players set #t5b ender_tri 2
execute if score #fly ender_tri matches 1 run scoreboard players operation #t3dy ender_tri *= #m1 ender_tri
execute if score #fly ender_tri matches 1 run scoreboard players set #t3b ender_tri 2
execute if score #fly ender_tri matches 1 run scoreboard players set #t5b ender_tri 2
execute if score #flz ender_tri matches 1 run scoreboard players operation #t3dz ender_tri *= #m1 ender_tri
execute if score #flz ender_tri matches 1 run scoreboard players set #t3b ender_tri 2
execute if score #flz ender_tri matches 1 run scoreboard players set #t5b ender_tri 2
