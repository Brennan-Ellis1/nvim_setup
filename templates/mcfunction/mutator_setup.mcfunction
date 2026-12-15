execute unless data storage minigame mutators run data merge storage minigame {mutators:{8:"$",}}
loot replace entity @s hotbar.7 loot selectors:mutator
scoreboard objectives add mutator trigger "Mutator"
execute if entity @s[advancements={selectors:mutator=true}] unless score @s mutator matches 0 run function temp:mutators with storage minigame mutators

