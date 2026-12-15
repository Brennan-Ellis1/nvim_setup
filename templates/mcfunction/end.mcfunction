scoreboard objectives add anim dummy
scoreboard players add .end anim 1

execute if score .end anim matches 1 run function generalmg:stopmusic

execute if score .end anim matches 1 run function minigame:winners

execute if score .end anim matches 101.. run function temp:reset
