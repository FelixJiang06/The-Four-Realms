# The Four Realms ([Play Online](https://6fzmqdmm.play.borogove.io/))

**The Four Realms** is an original fantasy RPG developed independently using **Inform 7**. The game features an expansive fantasy world, custom turn-based combat, equipment progression, crafting, interactive NPCs, side quests, hidden locations, and multiple endings.

Players are summoned by Aeloria, the Goddess of Divine Light, to confront the awakening Demon King. To fulfill their destiny, they must explore the Four Realms, defeat powerful guardians, recover the fragments of an ancient sacred sword, and ultimately face the darkness threatening the world.

## Game Features

### 1. World Exploration

- Explore an interconnected fantasy world spanning the central kingdom and four surrounding realms.
- Discover more than 30 locations, including cities, forests, mountains, deserts, islands, and underground areas.
- Explore hidden passages, secret locations, underwater environments, and optional challenges.
- Interact with environmental objects to uncover hidden items and narrative details.

### 2. Custom RPG Combat System

- Implemented a custom turn-based combat system using HP, ATK, and DEF attributes.
- Players always attack first, with damage calculated based on the difference between ATK and DEF.
- Each attack deals at least 1 damage.
- Player HP is fully restored at the beginning of each battle.
- Defeat regular monsters, powerful bosses, and arena challengers to obtain rewards.

### 3. Equipment and Inventory Management

- Collect weapons, armor, quest items, and crafting materials.
- Equip and replace weapons and armor to improve character attributes.
- Manage equipment bonuses affecting HP, ATK, and DEF.
- Obtain specialized equipment through exploration, shops, quests, and boss encounters.

### 4. Crafting and Economy

- Implemented a material-based crafting system with predefined equipment recipes.
- Collect resources from monsters and exploration.
- Forge weapons and armor using specific materials and gold.
- Buy equipment from merchants and sell collected materials.
- Manage gold to support equipment progression and other activities.

### 5. Quest and NPC Interaction

- Interact with NPCs through custom dialogue and natural-language commands.
- Complete the main storyline and six optional side quests.
- Discover quest-related information through conversations and environmental storytelling.
- Complete objectives involving exploration, item collection, monster hunting, and special interactions.
- Encounter background NPCs that provide randomized dialogue and hints about hidden content.

### 6. Mini-Games

Two fully interactive gambling mini-games are implemented:

- **Roulette:** Predict the winning color on a roulette wheel containing 37 numbered pockets.
- **Sic Bo:** Place bets using three six-sided dice, with multiple betting options including Big, Small, specific totals, Doubles, and Triples.

Both games feature randomized outcomes, wager management, and payout calculations.

### 7. Hidden Content and Multiple Endings

- Discover optional bosses and secret exploration areas.
- Unlock special rewards through hidden challenges and optional questlines.
- Collect six ancient bamboo scroll fragments that reveal an additional narrative.
- Experience multiple endings determined by story progression and player decisions.

## Technical Implementation

**Language:** Inform 7
**Project Type:** Interactive Fiction / Text-Based RPG

Key programming systems implemented:

| System               | Implementation                                               |
| -------------------- | ------------------------------------------------------------ |
| Combat               | Custom damage calculation and battle state management        |
| Character Attributes | HP, ATK, and DEF management                                  |
| Inventory            | Item collection and material stack management                |
| Equipment            | Weapon and armor equip, unequip, and replacement             |
| Crafting             | Recipe-based equipment generation                            |
| Quest Management     | Stage-based progression and conditional events               |
| NPC Interaction      | Custom dialogue and topic-based conversations                |
| Randomization        | Randomized dialogue, combat drops, and mini-game outcomes    |
| Economy              | Gold management, trading, betting, and rewards               |
| World Navigation     | Interconnected rooms, conditional passages, and hidden locations |
| Story Progression    | Conditional narrative events and multiple endings            |

## Gameplay Instructions

The game uses natural-language commands to interact with the world.

| Command                   | Description                      |
| ------------------------- | -------------------------------- |
| `LOOK`                    | Examine the current location     |
| `EXAMINE [object]`        | Inspect an object, NPC, or enemy |
| `GO [direction]`          | Travel between locations         |
| `ENTER [building]`        | Enter a building                 |
| `EXIT [building]`         | Leave a building                 |
| `TALK TO [NPC]`           | Interact with a character        |
| `ASK [NPC] ABOUT [topic]` | Ask about a specific subject     |
| `ATTACK [enemy]`          | Engage an enemy in combat        |
| `INVENTORY`               | View carried items               |
| `EQUIP [item]`            | Equip a weapon or armor          |
| `FORGE [item]`            | Forge equipment                  |
| `BUY [item]`              | Purchase an item                 |
| `SELL [item]`             | Sell materials                   |
| `PLAY [game name]`        | Start a mini-game                |
| `HELP`                    | Display the command guide        |
| `SAVE` / `LOAD`           | Save or restore game progress    |

Additional commands are explained through the in-game help system.

## How to Play

The game is available to play online through Borogove. No additional installation is required.

[**Play The Four Realms Online**](https://6fzmqdmm.play.borogove.io/)

## Source Code

The complete Inform 7 source code is available in the `Source` directory.

To inspect, modify, or compile the project, open the source project using the Inform 7 IDE.

## Development

This project was independently designed and developed as part of an interactive fiction and game development course.

**Developer:** Felix Jiang
**Development Language:** Inform 7