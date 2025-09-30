**--- 08.09.25 ---**

## **Gameplay:**

### **Player:**

- **added player movement**

## **UI:**

- **fixed scaling when changing screen size**
- **added an inventory and interaction system**

**---**

**09.09.25 ---**

## **Graphics:**

### **Player:**

- **added a simple player sprite**

## **UI:**

- **added a custom font**
- **added the inventory UI**

**---**

**--- 10.09.25 ---**

## **Graphics:**

### **Player:**

- **perminant flipping when changing directions with idle and walking animations**

## **UI:**

- **togglable inventory**

**---**

**--- 11.09.25 ---**

## **UI:**

- **custom cursor system**

**---**

**--- 12.09.25 ---**

## **Gameplay:**

### **Combat:**

- **projectiles added**

**---**

**--- 13.09.25 ---**

## **UI:**

- **added floating text for damaging and healing**

**---**

**--- 14.09.25 ---**

## **Graphics:**

### **Tile Sets:**

- **shadow grass tiles**

### **Entities:**

- **skeleton asset**

## **Gameplay:**

### **Magic & Combat:**

- **projectlies can home into targets**
- **projectiles breaking when they hit a collider**
- **projectiles have stats**
- **spells and effects**

### **AI:**

- **entities can die**
- **entties can move**
- **ai navigate around coliding tiles**

### **Misc:**

- **added entity_manager**

## **UI:**

- **quick bar UI**

**---**

**--- 15.09.25 ---**

## **Graphics:**

### **Entities:**

- **AI now play dying, moving and reviving animations**
- **added dying, moving and reviving animations to the skeleton**

## **Gameplay:**

### **Magic & Combat:**

- **finished spells**
- **added healing spells**

### **AI:**

- **reviving dead entities**
- **AI now stay a distance away from the player**
- **entities no longer have colliders when they die**

### **Misc:**

- **fixed bugs with interactions**

## **UI:**

- **implemented quickslots**
- **added keybinds for the quickslots**
- **added a selected sprite for itemslots and quickslots**

**---**

**--- 16.09.25 ---**

## **Graphics:**

### **Tileset:**

- **added new grass and path tiles**

## **Gameplay:**

### **Combat:**

- **added area of effect attacks**
- **added mana cost to spells**

### **Player:**

- **added player_manager.gd for player information**

## **UI:**

- **added a text when selecting the quickslots**

## **Scripting:**

- **refactored spell_projectile.gd**
- **fixed several bugs in spell_projectile.gd**
- **split entity_manager.gd into entity_manager.gd and enemy_manager.gd seperating enemey functionality from the general class**

**---**

**--- 17.09.25 ---**

## **Graphics:**

### **Tileset:**

- **replaced all tile maps**

### **Player:**

- **replace all player assets**

### **Entities:**

- **replaced skeleton assets**

### **UI:**

- **replaced all UI assets**

### **Other:**

- **replaced all magic sprites**

**---**

**--- 18.09.25 ---**

## **Graphics:**

### **Entities:**

- **added a spear animation to the skeleton**
- **entities now flip sprites when moving**

## **Gameplay:**

### **General:**

- **added state machines**

**---**

**--- 21.09.25 ---**

## **Gameplay:**

### **General:**

- **states will no longer run if an entity is dead**

**---**

**--- 22.09.25 ---**

## **Graphics:**

### **Entities:**

- **fixed flipping on entities when moving in the x and y directions**

### **Tilesets:**

- **new grass path tileset**
- **updated all tilesets to use the full set**

**---**

**--- 24.09.25 ---**

## **Gameplay:**

### **Entities:**

- **entities no longer stop moving when they reach the player if theyre the target**
- **fixed entities getting stuck when changing target**
- **entities now stop following their target if they leave their range**
- **entities now flip depending on where their target is**
- **entities continue moving after attacking**

### **Combat:**

- **entities now hit at each other when in range**
- **removed suicide**

### **Misc:**

- **player rotates when attacking**
- **projectiles despawn after 15 seconds to prevent lagging**

**---**

**--- 26.09.25 ---**

## **Graphics:**

### **Tileset:**

- **updated all tilesets to remove a specific symbol from it**
- **dungeon shrouds reveal over time**
- **dungeon door assets**

### **Entities:**

- **split weapon and entity sprites**

## **Gameplay:**

### **World:**

- **dungeon door system added**
- **added dungeon room system**
- **rooms now open when all enemies are dead**
- **rooms now allow for revivable enemies to be counted as dead when opening doors**
- **fixed dungeon's tileset being off centered and several doors being misaligned**

### **Combat:**

- **spells that do not have an effect on the dead no longer break when hitting a dead entity**
- **fixed revival spells**

## **Misc:**

- **renamed all sprites to follow an order**
- **renamed all animations to follow an order**

**---**

**--- 27.09.25 ---**

## **Graphics:**

### **Entities:**

- **added new skeleton mage enemy**

### **Effects:**

- **added dust particle effect for spawning enemies and when skeletons cast a spell**
- **added a dust particle effect to the players walking**

### **Tiles:**

- **set up autotiling on the dungeon tile set**

## **Gameplay:**

### **Entities:**

- **added new skeleton mage enemy**
- **rebalanced some stats for the skeletons**
- **fixed a bug where sometimes enemies dont attack when spawning near the player**

### **Combat:**

- **added melee states and casting states to enemies**
- **enemies can now cast spells**
- **fixed several bugs that caused generalised scripts to be player only**
- **entities can no longer cast while dead**
- **changed how spell effects trigger to make it easier to add new ones**
- **rebalanced the fireball**

## **Misc:**

- **renamed all scenes to follow an order**

**---**

**--- 28.09.25 ---**

## **Misc:**

- **documentation written**

---

**--- 29.09.25 ---**

## **World:**

- **added rendering of randomly generated dungeons**
- **dungeons now have randomly spawning enemies**
- **dungeons now have a random change to spawn an upgrade**
- **made dungeons bigger (7x5 -> 10x8)**
- **made loot rooms more common (1 at 0.05 -> 3 at 0.075)**
- **added more "branches" to dungeons (3 at a max length of 4 -> 6 at a max length of 8)**

## **Gameplay:**

### **Entities:**

- **casting entities can no longer cast after death**
- **casting entities will now attack instantly instead of waiting**

### **Player:**

- **player can now die causing the world to reset**
- **health bar added**
- **added upgrade system**
- **upped base health to 75 from 25**
- **upped based mana from 250 to 500**
- **added upgradable health, mana, health regen and mana regen**
- **made stats regen faster while out of combat, tracker for how long you need to be out of combat for might need tweaking**

### **Magic:**

- **projectiles now despawn when the player dies**
- **added mana regen**
- **mana system is being used now**
- **rebalanced fireball spell to cost 2 base mana, default fireball spell will now cost 30 mana instead of 75**

## UI:

- **added ui for picking up upgrades**

---

--- **30.09.25** ---

## **Gameplay:**

### **Combat:**

- **added melee attacks**
- **fixed a bug where reviving spells will sometimes trigger early**
- **fixed a bug where projectiles wont interact with each other**

### **Player:**

- **changed description on the wizards wand**

### **Entities:**

- **fixed a bug where casting enemies will attack while dead**

## **UI:**

- **added main menu**
- **added pause menu**
