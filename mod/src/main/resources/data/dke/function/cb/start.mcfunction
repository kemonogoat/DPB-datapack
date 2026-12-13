# activa Chimera Blaze: el dragon desactiva Crystal Raid hasta que muera. Animacion de entrada: cada torre dispara una carga al centro
function dke:cb/clear_ents
scoreboard players set $st dke.cb 2
scoreboard players set $t dke.cb 0
scoreboard players set $ph dke.cb 0
scoreboard players set $mv dke.cb 0
scoreboard players set $first dke.cb 0
scoreboard players set $nc dke.cb 0
scoreboard players set $pause dke.cb 0
scoreboard players set $arr dke.cb 0
scoreboard players set $sk dke.cb 0
scoreboard players set $m8 dke.cb 0
scoreboard players set $bg2 dke.cb 0
scoreboard players set $bg3 dke.cb 0
scoreboard players set $bg5 dke.cb 0
scoreboard players set $bg6 dke.cb 0
scoreboard players set $bg7 dke.cb 0
scoreboard players set $bg8 dke.cb 0
scoreboard players set $bg4 dke.cb 0
scoreboard players set $bgc dke.cb 0
scoreboard players set $tp dke.cb -1
scoreboard players set $tpt dke.cb 0
function dke:cr/reset
function dke:cb/towers
scoreboard players set $skip dke.cb 0
function dke:cb/dr_hide
function dke:cb/mus_intro
scoreboard players set $bi dke.cb 0
