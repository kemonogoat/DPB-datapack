# Ultimate v91: RAIN AMETHYST (id 29, dke:ra/*, interruptor $p2ra dke.compat, usado $ura dke.sq). Ejecutor: global. Forzar: automatico
# Ultimate v89: METEOR BURST (id 28, dke:mb/*, interruptor $p2mb dke.compat, usado $umb dke.sq). Ejecutor: global. Forzar: automatico
# reinicia el planificador de Prime (al entrar a la fase 3 y en load)
scoreboard players set $ds66 dke.sq 0
scoreboard players set $ds33 dke.sq 0
scoreboard players set $dsp dke.sq 0
scoreboard players set $gap dke.sq 80
scoreboard players set $pb dke.sq 0
scoreboard players set $ugd dke.sq 0
scoreboard players set $uebl dke.sq 0
scoreboard players set $ugs dke.sq 0
scoreboard players set $uvrt dke.sq 0
scoreboard players set $ulzr dke.sq 0
scoreboard players set $alts dke.sq 0
scoreboard players set $alebl dke.sq 0
scoreboard players set $algs dke.sq 0
scoreboard players set $alvrt dke.sq 0
scoreboard players set $allzr dke.sq 0
kill @e[type=minecraft:marker,tag=dke.ds.kj]
scoreboard players set $uvrh dke.sq 0
scoreboard players set $ugp dke.sq 0
scoreboard players set $udv dke.sq 0
scoreboard players set $algp dke.sq 0
scoreboard players set $ga dke.sq 0
scoreboard players set $usd dke.sq 0
scoreboard players set $utd dke.sq 0
scoreboard players set $urp dke.sq 0
scoreboard players set $alsd dke.sq 0
scoreboard players set $alrp dke.sq 0
scoreboard players set $altd dke.sq 0
scoreboard players set $sd dke.sq 0
scoreboard players set $rp dke.sq 0
kill @e[type=minecraft:marker,tag=dke.sdv.o]
kill @e[type=minecraft:item_display,tag=dke.sdv.mv]
kill @e[type=minecraft:marker,tag=dke.fdarm]
scoreboard players set $fdl dke.sq 0
kill @e[type=minecraft:item_display,tag=dke.fdb]
kill @e[type=minecraft:marker,tag=dke.rpr.lk]
kill @e[type=minecraft:marker,tag=dke.rpr.o]
tag @a remove dke.rpr.t
scoreboard players set $utn dke.sq 0
scoreboard players set $utt dke.sq 0
scoreboard players set $ugm dke.sq 0
scoreboard players set $ufi dke.sq 0
scoreboard players set $uev dke.sq 0
scoreboard players set $altn dke.sq 0
scoreboard players set $tn dke.sq 0
scoreboard players set $altt dke.sq 0
scoreboard players set $ta dke.tt 0
kill @e[type=minecraft:item_display,tag=dke.tt.t]
kill @e[type=minecraft:marker,tag=dke.tt]
tag @e[type=minecraft:ender_dragon,tag=dke.tt.mark] remove trueEnding_inattack
tag @e[type=minecraft:ender_dragon,tag=dke.tt.mark] remove dke.tt.mark
scoreboard players set $tz dke.sq 0
kill @e[type=minecraft:marker,tag=dke.trn.m]
kill @e[type=minecraft:marker,tag=dke.trn.lk]
kill @e[type=minecraft:marker,tag=dke.trn.o]
tag @a remove dke.trn.t
tag @a remove dke.trn.p
function tornado:stop
kill @e[type=minecraft:wind_charge,tag=dke.trn.wc]
kill @e[type=minecraft:marker,tag=dke.trn.wm]
scoreboard players set $twc dke.sq 0
scoreboard players set $gta dke.gm 0
tag @e[type=minecraft:ender_dragon,tag=dke.gm.mark] remove dke.gm.mark
kill @e[type=minecraft:ghast,tag=dke.gm]
function dke:fi/cancel
scoreboard players set $uff dke.sq 0
scoreboard players set $dgt dke.dg 0
scoreboard players set $dgc dke.dg 0
function dke:ev/end
scoreboard players set $ucr dke.sq 0
scoreboard players set $ubi dke.sq 0
scoreboard players set $ucg dke.sq 0
scoreboard players set $utr dke.sq 0
function dke:cr/reset
kill @e[type=minecraft:marker,tag=dke.chg.q]
function dke:grid/stop
# DPB mod 1.0.36: corta BILINEAR / TRILINEAR BOUNCING (Java) / ejecutor: el de siempre / forzar: /dpb stop
dpbhook bouncing stop
scoreboard players set $ufs dke.sq 0
function dke:fs/end
scoreboard players set $ustw dke.sq 0
scoreboard players set $ufvh dke.sq 0
scoreboard players set $ufvv dke.sq 0
scoreboard players set $uui dke.sq 0
scoreboard players set $ufbl dke.sq 0
scoreboard players set $usdr dke.sq 0
# Ultimate v200: FURIOUS DRILL / forzar: /function dke:force/furious_drill
scoreboard players set $ufdr dke.sq 0
# Ultimate v202: OBSIDIAN DISK (id 33, interruptor $p2osl dke.compat, usado $uosl dke.sq) / ejecutor: global / forzar: /function dke:force/obsidian_disk
scoreboard players set $uosl dke.sq 0
# Ultimate v207: FURIOUS DISK (id 34, interruptor $p2fdk dke.compat, usado $ufdk dke.sq) / ejecutor: global / forzar: /function dke:force/furious_disk
scoreboard players set $ufdk dke.sq 0
# Ultimate v211: EYE DASH (id 35, interruptor $p2edh dke.compat, usado $uedh dke.sq) / ejecutor: global / forzar: /function dke:force/eye_dash
scoreboard players set $uedh dke.sq 0
# Ultimate v216: FURIOUS EYE DASH (id 36, interruptor $p2fedh dke.compat, usado $ufedh dke.sq) / ejecutor: global / forzar: /function dke:force/furious_eye_dash
scoreboard players set $ufedh dke.sq 0
# DPB mod 1.0: ENDERBITE (id 37, interruptor $p2ebt dke.compat, usado $uebt dke.sq; lo hace el mod, el dragon lleva tag dke.ebt mientras dura) / ejecutor: global / forzar: /function dke:force/enderbite
scoreboard players set $uebt dke.sq 0
# DPB mod 1.0.16: MEGADIVE (id 38, interruptor $p2mgd dke.compat, usado $umgd dke.sq; lo hace el mod, el dragon lleva tag dke.mgd mientras dura) / ejecutor: global / forzar: /function dke:force/megadive
scoreboard players set $umgd dke.sq 0
scoreboard players set $sqn dke.sq 0
function dke:ui/stop
scoreboard players set $usk dke.sq 0
function dke:sk/end
function dke:stw/end
scoreboard players set $umb dke.sq 0
function dke:mb/end
scoreboard players set $ura dke.sq 0
function dke:ra/end

scoreboard players set $tsd dke.sq 0
scoreboard players set $ufd dke.sq 0
scoreboard players set $fd dke.sq 0
scoreboard players set $uhc dke.sq 0
function dke:hc/end
