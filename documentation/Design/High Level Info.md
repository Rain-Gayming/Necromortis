
## Synopsis:

**This project, named Necromortis, is a simple top-down magic game inspired by games such as Noita and Zelda. It will have mechanics such as necromancy, where the player can revive enemies they've killed and have them on their side and procedural dungeons.

## Tools:

**For note taking and documentation I'll be using a mix of Obsidian and Neovim, 
the game will be built using the Godot game engine and GDScript for programming,
as a code editor I'll be using Neovim, for planning I'll use Microsoft Planner, and for version control I'll use Git, which is also where I'll be getting change log information from.

## Minimum Viable Product:

**The MVP for this project will include (in order of importance)
- **Movement (walking)
- **Magic (shooting spells with different effects, 2 maybe 3 spells of unique effects)
- **Revival of enemies (making enemies join your side after you kill them)
- **A couple of basic enemies (melee enemy, ranged enemy)
- **Basic humanoid AI (moving, patrolling, attacking)
- **One or Two small scale areas (Dungeons?)

### Post-mortem:

**Projects should be scoped easier, I should have written up a design document, no matter how simple and kept to it until I had finished it. If I had done this it would have made development a lot easier and I would have had something to stick to, at current I ping-ponged between ideas many of which went unused.

**I made an item system, a full AI system including patrolling, attacking, movement, idling and following when I could easily have gotten away with just idling, following and attacking as that's all I ended up using in the final product despite having it all coded after almost a week of working on just the AI.

**Overall this project went decently in all but the final weeks, I learnt how to deal with art constraints using just the Grim-32 colour palette leaving the art to a very limited dulled colour palette. I also learnt how to use basic state machines allowing for enemies to move quickly from state to state and not having any overlap.  This project also helped me learn tilemaps in Godot, learning how to make AI navigate around them, make player collide with them and make them automatically tile following constaints.

**Going forward my projects will have a clearly written out design document with atleast a simple synopsis written out before hand, a minimum viable product and a to-do tracker to keep me on track. All of the design documents (minus the change log) were written out after the projects creation.