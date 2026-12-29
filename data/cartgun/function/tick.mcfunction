execute as @a[tag=cartgun_active,scores={shoot_cart=1..}] at @s anchored eyes positioned ^ ^ ^1.5 run summon minecraft:marker ~ ~ ~ {Tags:["cart_ray","new_ray"]}
execute as @a[tag=cartgun_active,scores={shoot_cart=1..}] at @s rotated as @s run rotate @e[type=minecraft:marker,tag=new_ray] ~ ~
execute at @e[type=minecraft:marker,tag=new_ray] run summon minecraft:tnt_minecart ~ ~ ~ {Tags:["guided_cart"],NoGravity:1b}
tag @e[type=minecraft:marker,tag=new_ray] remove new_ray
scoreboard players set @a[scores={shoot_cart=1..}] shoot_cart 0

execute as @e[type=minecraft:marker,tag=cart_ray] at @s run tp @s ^ ^ ^2.5
execute as @e[type=minecraft:marker,tag=cart_ray] at @s run tp @e[type=minecraft:tnt_minecart,tag=guided_cart,limit=1,sort=nearest] ~ ~ ~

execute as @e[type=minecraft:marker,tag=cart_ray] at @s unless block ~ ~ ~ #minecraft:air run summon minecraft:tnt ~ ~ ~ {fuse:0}
execute as @e[type=minecraft:marker,tag=cart_ray] at @s if entity @e[distance=..1.5,type=!minecraft:marker,type=!minecraft:tnt_minecart,type=!minecraft:tnt] run summon minecraft:tnt ~ ~ ~ {fuse:0}

execute at @e[type=minecraft:tnt] run kill @e[tag=guided_cart,distance=..3]
execute at @e[type=minecraft:tnt] run kill @e[tag=cart_ray,distance=..3]
execute as @e[type=minecraft:marker,tag=cart_ray] unless entity @a[distance=..150] run kill @s
