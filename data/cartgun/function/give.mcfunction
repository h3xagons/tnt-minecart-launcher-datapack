execute if entity @s[tag=cartgun_active] run give @s minecraft:warped_fungus_on_a_stick[minecraft:custom_name='"TNT Minecart Launcher"']
execute unless entity @s[tag=cartgun_active] run tellraw @s {"text":"[TNT Cart Gun] You must run /function cartgun:activate first!","color":"red"}
