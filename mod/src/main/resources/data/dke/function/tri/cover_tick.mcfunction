# v33: mientras dura TRILINEAR BOUNCING (#run ender_tri) los cristales del end se cubren con obsidiana (caja hueca 5x5: paredes de 4 de alto y techo); al terminar se retira. Se llama cada tick desde compat/phase_tick
execute if score #run ender_tri matches 1 unless score $trc dke.sq matches 1 run function dke:tri/cover_on
execute unless score #run ender_tri matches 1 if score $trc dke.sq matches 1 run function dke:tri/cover_off
