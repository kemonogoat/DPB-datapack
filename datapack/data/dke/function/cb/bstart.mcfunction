# ejecutor: Chimera o clon. Entrada: $bv variante (crv: 0 fuego, 1 hielo, 3 blast, 4 sonic, 6 fang, 8 necro, 9 spark, 10 mine), $bs tick inicial (salta la carga), $bn parametro, $bg grupo de minas, $gl glow
scoreboard players operation @s dke.cbv = $bv dke.cb
scoreboard players operation @s dke.cbw = $bs dke.cb
scoreboard players operation @s dke.cbn = $bn dke.cb
scoreboard players operation @s dke.cbg = $bg dke.cb
scoreboard players operation @s dke.crv = $bv dke.cb
scoreboard players operation @s dke.crp = $tp dke.cb
scoreboard players set @s dke.cba 1
execute if score $gl dke.cb matches 1 run data modify entity @s Glowing set value 1b
execute if score $gl dke.cb matches 1 if score @s dke.cbv matches 0 run team join dke_cr_fire @s
execute if score $gl dke.cb matches 1 if score @s dke.cbv matches 1 run team join dke_cr_ice @s
execute if score $gl dke.cb matches 1 if score @s dke.cbv matches 3 run team join dke_cr_blast @s
execute if score $gl dke.cb matches 1 if score @s dke.cbv matches 4 run team join dke_cr_sonic @s
execute if score $gl dke.cb matches 1 if score @s dke.cbv matches 6 run team join dke_cr_bfang @s
execute if score $gl dke.cb matches 1 if score @s dke.cbv matches 8 run team join dke_cr_necro @s
execute if score $gl dke.cb matches 1 if score @s dke.cbv matches 9 run team join dke_cr_spark @s
execute if score $gl dke.cb matches 1 if score @s dke.cbv matches 10 run team join dke_cr_mine @s
