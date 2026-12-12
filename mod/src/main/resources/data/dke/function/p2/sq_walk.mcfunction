# Ultimate v199: elige el candidato numero $sqk (mismo orden y condiciones que p2/sq_cnt) y lo deja en $pk / ejecutor: global / forzar: automatico (p2/sq_pick)
scoreboard players set $pk dke.sq 0
execute if score $sqk dke.sq matches 1.. if score $p2grid dke.compat matches 1 unless score $ugd dke.sq matches 1 unless score $sqx dke.sq matches 1 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 1
execute if score $sqk dke.sq matches 1.. if score $p2ebl dke.compat matches 1 unless score $uebl dke.sq matches 1 unless score $sqx dke.sq matches 2 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 2
execute if score $sqk dke.sq matches 1.. if score $p2gs dke.compat matches 1 unless score $ugs dke.sq matches 1 unless score $sqx dke.sq matches 3 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 3
execute if score $sqk dke.sq matches 1.. if score $p2vrt dke.compat matches 1 unless score $uvrt dke.sq matches 1 unless score $sqx dke.sq matches 4 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 4
execute if score $sqk dke.sq matches 1.. if score $p2vrt dke.compat matches 1 unless score $uvrh dke.sq matches 1 unless score $sqx dke.sq matches 5 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 5
execute if score $sqk dke.sq matches 1.. if score $p2laser dke.compat matches 1 unless score $ulzr dke.sq matches 1 unless score $sqx dke.sq matches 6 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 6
execute if score $sqk dke.sq matches 1.. if score $p2dive dke.compat matches 1 unless score $udv dke.sq matches 1 unless score $sqx dke.sq matches 8 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 8
execute if score $sqk dke.sq matches 1.. if score $p2tdv dke.compat matches 1 unless score $utd dke.sq matches 1 unless score $sqx dke.sq matches 9 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 9
execute if score $sqk dke.sq matches 1.. if score $p2chg dke.compat matches 1 unless score $ucg dke.sq matches 1 unless score $sqx dke.sq matches 10 if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3},limit=1] run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 10
execute if score $sqk dke.sq matches 1.. if score $p2rpr dke.compat matches 1 unless score $urp dke.sq matches 1 unless score $sqx dke.sq matches 11 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 11
execute if score $sqk dke.sq matches 1.. if score $p2trn dke.compat matches 1 unless score $utn dke.sq matches 1 unless score $sqx dke.sq matches 12 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 12
execute if score $sqk dke.sq matches 1.. if score $p2tt dke.compat matches 1 unless score $utt dke.sq matches 1 unless score $sqx dke.sq matches 13 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 13
execute if score $sqk dke.sq matches 1.. if score $p2gm dke.compat matches 1 unless score $ugm dke.sq matches 1 unless score $sqx dke.sq matches 14 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 14
execute if score $sqk dke.sq matches 1.. if score $p2fi dke.compat matches 1 unless score $ufi dke.sq matches 1 unless score $sqx dke.sq matches 15 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 15
execute if score $sqk dke.sq matches 1.. if score $p2ev dke.compat matches 1 unless score $uev dke.sq matches 1 unless score $sqx dke.sq matches 16 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 16
execute if score $sqk dke.sq matches 1.. if score $p2bil dke.compat matches 1 unless score $ubi dke.sq matches 1 unless score $sqx dke.sq matches 18 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 18
execute if score $sqk dke.sq matches 1.. if score $p2tri dke.compat matches 1 unless score $utr dke.sq matches 1 unless score $sqx dke.sq matches 19 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 19
execute if score $sqk dke.sq matches 1.. if score $p2fs dke.compat matches 1 unless score $ufs dke.sq matches 1 unless score $sqx dke.sq matches 20 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 20
execute if score $sqk dke.sq matches 1.. if score $p2stw dke.compat matches 1 unless score $ustw dke.sq matches 1 unless score $sqx dke.sq matches 21 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 21
execute if score $sqk dke.sq matches 1.. if score $p2fvh dke.compat matches 1 unless score $ufvh dke.sq matches 1 unless score $sqx dke.sq matches 22 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 22
execute if score $sqk dke.sq matches 1.. if score $p2sk dke.compat matches 1 unless score $usk dke.sq matches 1 unless score $sqx dke.sq matches 23 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 23
execute if score $sqk dke.sq matches 1.. unless score $ufd dke.sq matches 1 unless score $sqx dke.sq matches 24 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 24
execute if score $sqk dke.sq matches 1.. if score $p2fi dke.compat matches 1 unless score $uff dke.sq matches 1 unless score $sqx dke.sq matches 25 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 25
execute if score $sqk dke.sq matches 1.. if score $p2fvv dke.compat matches 1 unless score $ufvv dke.sq matches 1 unless score $sqx dke.sq matches 26 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 26
execute if score $sqk dke.sq matches 1.. if score $p2ui dke.compat matches 1 unless score $uui dke.sq matches 1 unless score $sqx dke.sq matches 27 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 27
execute if score $sqk dke.sq matches 1.. if score $p2mb dke.compat matches 1 unless score $umb dke.sq matches 1 unless score $sqx dke.sq matches 28 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 28
execute if score $sqk dke.sq matches 1.. if score $p2ra dke.compat matches 1 unless score $ura dke.sq matches 1 unless score $sqx dke.sq matches 29 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 29
execute if score $sqk dke.sq matches 1.. if score $p2fbl dke.compat matches 1 unless score $ufbl dke.sq matches 1 unless score $sqx dke.sq matches 30 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 30
execute if score $sqk dke.sq matches 1.. if score $p2sd dke.compat matches 1 unless score $usdr dke.sq matches 1 unless score $sqx dke.sq matches 31 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 31
# Ultimate v200: FURIOUS DRILL (id 32) / forzar: /function dke:force/furious_drill
execute if score $sqk dke.sq matches 1.. if score $p2fdr dke.compat matches 1 unless score $ufdr dke.sq matches 1 unless score $sqx dke.sq matches 32 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 32
# Ultimate v202: OBSIDIAN DISK (id 33, interruptor $p2osl dke.compat, usado $uosl dke.sq) / ejecutor: global / forzar: /function dke:force/obsidian_disk
execute if score $sqk dke.sq matches 1.. if score $p2osl dke.compat matches 1 unless score $uosl dke.sq matches 1 unless score $sqx dke.sq matches 33 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 33
# Ultimate v207: FURIOUS DISK (id 34, interruptor $p2fdk dke.compat, usado $ufdk dke.sq) / ejecutor: global / forzar: /function dke:force/furious_disk
execute if score $sqk dke.sq matches 1.. if score $p2fdk dke.compat matches 1 unless score $ufdk dke.sq matches 1 unless score $sqx dke.sq matches 34 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 34
# Ultimate v211: EYE DASH (id 35, interruptor $p2edh dke.compat, usado $uedh dke.sq) / ejecutor: global / forzar: /function dke:force/eye_dash
execute if score $sqk dke.sq matches 1.. if score $p2edh dke.compat matches 1 unless score $uedh dke.sq matches 1 unless score $sqx dke.sq matches 35 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 35
# Ultimate v216: FURIOUS EYE DASH (id 36, interruptor $p2fedh dke.compat, usado $ufedh dke.sq) / ejecutor: global / forzar: /function dke:force/furious_eye_dash
execute if score $sqk dke.sq matches 1.. if score $p2fedh dke.compat matches 1 unless score $ufedh dke.sq matches 1 unless score $sqx dke.sq matches 36 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 36
# DPB mod 1.0: ENDERBITE (id 37, interruptor $p2ebt dke.compat, usado $uebt dke.sq; lo hace el mod, el dragon lleva tag dke.ebt mientras dura) / ejecutor: global / forzar: /function dke:force/enderbite
execute if score $sqk dke.sq matches 1.. if score $p2ebt dke.compat matches 1 unless score $uebt dke.sq matches 1 unless score $sqx dke.sq matches 37 run scoreboard players remove $sqk dke.sq 1
# DPB mod 1.0.16: MEGADIVE (id 38, interruptor $p2mgd dke.compat, usado $umgd dke.sq; lo hace el mod, el dragon lleva tag dke.mgd mientras dura) / ejecutor: global / forzar: /function dke:force/megadive
execute if score $sqk dke.sq matches 1.. if score $p2mgd dke.compat matches 1 unless score $umgd dke.sq matches 1 unless score $sqx dke.sq matches 38 run scoreboard players remove $sqk dke.sq 1
execute if score $sqk dke.sq matches 0 if score $pk dke.sq matches 0 run scoreboard players set $pk dke.sq 37
