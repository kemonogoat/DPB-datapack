# El drop de HATE: el dragon aparece en el centro con su titulo (phase1_start), rayos sobre el warden y el wither de la intro, y empieza la pelea
tag @s remove dke.hold
data modify entity @s Invisible set value 0b
dpbhook dset silent 0
function dke:compat/intro_bolts
schedule function dke:compat/intro_mobs_die 4t
