# Sonic boom del dragon x3 (misma logica que la torre: 2 s siguiendo, 1 s marca fija, dispara)
execute if score $t dke.f1 matches 1 run function dke:f1/d_init
execute if score $t dke.f1 matches 1..40 run function dke:f1/d_mark
execute if score $t dke.f1 matches 41..60 run function dke:f1/d_hold
execute if score $t dke.f1 matches 61 run function dke:f1/d_fire
execute if score $t dke.f1 matches 64 run function dke:f1/d_init
execute if score $t dke.f1 matches 64..103 run function dke:f1/d_mark
execute if score $t dke.f1 matches 104..123 run function dke:f1/d_hold
execute if score $t dke.f1 matches 124 run function dke:f1/d_fire
execute if score $t dke.f1 matches 127 run function dke:f1/d_init
execute if score $t dke.f1 matches 127..166 run function dke:f1/d_mark
execute if score $t dke.f1 matches 167..186 run function dke:f1/d_hold
execute if score $t dke.f1 matches 187 run function dke:f1/d_fire
execute if score $t dke.f1 matches 190.. run function dke:f1/atk_end
