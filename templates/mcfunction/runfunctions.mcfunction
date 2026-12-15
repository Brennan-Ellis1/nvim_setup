execute unless data storage minigame {setup:1b} run function temp:mapselect
execute if data storage minigame {setup:1b} unless data storage minigame {started:1b} run function temp:start
execute if data storage minigame {gameplay:1b} unless data storage minigame {ended:1b} run function temp:gameplay
execute if data storage minigame {ended:1b} run function temp:end
execute if data storage minigame {started:1b} unless data storage minigame {ended:1b} run function temp:camera
