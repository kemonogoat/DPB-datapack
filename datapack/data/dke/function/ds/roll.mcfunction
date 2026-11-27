execute store result score $er dke.ds run random value 1..1000
execute if score $er dke.ds <= $dpm dke.ds run function dke:ds/start
