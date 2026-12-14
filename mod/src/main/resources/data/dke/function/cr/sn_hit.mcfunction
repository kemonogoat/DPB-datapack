# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# DPB mod 1.0: impacto: explosion sonora grande del mod (sonicburst 1.8) / ejecutor: jugador / forzar: /function dke:force/crystal_raid_mob_v {v:4}
# Ultimate v221: destello cian del mod; ejecutor: jugador / forzar: Crystal Raid o Chimera
# ejecutor: jugador alcanzado por un fragmento sonoro, en su posicion. Sin daño directo: acumula; 3 impactos => 10 de daño que ignora armadura + nausea 15 s
function dke:dv/c {c:"sonicburst ~ ~1 ~ 1.8"}
scoreboard players add @s dke.csn 1
scoreboard players set @s dke.cst 40
execute unless score @s dke.csl = $hu dke.cr run function dke:cr/sn_snd
execute if score @s dke.csn matches 3.. run function dke:cr/sn_dmg
