"THE FOUR REALMS" by Felix Jiang

[DeveloperMode is a truth state variable.
DeveloperMode is false.
Testing is an action applying to nothing.
Understand "test" as testing.
Carry out testing:
	if DeveloperMode is true:
		say "Developer Mode is already enabled.";
	otherwise:
		now DeveloperMode is true;
		now the player's gold is 100000;
		repeat with item running through weapons:
			now the player carries item;
		repeat with item running through armors:
			now the player carries item;
		repeat with item running through materials:
			now the stack count of item is 999;
			now the player carries item;
		now the player carries Fishing boat;
		now the player carries Blade Fragment;
		now the player carries Hilt Fragment;
		now the player carries Crossguard Fragment;
		now the player carries Divine Core;
		now the player carries Treasure Map;
		now the player carries Arena Champion Certificate;
		now the player carries Compass;
		now the player carries Amulet of the Deep;
		now player carries Solar Jade;
		now player carries Lunar Jade;
		now player carries Ancient Fragment I;
		now player carries Ancient Fragment II;
		now player carries Ancient Fragment III;
		now player carries Ancient Fragment IV;
		now player carries Ancient Fragment V;
		now player carries Ancient Fragment VI;
		now MainQuestStage is 6;
		say "[bold type]DEVELOPER MODE ACTIVATED![roman type][paragraph break]";
		say "All available equipment has been added to your inventory.";
		say "All materials have been set to 999.";
		say "Your gold has been increased to 100000.";]

[Rooms]
The Central Temple is a room.
The description of The Central Temple is "A magnificent sanctuary built from pristine white marble. Tall pillars support a vaulted ceiling, while intricate golden carvings decorate the walls. Warm light fills the chamber, illuminating the polished marble floor beneath your feet.[if player do not carry Ancient Fragment I] Tucked neatly between the crevices of the carvings sits a yellowed [bold type]bamboo scroll[roman type].[end if]
[if MainQuestStage > 1][paragraph break]Four grand passageways extend from the temple toward the [bold type]north, south, east, and west[roman type], each leading to a different district of the kingdom.[end if]".
Instead of examining a bamboo scroll when player is in Central Temple:
	try examining Ancient Fragment I instead;
Instead of taking a bamboo scroll when player is in Central Temple:
	try taking Ancient Fragment I instead;

The AeloriaHasCalled is a truth state that varies.
The AeloriaHasCalled is false.
Before going when the location is Central Temple and MainQuestStage is 1:
	if AeloriaHasCalled is false:
		say "Before you can leave, Aeloria's voice calls out from behind you. 'Wait, my child. There are still things you must know before you begin your journey. Please, come and speak with me.'";
		now AeloriaHasCalled is true;
	otherwise:
		say "Aeloria calls out to you. 'Please, speak with me before you leave.'";
	stop the action.

The Western District is west of the Central Temple.
The description of Western District is "An aging stone gate stands at the western edge of the district. Though still sturdy, its surface bears the weathered marks of years of exposure. The streets nearby are unusually quiet, with only a handful of guards stationed at the entrance. Strong winds sweep in from the west, carrying clouds of golden sand through the air. Some of the sand slips beneath the gate and scatters across the stone pavement, swirling in small circles before being carried away again.

Looking [bold type]west[roman type], an ancient post road runs between two long walls of weathered sandstone. The Central Temple stands to the [bold type]east[roman type], its familiar silhouette marking the way back to the heart of the kingdom. To the [bold type]north[roman type], the distinctive circular structure of the arena rises above the surrounding buildings. To the [bold type]south[roman type], the streets grow narrower and more dilapidated, gradually disappearing into a maze of narrow alleyways."

The Northern District is north of the Central Temple.
The description of Northern District is "Standing near the northern city gate, you feel a cool breeze drifting down from the distant mountains. The refreshing air brushes against your face, bringing a welcome sense of alertness. Along the top of the city walls, several guards stand watch at their posts, tending to signal fires used to relay messages across the distant lands.

Looking [bold type]north[roman type], you can see a vast range of snow-covered mountains rising along the horizon. At the foot of the distant slopes, the Northern Frontier appears as little more than a tiny dark speck against the pale landscape. To the [bold type]south[roman type] lies the familiar route back to the Central Temple. To the [bold type]east[roman type], the lively marketplace stretches along the streets, filled with the calls of merchants and the bustle of shoppers. From the [bold type]west[roman type], you can hear the distant cheers and applause of spectators gathered in the arena."

The Southern District is south of the Central Temple.
The description of Southern District is "A small armor shop stands along the street, its entrance displaying several pieces of protective equipment. The distinct smell of treated leather drifts out from within, mingling with the scent of other crafting materials. Every now and then, the quiet surroundings are interrupted by the light tapping of a small hammer repairing a piece of armor, followed by the creaking rhythm of a sewing machine working steadily inside.

You can enter the workshop by typing [bold type]enter workshop[roman type].

Looking [bold type]north[roman type], you can see the grand Central Temple rising above the surrounding buildings. To the [bold type]south[roman type], the city gates open toward a vast field of blooming flowers, where colorful petals stretch across the grassland. Further [bold type]west[roman type], the streets become increasingly worn and neglected. Cracks spread across the old stone roads, while the buildings along either side show signs of decay, with faded walls and broken windows. To the [bold type]east[roman type], the streets are clean and well-maintained, with neatly arranged buildings and bright storefronts lining the roads."

The Armorer's Workshop is a room.
The description of the Armorer's Workshop is "The interior of this small workshop is neatly arranged with rolls of leather, bundles of fabric, animal pelts, and various pieces of protective equipment. Several sets of armor are displayed along the walls, while a large worktable in the corner is covered with crafting tools and unfinished equipment.

You can leave the workshop by typing [bold type]exit workshop[roman type]."
Entering the armorer is an action applying to nothing.
Understand "enter armorer" and "enter the armorer" and "enter armor shop" and "enter the armor shop" and "enter workshop" and "enter the workshop" as entering the armorer.
Check entering the armorer:
	if the location is not the Southern District:
		say "There is no armor shop here." instead.
Carry out entering the armorer:
	say "You open the door and step inside the armorer's workshop.";
	move the player to the Armorer's Workshop.
Exiting the armorer is an action applying to nothing.
Understand "exit armorer" and "exit the armorer" and "exit armor shop" and "exit the armor shop" and "exit workshop" and "exit the workshop" as Exiting the armorer.
Check Exiting the armorer:
	if the location is not the Armorer's Workshop:
		say "You are not inside the armorer's workshop." instead.
Carry out Exiting the armorer:
	say "You step out of the workshop and return to the streets.";
	move the player to the Southern District.

The Eastern District is east of the Central Temple.
The description of Eastern District is "Merchants line the streets with wooden stalls piled high with colorful fabrics, fresh produce, and all kinds of curious goods. The clatter of carriage wheels rattles across the cobblestone roads as horses weave their way through the crowds. Nearby, vendors call out their prices, competing for the attention of passing shoppers, while merchants and customers haggle over the value of their wares. The smell of freshly baked bread and roasted meat drifts from nearby food stalls, mingling with the dust kicked up by passing travelers.

Among the many stalls lining the streets, you notice a collector's stand. Beside it hangs a wooden sign bearing the words 'HIGH PRICES PAID'. The collector seems willing to purchase materials from travelers in exchange for gold.

Somewhere to the [bold type]north[roman type], you hear the steady clang of a hammer striking metal against an anvil. From the [bold type]south[roman type], a pleasant aroma of ale and freshly roasted food drifts through the air, accompanied by faint sounds of laughter. To the [bold type]east[roman type], a broad road stretches beyond the city walls, its distant end leading toward the shimmering coastline. To the [bold type]west[roman type], you can go back to the holy Central Temple."

The Northwestern District is north of the Western District.
The Northwestern District is west of the Northern District.
The description of Northwestern District is "A magnificent circular arena dominates the district, its towering stone structure standing proudly above the surrounding buildings. From within, the clash of swords against armor rings out from time to time, accompanied by the loud cheers and applause of the spectators gathered inside.

To the [bold type]east[roman type], the streets lead toward the bustling marketplace. To the [bold type]south[roman type], gusts of wind sweep loose sand across the road, sending it swirling in small circles along the ground."

Arena is a room.
The description of Arena is "You stand upon the arena floor, surrounded by towering stands packed with excited spectators. Their cheers and applause fill the air as they eagerly encourage the challengers below. Caught up in the excitement and fierce spirit of the competition, you tighten your grip on your weapon, ready for the battle ahead."
Exiting the arena is an action applying to nothing.
Understand "exit arena" and "exit the arena" as Exiting the arena.
Check Exiting the arena:
	if the location is not Arena:
		say "You are not inside the arena." instead.
Carry out Exiting the arena:
	say "You step down from the arena floor and leave the competition. Your withdrawal is counted as a defeat, and you forfeit any reward for the current challenge. You return to the Northwestern District.";
	now player is in the Northwestern District;

The Northeastern District is north of the Eastern District.
The Northeastern District is east of the Northern District.
The description of Northeastern District is "Near the roadside stands a blacksmith's workshop, where a large furnace burns brightly beside a sturdy anvil. The constant clang of hammers striking against metal echoes throughout the district, accompanied by occasional sparks flying from the anvil.

To the [bold type]south[roman type], the streets grow increasingly crowded with merchants, shoppers, and passing carriages. Further [bold type]west[roman type], however, the streets become noticeably quieter, while a faint chill drifts through the air from that direction."

The Southwestern District is south of the Western District.
The Southwestern District is west of the Southern District.
The description of Southwestern District is "Cracked stone roads are littered with debris, while the buildings on either side stand worn and weathered from years of neglect. Makeshift extensions jut out from the upper floors, stretching over the narrow streets and blocking most of the sunlight. Only a dim light reaches the ground, leaving the entire district shrouded in gloom.

At a nearby street corner stands an [bold type]old fountain[roman type], its center adorned with a small statue of Aeloria. Its water outlets have long been clogged with mud, leaving the structure dry and neglected. Only a thin layer of dark, murky water remains in the basin.

Worn streets extend toward the [bold type]north and east[roman type], disappearing between the aging buildings."

The old fountain is scenery in Southwestern District.
Understand "fountain" as old fountain.
The description of old fountain is "An old stone fountain adorned with a small statue of Aeloria. Its water outlets have long been clogged with mud, leaving the structure dry and neglected. Only a thin layer of dark, murky water remains in the basin[if player carries Crumpled Paper Ball].[otherwise], where a small, crumpled [bold type]paper ball[roman type] sits half submerged in the stagnant liquid.[end if]"

The Crumpled Paper Ball is a thing in Southwestern District.
The Crumpled Paper Ball is undescribed.
Understand "paper ball" and "ball" and "paper" as Crumpled Paper Ball.
The description of Crumpled Paper Ball is "A small ball of paper, heavily wrinkled and soaked with murky water. Despite its sorry state, faint lines of ink and coloring show through the damp folds.[paragraph break]"

Understand "pick up [something]" and "pick [something] up" and "grab [something]" and "get [something]" as taking.
After taking the Crumpled Paper Ball:
	say "You reach into the murky basin and fish out the damp paper ball, holding it in your hand.";
	say "You gained [bold type]Crumpled Paper Ball[roman type]!";

Instead of examining Crumpled Paper Ball:
	if the player carries the Crumpled Paper Ball:
		say "You carefully unfold the damp paper ball, revealing a torn page from an old fairy tale book. A childish drawing covers most of its surface, showing a brave hero raising a shining sword over a defeated Demon King in a bright, storybook scene that clashes sharply with the gloomy street around you. Simple, uneven lines betray a young child's hand. Right beneath that innocent picture, neat little lines of handwriting record the Demon King's exact attributes.[paragraph break]";
		say "[bold type]Demon King Attributes[roman type][line break]";
		say "HP: [HP of Demon King][line break]";
		say "ATK: [ATK of Demon King][line break]";
		say "DEF: [DEF of Demon King]";
	otherwise:
		say "[description of Crumpled Paper Ball]";

The Southeastern District is south of the Eastern District.
The Southeastern District is east of the Southern District.
The description of the Southeastern District is "The rich scent of malted ale and sizzling meat hangs around the area. Near the corner stands a cozy tavern, its wooden sign depicting a griffin holding a tankard. A golden glow shines through its windows, while bursts of merriment and the occasional clatter of mugs reveal the lively gathering inside.[if player do not carry Ancient Fragment II]  Along the edge of the tavern eaves rests a yellowed [bold type]bamboo scroll[roman type].[end if]

You can enter the tavern by typing [bold type]enter tavern[roman type].

To the [bold type]north[roman type], the distant calls of merchants and the bustle of the marketplace can still be heard. To the [bold type]west[roman type], the faint rustle of fabric and the steady snip of scissors drift through the streets."
Instead of examining a bamboo scroll when player is in Southeastern District:
	try examining Ancient Fragment II instead;
Instead of taking a bamboo scroll when player is in Southeastern District:
	try taking Ancient Fragment II instead;

The Drunken Griffin Tavern is a room.
The description of the Drunken Griffin Tavern is "The warm glow of lanterns fills this cozy tavern. Wooden tables and chairs are scattered throughout the room. Travelers gather here to enjoy their drinks and exchange stories.

You can go [bold type]south[roman type] to visit the tavern's entertainment area and enjoy various games, or leave the tavern by typing [bold type]exit tavern[roman type]."

TavernSouth is south of Drunken Griffin Tavern.
The printed name of TavernSouth is "Drunken Griffin Tavern".
The description of TavernSouth is "The tavern's entertainment area is filled with excitement and noisy chatter. Around the room, guests crowd around card tables, while the clatter of dice against wooden cups can be heard from nearby tables. At the roulette wheel, the small ball rattles rapidly as it spins, drawing the eager attention of those watching. Cheers, groans, and excited shouts rise from every corner as fortunes are won and lost. The lively atmosphere makes it clear that this is where the tavern's guests come to test their luck.

You can return to the tavern's bar area by going [bold type]north[roman type], or leave the tavern by typing [bold type]exit tavern[roman type]."

Entering the tavern is an action applying to nothing.
Understand "enter tavern" and "enter the tavern" as entering the tavern.
Check entering the tavern:
	if the location is not the Southeastern District:
		say "There is no tavern here." instead.
Carry out entering the tavern:
	say "You push open the wooden door and step inside the tavern.";
	move the player to the Drunken Griffin Tavern.
Exiting the tavern is an action applying to nothing.
Understand "exit tavern" and "exit the tavern" as Exiting the tavern.
Check Exiting the tavern:
	if the location is not the Drunken Griffin Tavern and the location is not TavernSouth:
		say "You are not inside the tavern." instead.
Carry out Exiting the tavern:
	say "You step out of the tavern and return to the streets.";
	move the player to the Southeastern District.

The Northern Frontier is north of the Northern District.
The description of Northern Frontier is "A small frontier town rests at the foot of the snow-covered mountains, surrounded by sturdy walls built from roughly hewn stone. Tiny snowflakes drift through the crisp northern air, some settling along the narrow streets beneath your feet. Each step leaves a soft crunch in the quiet surroundings. From the chimneys of several houses, thin trails of smoke rise slowly into the cold air, curling gently above the rooftops before fading into the pale winter sky.

Looking [bold type]south[roman type], a carefully laid stone road stretches toward the heart of the kingdom. Along its length, several signal towers stand at intervals, their watchful presence forming a chain of communication between the frontier and the distant capital. Looking [bold type]north[roman type], a narrow trail winds up the grassy slopes, following the paths worn into the hillside by generations of shepherds. It gradually climbs toward the highlands, where the snow-covered mountains rise beyond. To the [bold type]west[roman type], a path leads toward the small cemetery."

Cemetery is west of Northern Frontier.
The description of Cemetery is "Enclosed by a dense ring of shrubs, this small cemetery holds neat rows of gravestones in various shapes and sizes. Narrow gravel paths run between the rows and converge into a wider central walkway, which leads through an entrance framed by two tall stone pillars toward the [bold type]east[roman type].

Some gravestones are carefully crafted and well maintained, with freshly picked flowers laid before them, their delicate petals dusted with a thin layer of snow. Others, tucked away in the far corners, appear neglected and crooked.[if player do not carry Ancient Fragment V] Before a gravestone carved with the image of a fox rests a yellowed [bold type]bamboo scroll[roman type].[end if]
[if MatchGirlQuestStage is 2][paragraph break]Off to one side, a [bold type]small gravestone[roman type] stands quietly, its fresh stone and neat edges suggesting it was put up only recently.[end if]".
Instead of examining a bamboo scroll when player is in Cemetery:
	try examining Ancient Fragment V instead;
Instead of taking a bamboo scroll when player is in Cemetery:
	try taking Ancient Fragment V instead;

SmallGravestoneExaminedOnce is a truth state variable.
SmallGravestoneExaminedOnce is false.
Small Gravestone is a scenery thing.
Small Gravestone is undescribed.
Understand "gravestone" and "small gravestone" as Small Gravestone.
Instead of examining Small Gravestone:
	if SmallGravestoneExaminedOnce is false:
		now SmallGravestoneExaminedOnce is true;
		say "You bend down and lower your head, trying to read what is carved on the small gravestone. Beside you, an elderly woman visiting to tend graves lets out a heavy sigh.

'Ah, poor sweet child, what a heartbreaking end for one so young. Because she could not sell her matches, her drunken father locked her outside for the night, and by the next morning people found she had frozen to death clutching a handful of matches. That cruel drunken father acted as if nothing had happened and paid no mind at all. The townspeople could not bear to leave her body exposed in the wild, so they pooled their money to set up this small gravestone for her here.'";
	otherwise:
		say "You gaze quietly at the small gravestone, recalling your earlier conversation with her and the way she looked in the cold. You regret not buying her matches when you had the chance, and a sharp pang of heartache settles in your chest.";

The Whitecrest Mountains are north of the Northern Frontier.
The description of Whitecrest Mountains are "A vast, open plateau stretches beneath the pale northern sky. The ground is scattered with patches of frost and weathered stones, while a northern breeze occasionally sweeps across the highlands, carrying a crisp chill through the air. In the distance, towering mountain peaks rise against the horizon, their rugged slopes covered in thick blankets of snow. Their summits reach high into the clouds, standing majestically above the surrounding landscape.

Looking back to the [bold type]south[roman type], you can see the stone walls of the small frontier town standing in the distance. To the [bold type]north[roman type], at the foot of the towering mountains, lies a cavern whose inner walls are covered in layers of deep blue ice. A steady stream of freezing air escapes from its entrance, sending a shiver down your spine. Without proper protection against the cold, venturing inside would be far too dangerous."

The frozen passage is a closed and scenery door.
The frozen passage is north of Whitecrest Mountains and south of Frozen Cavern.
Check going north in Whitecrest Mountains when the frozen passage is closed:
	if the player carries Divine Core:
		now the frozen passage is open;
		say "As you approach the cavern entrance, the Divine Core begins to glow warmly. Its radiant light spreads through the surrounding air, pushing back the bitter cold and dispelling the freezing winds. With its warmth protecting you, the path into the cavern is finally safe to enter.[paragraph break]";
	otherwise:
		say "You approach the cavern entrance, but an intense wave of freezing air forces you to stop. Without proper protection against the extreme cold, venturing inside would be far too dangerous. You need something capable of [bold type]keeping you warm[roman type].";
		stop the action.

The description of Frozen Cavern is "The cavern walls and ceiling are covered in layers of solid blue ice crystals, their smooth surfaces catching and refracting the light into countless shimmering reflections. Your own image appears distorted across the crystalline walls, repeated in fragments wherever the light reaches. Despite the darkness surrounding the cavern, even the faint light filtering through the entrance is enough to illuminate the entire chamber, filling it with a cold blue radiance.

To the [bold type]south[roman type], the cavern entrance leads back toward the Whitecrest Mountains.
[if the isdefeated of Ice Golem is true][paragraph break]The cavern is now deserted. With its guardian gone, there is little reason to return to this place.[end if]"

The western gate is a closed and scenery door.
The western gate is west of Western District and east of Forgotten Road.
Check going west in Western District when the western gate is closed:
	if the player carries Arena Champion Certificate:
		say "You present your Arena Champion Certificate to the guard. He carefully examines the document to verify its authenticity before handing it back to you, then gives your shoulder a firm pat, 'Well done. You've clearly got the strength and skill to handle what lies ahead. Go on, the road is yours.'[paragraph break]";
		now the western gate is open;
	otherwise:
		say "You try to head west, but a guard stationed at the gate steps forward and blocks your path. He looks you over with a dismissive smirk. 'Hey, kid. You think you're ready for what's beyond this gate? It's no place for the likes of you.' He points toward the arena to the [bold type]north[roman type]. 'Earn yourself [bold type]an Arena Champion Certificate[roman type] first. Let's see if you've got what it takes to survive out there.'";
		stop the action.
	
The description of Forgotten Road is "A narrow post road stretches between two long walls of weathered sandstone. Though it appears to have been abandoned for ages, traces of old wagon ruts and horseshoe prints can still be made out across the dusty ground. Time has long forgotten their origins, yet their presence preserves the memory of former prosperity.[if player do not carry Ancient Fragment IV] Inside the cabin of an abandoned wagon along the roadside, a yellowed [bold type]bamboo scroll[roman type] lies piled amid scattered cargo debris.[end if]

Looking [bold type]west[roman type], the wagon ruts gradually disappear beneath the encroaching golden sand, their tracks eventually lost to the shifting dunes. Looking [bold type]east[roman type], the western city cate can still be seen in the distance, its weathered stone walls barely visible through the drifting sand."
Instead of examining a bamboo scroll when player is in Forgotten Road:
	try examining Ancient Fragment IV instead;
Instead of taking a bamboo scroll when player is in Forgotten Road:
	try taking Ancient Fragment IV instead;
	
The Lost Desert is west of the Forgotten Road.
The description of Lost Desert is "At the end of the abandoned post road lies a small oasis. A tall date palm grows at its center, surrounded by several clusters of desert shrubs. Beyond this small patch of greenery, golden sand stretches as far as the eye can see. The landscape appears nearly identical in every direction, with endless dunes extending toward the horizon and few recognizable landmarks to distinguish one area from another. Many explorers have ventured into this desert, only to lose their way among the shifting sands.

Looking [bold type]east[roman type], the abandoned post road leads back toward the kingdom's capital. [if the player carries Compass]Following the direction indicated by the compass, the triangular peak of a pyramid can be seen rising above the golden dunes to the [bold type]west[roman type], while a path across the dunes leads toward an ancient battlefield to the [bold type]south[roman type].[end if]"

The desert passage is a closed and scenery door.
The desert passage is west of Lost Desert and east of Pyramid.
Check going west in Lost Desert when the desert passage is closed:
	if the player carries Compass:
		say "Guided by the compass, you make your way west through the raging sandstorm. As the winds finally begin to subside, the magnificent pyramid emerges in its entirety before you.[paragraph break]";
		now the desert passage is open;
	otherwise:
		say "You lose your way amid the raging sandstorm. When you finally open your eyes, you find yourself back at the small oasis.";
		stop the action;

The description of Pyramid is "A dimly lit corridor stretches deep into the heart of the pyramid. Torches mounted along both walls flicker in the darkness, casting shifting shadows across ancient murals that cover the stone surfaces. Under the dancing firelight, the painted figures seem almost to come alive, as though their stories have endured through the ages. At the far end of the corridor stands the Pharaoh's golden throne, a magnificent symbol of royal authority and power.

Looking [bold type]east[roman type], the entrance to the pyramid allows the scorching sunlight to pour into the corridor, illuminating its outermost section.
[if the isdefeated of Pharaoh is true][paragraph break]The pyramid is now deserted. With its guardian gone, there is little reason to return to this place.[end if]"

The battlefield passage is a closed and scenery door.
The battlefield passage is south of Lost Desert and north of Ancient Battlefield.
Check going south in Lost Desert when the battlefield passage is closed:
	if the player carries Compass:
		say "Guided by the compass, you head south across the shifting dunes until the packed sand and scattered relics of an ancient battlefield appear before you.[paragraph break]";
		now the battlefield passage is open;
	otherwise:
		say "You lose your way amid the shifting dunes. When you finally open your eyes, you find yourself back at the small oasis.";
		stop the action;

The description of Ancient Battlefield is "Across the dunes lie half buried wagons, broken weapons, and dented pieces of armor scattered through the sand. Faded, torn banners hang limp on snapped poles, while bones and curved horns of unknown beasts jut from the slopes. Beneath your boots, the sand has been packed firm by countless footsteps over time.
[if the player does not carry Lunar Jade and the sand mound is in Ancient Battlefield][paragraph break]Amid the scattered wreckage, a small [bold type]sand mound[roman type] catches your eye. Its unusual bulge seems to suggest something lies buried beneath it.[end if]

Looking [bold type]north[roman type], the packed ground gives way once more to the open dunes of the desert."

Sand Mound is a scenery thing in Ancient Battlefield.
Understand "mound" or "pile" or "sand pile" as Sand Mound.
Instead of examining Sand Mound:
	say "You brush the sand aside, uncovering [bold type]Lunar Jade[roman type] buried beneath it. Taking it into your hand, you feel its cool chill resting against your skin. You wipe the dust from its surface with your clothes and place it into your inventory.[paragraph break]";
	say "You gained [bold type]Lunar Jade[roman type]!";
	now the player carries Lunar Jade;
	now Sand Mound is off-stage.

The Blossom Plains are south of the Southern District.
The description of Blossom Plains are "A vast stretch of open grassland spreads before you, covered in a beautiful carpet of wildflowers in every color imaginable. Gentle breezes sweep across the plains, sending waves of color through the blooming fields and carrying the sweet fragrance of fresh flowers through the air. Several narrow dirt paths wind their way between the flowers, disappearing into the distance before reappearing further ahead.[paragraph break]Looking back across the flower fields, you can just make out the distant city gates to the [bold type]north[roman type]. Further [bold type]south[roman type], the narrow dirt paths gradually disappear beneath the thickening canopy of trees, leading into the forest beyond."

The Silent Forest is south of the Blossom Plains.
The description of Silent Forest is "The cheerful sounds of the open plains gradually fade as you venture beneath the towering trees. A deep stillness settles over the forest, broken only by the occasional chirping of birds echoing through the woods. The dense canopy overhead blocks much of the sunlight, casting the forest floor into cool shadows. Yet a few slender rays manage to slip through the thick foliage, illuminating scattered patches of ground with delicate patterns of dappled light.[paragraph break]To the [bold type]north[roman type], a small opening in the forest canopy allows a broad shaft of sunlight to pour through, revealing glimpses of the vibrant flowers blooming beyond the trees. To the [bold type]west[roman type], a worn flagstone path leads into the western side of the woods. [if the thorny barrier is closed]Further [bold type]south[roman type], a dense mass of thick, thorny vines blocks the way, preventing you from venturing deeper into the forest.[otherwise]Further [bold type]south[roman type], the woodland grows increasingly dense, and the fading sunlight gives way to deeper shadows."

Bamboo Grove is west of Silent Forest.
The description of Bamboo Grove is "Deep within the bamboo grove stands a weathered wooden cabin whose door has long fallen off its hinges, revealing a low table placed at the center of the room. On the table rests a set of celadon tea ware left unused for a long time[if the player does not carry Ancient Fragment VI], with a yellowed [bold type]bamboo scroll[roman type] resting quietly beside it[end if]. Beside the cabin, in a small clearing, a massive boulder has been sheared flat across its top into a [bold type]meditation platform[roman type], where the keen edge of that old sword strike still lingers faintly[if the player does not carry Solar Jade], and a warm piece of [bold type]Solar Jade[roman type] rests upon its flat stone surface[end if].

The flagstone path runs along the bamboo grove toward the [bold type]east[roman type], leading back into the forest."
Instead of examining a bamboo scroll when player is in Bamboo Grove:
	try examining Ancient Fragment VI instead;
Instead of taking a bamboo scroll when player is in Bamboo Grove:
	try taking Ancient Fragment VI instead;
Carry out going to Bamboo Grove:
	say "Walking along the flagstone path through the woods and past the stone lamp stands that once held lit torches, ordinary trees gradually give way to a bamboo grove."
	
Meditation Platform is a scenery thing in Bamboo Grove.
Understand "platform" or "boulder" or "stone" or "meditation boulder" as Meditation Platform.
The description of the meditation platform is "A massive boulder sheared flat across its top into a meditation platform[if resonance awakened is false], where the keen edge of that old sword strike still lingers faintly. Something seems as though it might resonate with this stone[otherwise]. The spirit energy and lingering sword edge have gradually grown dim and faded away, leaving it no more than an ordinary stone[end if]."
Resonance awakened is a truth state variable.
Resonance awakened is false.
Instead of examining the meditation platform when resonance awakened is false and the player carries Solar Jade and the player carries Lunar Jade and the player carries Ancient Fragment I and the player carries Ancient Fragment II and the player carries Ancient Fragment III and the player carries Ancient Fragment IV and the player carries Ancient Fragment V and the player carries Ancient Fragment VI:
	say "Solar Jade and Lunar Jade in your pack resonate strongly with the stone platform. Following that resonance, you hold both pieces of jade in your hands, sit upon the stone with your eyes closed just as the swordsman in the bamboo scrolls once did, and begin to meditate. In the quiet stillness behind your closed eyelids, the figures of the fox spirit and the swordsman gradually take shape. She stands in pale white robes with silver hair drifting lightly in the breeze, while he rests a hand near his worn hilt, his gaze softening as it meets hers. Without a word, they step closer and hold each other tightly, the long sorrow between them melting into a quiet warmth. Then they turn and walk side by side into the pale light ahead, their silhouettes growing softer as they fade slowly from your sight. You open your eyes again and feel a warm current flow into your body.[paragraph break]";
	increase HP of player by 520;
	increase ATK of player by 13;
	increase DEF of player by 14;
	now Resonance awakened is true;
	say "Your [bold type]HP[roman type] increases by [bold type]520[roman type]![line break]Your [bold type]ATK[roman type] increases by [bold type]13[roman type]![line break]Your [bold type]DEF[roman type] increases by [bold type]14[roman type]!"

The thorny barrier is a door.
The thorny barrier is south of Silent Forest and north of Forest Sanctuary.
The thorny barrier is closed.
The thorny barrier is scenery.
Understand "thorn" and "thorny vine" and "vine" and "vines" as the thorny barrier.
The description of the thorny barrier is "An enormous mass of thick, tangled thorny vines blocks the path ahead. Their dense branches are covered in sharp thorns, making it impossible to pass through without the proper tool."

Check going south in Silent Forest when the thorny barrier is closed:
	if the equipped weapon is Iron Axe:
		now the thorny barrier is open;
		say "You raise your Iron Axe and begin hacking at the thick thorny vines blocking the path. The sturdy blade cuts through the tangled branches one after another. After some effort, the dense growth finally gives way, revealing a narrow passage into the depths of the forest.[paragraph break]";
	otherwise:
		say "A dense mass of thick, thorny vines blocks the path ahead. Their woody stems are so tough that ordinary weapons would barely leave a mark. Only [bold type]a heavy axe[roman type] might be capable of cutting through this stubborn growth.";
		stop the action.
Instead of examining the thorny barrier when the thorny barrier is open:
	say "Nothing remains of the thorny barrier except a clear, open passage leading south into the grove." instead.

The Forest Sanctuary is south of the thorny barrier.
The description of Forest Sanctuary is "Ancient trees rise majestically around the grove, their enormous trunks standing side by side in quiet grandeur, with their vast crowns intertwined. Tiny fireflies drift quietly through the air, their soft golden glow bringing a gentle warmth to the dim surroundings.

To the [bold type]north[roman type], a narrow trail winds back through the ancient trees, leading out of this secluded grove.
[if the isdefeated of Fairy Queen is true][paragraph break]The sanctuary is now deserted. With its guardian gone, there is little reason to return to this place.[end if]"

The Coastal Fishing Village is east of the Eastern District.
The description of Coastal Fishing Village is "A quiet fishing village nestled along the eastern shores of the kingdom. The sea breeze carries the scent of salt across the coast, mingling with the gentle rhythm of waves breaking against the rocks and the distant cries of seabirds. Several small fishing boats rest beside a weathered wooden pier, their ropes swaying gently with the tide.[if player do not carry Ancient Fragment III] Inside the cabin of a moored fishing boat lies a [bold type]bamboo scroll[roman type].[end if]

A wooden signpost stands at the village entrance, its [bold type]western[roman type] arrow pointing toward the heart of the kingdom, with 'Kingdom Center' neatly written on it. Beyond the village, the [bold type]eastern[roman type] horizon opens onto an endless stretch of sea, where the water meets the sky in the distance.
[if IslandRouteKnown is true][paragraph break]You now know the route to Mysterious Island. You can enter [bold type]go to island[roman type] to sail there directly.[end if]".
Instead of examining a bamboo scroll when player is in Coastal Fishing Village:
	try examining Ancient Fragment III instead;
Instead of taking a bamboo scroll when player is in Coastal Fishing Village:
	try taking Ancient Fragment III instead;

The sea route is a closed and scenery door.
The sea route is east of Coastal Fishing Village and west of Eastern Sea.
Check going east in Coastal Fishing Village when the sea route is closed:
	if the player carries the Fishing Boat:
		now the sea route is open;
		say "You bring out your fishing boat and prepare it for the voyage. With the boat ready, you can finally venture into the open sea.[paragraph break]";
	otherwise:
		say "You gaze out at the endless expanse of sea, wondering what lies beyond the distant horizon. However, exploring these waters without [bold type]a boat[roman type] would be impossible. Your physical endurance alone would never be enough to carry you across the vast ocean.";
		stop the action.

A sea area is a kind of room.
The Eastern Sea is a sea area.
Sea Area 1 is a sea area.
Sea Area 2 is a sea area.
Sea Area 3 is a sea area.
Sea Area 4 is a sea area.
Sea Area 5 is a sea area.
Sea Area 6 is a sea area.
Sea Area 7 is a sea area.
Sea Area 8 is a sea area.
Sea Area 9 is a sea area.
The printed name of Sea Area 1 is "Eastern Sea".
The printed name of Sea Area 2 is "Eastern Sea".
The printed name of Sea Area 3 is "Eastern Sea".
The printed name of Sea Area 4 is "Eastern Sea".
The printed name of Sea Area 5 is "Eastern Sea".
The printed name of Sea Area 6 is "Eastern Sea".
The printed name of Sea Area 7 is "Eastern Sea".
The printed name of Sea Area 8 is "Eastern Sea".
The printed name of Sea Area 9 is "Eastern Sea".
The description of a sea area is "An endless expanse of seawater stretches in every direction, with no clear landmarks to distinguish one part of the ocean from another. Gentle waves rise and fall beneath the open sky, while the distant horizon offers little indication of your current position. The surrounding waters appear much the same wherever you look, making it difficult to determine how far you have traveled or which direction you should take next.[if the player carries Amulet of the Deep][paragraph break]The deep blue gem set within your amulet begins to shine brilliantly, surrounding you with a gentle protective force. Curious, you reach down and touch the surface of the sea. To your astonishment, the water parts before your fingertips, never quite making contact with your skin. With the amulet's protection, you can now descend beneath the waves by going [bold type]down[roman type].[end if]".

Sea Area 1 is north of Eastern Sea.
Sea Area 3 is south of Eastern Sea.
Sea Area 4 is east of Sea Area 1.
Sea Area 7 is east of Sea Area 4.
Sea Area 8 is south of Sea Area 7.
Sea Area 9 is south of Sea Area 8.
Sea Area 6 is east of Sea Area 3.
Sea Area 8 is east of Mysterious Island.
Sea Area 2 is north of Sea Area 4.
Sea Area 5 is east of Sea Area 7.

Reef1 is a closed and scenery door.
Reef1 is south of Sea Area 4 and north of Mysterious Island.
Reef2 is a closed and scenery door.
Reef2 is east of Eastern Sea and west of Mysterious Island.
Reef3 is a closed and scenery door.
Reef3 is south of Mysterious Island and north of Sea Area 6.
Reef4 is a closed and scenery door.
Reef4 is east of Sea Area 6 and west of Sea Area 9.

Instead of going south in Sea Area 4:
	say "You notice reefs of various shapes and sizes scattered across your path. Unwilling to risk damaging your fishing boat against the sharp rocks, you decide to change course and find another way around them.";
Instead of going north in Mysterious Island:
	say "You notice reefs of various shapes and sizes scattered across your path. Unwilling to risk damaging your fishing boat against the sharp rocks, you decide to change course and find another way around them.";
Instead of going east in Eastern Sea:
	say "You notice reefs of various shapes and sizes scattered across your path. Unwilling to risk damaging your fishing boat against the sharp rocks, you decide to change course and find another way around them.";
Instead of going west in Mysterious Island:
	say "You notice reefs of various shapes and sizes scattered across your path. Unwilling to risk damaging your fishing boat against the sharp rocks, you decide to change course and find another way around them.";
Instead of going north in Sea Area 6:
	say "You notice reefs of various shapes and sizes scattered across your path. Unwilling to risk damaging your fishing boat against the sharp rocks, you decide to change course and find another way around them.";	
Instead of going south in Mysterious Island:
	say "You notice reefs of various shapes and sizes scattered across your path. Unwilling to risk damaging your fishing boat against the sharp rocks, you decide to change course and find another way around them.";
Instead of going east in Sea Area 6:
	say "You notice reefs of various shapes and sizes scattered across your path. Unwilling to risk damaging your fishing boat against the sharp rocks, you decide to change course and find another way around them.";	
Instead of going west in Sea Area 9:
	say "You notice reefs of various shapes and sizes scattered across your path. Unwilling to risk damaging your fishing boat against the sharp rocks, you decide to change course and find another way around them.";	

The description of Mysterious Island is "A small, secluded island in the middle of the vast ocean. Two coconut trees stand near the shore, their branches heavy with ripe fruit. Several small crab burrows are scattered across the sandy beach.
[if the isdefeated of Crab King is true][paragraph break]The island is now deserted. With its guardian gone, there is little reason to return to this place.[end if]
[if IslandRouteKnown is true][paragraph break]You now know the route back to the fishing village. You can enter [bold type]back to village[roman type] to sail there directly.[end if]"

The IslandRouteKnown is a truth state variable.
The IslandRouteKnown is false.
After going when the location is Mysterious Island and IslandRouteKnown is false:
	now IslandRouteKnown is true;
	say "[line break]You have now become familiar with the route between the island and the fishing village. Future voyages will be much easier, and the journey will pass without incident.";
	try looking;

Quick sailing to island is an action applying to nothing.
Understand "enter island" and "sail to island" and "go to island" as quick sailing to island.
Check quick sailing to island:
	if the location is not Coastal Fishing Village:
		say "You must be at the Coastal Fishing Village to use this route.";
		stop the action;
	if IslandRouteKnown is false:
		say "You have not yet discovered a reliable route to the island.";
		stop the action.
Carry out quick sailing to island:
	say "You are now familiar with the route to the island, and the voyage passes without incident.";
	now the player is in Mysterious Island.
	
Quick sailing to village is an action applying to nothing.
Understand "enter village" and "sail to village" and "back to village" as quick sailing to village.
Check quick sailing to village:
	if the location is not Mysterious Island:
		say "You must be on Mysterious Island to use this route.";
		stop the action;
	if IslandRouteKnown is false:
		say "You have not yet discovered a reliable route to the fishing village.";
		stop the action.
Carry out quick sailing to village:
	say "You are now familiar with the route to the fishing village, and the voyage passes without incident.";
	now the player is in Coastal Fishing Village.

The Underwater is a room.
The description of Underwater is "Far removed from the winds above, the waters are no longer restless and turbulent, but filled with an endless silence. As the depth increases, sunlight gradually fades, giving way to the scattered glimmers of light emitted by the marine creatures. Sometimes, enormous fish pass through the darkness, briefly disturbing the stillness of this hidden world.

Looking [bold type]down[roman type], an enormous chasm opens beneath you, its depths disappearing into endless darkness. Looking [bold type]up[roman type], the distant surface shimmers with the light of the open sky."
Instead of going down when the location is a sea area:
	if the player carries Amulet of the Deep:
		say "Protected by the amulet, you dive beneath the surface and descend into the depths of the sea.[paragraph break]";
		now the player is in Underwater;
	otherwise:
		say "You gaze into the seemingly bottomless sea and shudder. Without proper protection, it would be unwise to venture beneath the waves.";
Instead of going up in Underwater:
	say "You begin your ascent, following the trail of light toward the surface. As you break through the waves, the familiar coastline of the fishing village comes into view.[paragraph break]";
	now the player is in Coastal Fishing Village.

The Abyss of Desolation is below the Underwater.
The description of Abyss of Desolation is "A forgotten realm lies thousands of meters beneath the ocean surface, where nearly all traces of life have vanished. No coral forests or schools of fish remain, only a handful of pale worms and strange plankton drifting through the endless darkness. The barren ocean floor stretches like a wasteland, broken only by volcanic vents spewing clouds of scorching, sulfurous gas into the surrounding waters.

The only path out of this forsaken realm lies [bold type]above[roman type], toward the distant ocean surface.
[if the isdefeated of Dragon King is true][paragraph break]The abyss is now deserted. With its guardian gone, there is little reason to return to this place.[end if]".

Nether is a room.
The description of Nether is "At the very edge of time lies a realm of fractured void. Beyond the small patch of solid ground beneath your feet, which serves as the only anchor surrounding the Demon King's seal, the fabric of space and time is in constant turmoil. Matter and light in the distance twist, shatter, and bleed into impossible geometries. The longer you stare into the shifting abyss, the more your mind reels, until a sudden wave of vertigo forces you to tear your gaze away and lock your focus back onto the ground beneath you."

Bedroom is a room.
The description of Bedroom is "You find yourself in your own cozy bedroom, wrapped in a familiar sense of warmth. Sunlight filters through the curtains and spills across your bedsheets, while leaf shadows sway gently in the outside breeze. Your computer still rests quietly on the desk by the window, its screen displaying the date: November 22, 2026."

[Global Default]
The advance time rule is not listed in any rulebook.
The block asking rule is not listed in the check asking it about rulebook.

Instead of dropping something:
	say "You should keep your belongings with you."
Instead of putting something on something:
	say "You should keep your belongings with you."
Instead of inserting something into something:
	say "You should keep your belongings with you."
Instead of giving something to someone:
	say "You should keep your belongings with you."
Instead of eating something:
	say "You should not consume your items recklessly."
Instead of throwing something at something:
	say "You should keep your belongings with you."

Definition: a direction (called X) is Navigable if the room X from the location is a room.
Instead of going nowhere:
	if the location is Nether:
		say "Every direction outside the seal's immediate perimeter dissolves into twisting distortion. There is no path forward, only the chaotic pull of the void.";
	otherwise if the location is Lost Desert and the player do not carry Compass:
		say "You lose your way amid the raging sandstorm. When you finally open your eyes, you find yourself back at the small oasis.";
	otherwise if the location is a sea area:
		say "Venturing too far beyond familiar waters, your boat is swept into a powerful ocean current. Despite your attempts to steer it, the vessel remains at the mercy of the waves, drifting helplessly until the current finally begins to weaken. As the boat comes to a gentle stop, the familiar pier of the Coastal Fishing Village comes into view.";
		now the player is in Coastal Fishing Village;
	otherwise if the location is the Armorer's Workshop:
		say "You are inside the armorer's workshop. The only way out is to return to the Southern District by typing [bold type]exit workshop[roman type].";
	otherwise if the location is the Drunken Griffin Tavern or the location is TavernSouth:
		say "You are inside the tavern. The only way out is to return to the Southeastern District by typing [bold type]exit tavern[roman type].";
	otherwise if the location is Arena:
		say "You are standing on the arena floor, surrounded by cheering spectators. If you wish to leave, type [bold type]exit arena[roman type]. However, withdrawing from the current challenge will count as a defeat, and you will receive no reward for it.";
	otherwise:
		let X be the list of Navigable Directions;
		say "You try to walk [noun], but the voice of Aeloria echoes in your ears, 'There's no way to this place. How about going [bold type][X][roman type]?'";
	stop the action.

Bamboo Scroll is a thing carried by player.
The print standard inventory rule is not listed in the carry out taking inventory rules.
found is a truth state variable.
Carry out taking inventory:
	say "You open your backpack, finding everything neatly arranged inside.[line break]";
	let found be false;
	say "[bold type]Weapons:[roman type][line break]";
	repeat with item running through things carried by the player:
		if item is a weapon and item is not Bamboo Scroll:
			say "    [printed name of item][line break]";
			now found is true;
	if found is false:
		say "    (nothing)[line break]";
	now found is false;
	say "[bold type]Armor:[roman type][line break]";
	repeat with item running through things carried by the player:
		if item is an armor and item is not Bamboo Scroll:
			say "    [printed name of item][line break]";
			now found is true;
	if found is false:
		say "    (nothing)[line break]";
	now found is false;
	say "[bold type]Materials:[roman type][line break]";
	repeat with item running through things carried by the player:
		if item is a material and item is not Bamboo Scroll:
			say "    [printed name of item] * [stack count of item][line break]";
			now found is true;
	if found is false:
		say "    (nothing)[line break]";
	now found is false;
	say "[bold type]Quest Items:[roman type][line break]";
	repeat with item running through things carried by the player:
		if item is not a weapon and item is not an armor and item is not a material and item is not Bamboo Scroll:
			say "    [printed name of item][line break]";
			now found is true;
	if found is false:
		say "    (nothing)[line break]";

Rule for printing a locale paragraph about something (called target):
	if the target is Match Girl and the target is not mentioned:
		if MatchGirlVisitCount is 1:
			say "Crouched near a quiet corner is [bold type]Match Girl[roman type], wrapped in a thin red coat with bare feet on the cold ground. She shivers violently in the wind, holding her small cloth bag tightly against her chest.";
			now the target is mentioned;
		otherwise if MatchGirlVisitCount is 2:
			say "[bold type]Match Girl[roman type] sits huddled against the corner, her face turning pale as the chill deepens. Three burnt out matchsticks lie scattered near her bare feet.";
			now the target is mentioned;
		otherwise if MatchGirlVisitCount is 3:
			say "Nearly curled into herself in the cold is [bold type]Match Girl[roman type], looking pale and weak as hypothermia sets in. A whole box worth of burnt out matchsticks lies littered across the ground around her.";
			now the target is mentioned;
	otherwise if the target is Dealer and the target is not mentioned:
		say "Standing behind the gaming tables is [bold type]Dealer[roman type], who watches the guests with a sly smile.";
		now the target is mentioned;
	otherwise if the target is Demon King and the target is not mentioned:
		say "At the heart of the Nether stands a towering white cross holding the [bold type]Demon King[roman type] in place. Heavy golden chains reach from the cross to bind both of his wrists. One chain around his right wrist is already shattered while deep fractures spiderweb across the links on his left. Swirling flames of dark violet and black gnaw at the last chain and the weakening seal. His eyes burn with centuries of rage and resentment from countless years in confinement.";
		now the target is mentioned;
	otherwise if the target is Aeloria and the target is not mentioned:
		say "Floating near the center of the temple is [bold type]Aeloria[roman type]. She looks toward you with a welcoming expression, as though she has been waiting for your arrival. You may [bold type]talk to her[roman type] to learn more about your mission and continue your journey, or [bold type]ask her[roman type] about the world, its history, and how to navigate this unfamiliar place.";
		now the target is mentioned;
	otherwise if the location is Arena and the target is a boss and the target is not mentioned:
		say "Your opponent, [bold type][the target][roman type], stands before you, ready to fight.";
		now the target is mentioned;
	otherwise if the target is a boss and the isdefeated of the target is false and the target is not mentioned:
		say "There stands [bold type][the target][roman type], the undisputed ruler of this territory.";
		now the target is mentioned;
	otherwise if the target is not a boss and the target is a monster and the target is not mentioned:
		let description choice be a random number from 1 to 3;
		let monster-list be a list of monsters;
		repeat with M running through things in the location:
			if M is a monster:
				add M to monster-list;
		let monster-count be the number of entries in monster-list;
		if description choice is 1:
			say "You catch sight of ";
		otherwise if description choice is 2:
			say "Not far from you, ";
		otherwise:
			say "Your attention is drawn to ";
		repeat with N running from 1 to monster-count:
			if N is greater than 1:
				if N is the monster-count:
					say " and ";
				otherwise:
					say ", ";
			say "[bold type][entry N of monster-list][roman type]";
			now entry N of monster-list is mentioned;
		if description choice is 1:
			say " lurking nearby. Their presence suggests that this place may not be as peaceful as it first appeared.";
		otherwise if description choice is 2:
			say " wandering about. You would be wise to keep an eye on them.";
		otherwise:
			say ", whose presence hints at the dangers lurking within this land.";
	otherwise if the target is a person and the target is not the player and the target is not mentioned:
		let character-list be a list of persons;
		repeat with character running through things in the location:
			if character is a person and character is not the player and character is not traveler and character is not guest and character is not merchant and character is not shopper:
				add character to character-list;
		let character-count be the number of entries in character-list;
		say "You notice ";
		repeat with N running from 1 to character-count:
			if N is greater than 1:
				if N is the character-count:
					say " and ";
				otherwise:
					say ", ";
			say "[bold type][entry N of character-list][roman type]";
			now entry N of character-list is mentioned;
		say " nearby. They seem approachable, and perhaps a friendly conversation could reveal something interesting.";
	otherwise:
		stop the action;

Looking around is an action applying to nothing.
Understand "look around" as looking around.
Carry out looking around:
	try looking.
	
Understand "load" as restoring the game.

[Player]
Player has a number called HP.
Player has a number called ATK.
Player has a number called DEF.

The HP of the player is 100.
The ATK of the player is 15.
The DEF of the player is 5.

Instead of examining yourself:
	say "You close your eyes for a moment and turn your attention inward, guiding the divine power bestowed upon you by the Goddess through your body. A gentle warmth spreads across your limbs as the blessing begins to resonate with your very being. Your physical capabilities are translated into visible figures, revealing the true extent of your strength.[paragraph break]";
	say "[bold type]Your Attributes[roman type][line break]";
	say "HP: [HP of the player][line break]";
	say "ATK: [ATK of the player][line break]";
	say "DEF: [DEF of the player][paragraph break]";
	say "[bold type]You Are Equipping[roman type][line break]";
	say "Weapon: [equipped weapon][line break]";
	say "Armor: [equipped armor][paragraph break]";
	say "[bold type]Current Main Quest[roman type][line break]";
	if MainQuestStage is 1:
		say "Speak with Aeloria to learn why you have been brought to this world.";
	otherwise if MainQuestStage is 2:
		say "Travel to the four distant realms and defeat their guardians to recover the fragments of the sacred sword.";
	otherwise if MainQuestStage is 3:
		say "All four fragments have been collected. Return to the Central Temple and speak with Aeloria.";
	otherwise if MainQuestStage is 4:
		say "Make your final preparations, then speak with Aeloria to travel to the Nether.";
	otherwise if MainQuestStage is 5:
		say "Defeat the Demon King and put an end to the darkness threatening the Four Realms!";
	otherwise if MainQuestStage is 6:
		say "The Four Realms are safe once more. Enjoy your freedom and explore the world at your leisure.";

The player's gold is a number variable.
The player's gold is 100.

After taking inventory:
	say "You have [bold type]Gold * [player's gold][roman type].[line break]".

[Equipment System]
A weapon is a kind of thing.
An armor is a kind of thing.

A weapon has a number called HP.
A weapon has a number called ATK.
A weapon has a number called DEF.

An armor has a number called HP.
An armor has a number called ATK.
An armor has a number called DEF.

The equipped weapon is an object variable.
The equipped weapon is nothing.
The equipped armor is an object variable.
The equipped armor is nothing.

Equipping is an action applying to one thing.
Understand "equip [something]" and "wear [something]" and "put on [something]" as equipping.
Instead of wearing something:
	try equipping the noun.
Check equipping:
	if the noun is not a weapon and the noun is not an armor:
		say "The [noun] cannot be equipped." instead;
	if the noun is not carried by the player:
		say "You do not have the [noun]." instead.
Carry out equipping:
	if the noun is a weapon:
		equip weapon the noun;
	otherwise:
		equip armor the noun.

To equip weapon (item - a weapon):
	if the equipped weapon is nothing:
		increase the ATK of the player by the ATK of item;
		increase the HP of the player by the HP of item;
		increase the DEF of the player by the DEF of item;
		now the equipped weapon is item;
		say "You equipped the [item].";
	otherwise if the noun is the equipped weapon or the noun is the equipped armor:
		say "The [noun] is already equipped." instead;
	otherwise:
		say "Your weapon slot is already occupied by the [equipped weapon]. Try to [bold type]replace[roman type] it [bold type]with[roman type] [item].".
To equip armor (item - an armor):
	if the equipped armor is nothing:
		increase the ATK of the player by the ATK of item;
		increase the HP of the player by the HP of item;
		increase the DEF of the player by the DEF of item;
		now the equipped armor is item;
		say "You equipped the [item].";
	otherwise:
		say "Your armor slot is already occupied by the [equipped armor]. Try to [bold type]replace[roman type] it [bold type]with[roman type] [item].".


Unequipping is an action applying to one thing.
Understand "unequip [something]" and "take off [something]" as unequipping.
Instead of taking off something:
	try unequipping the noun.
Check unequipping:
	if the noun is not a weapon and the noun is not an armor:
		say "The [noun] cannot be unequipped." instead;
	if the noun is not the equipped armor and the noun is not the equipped weapon:
		say "The [noun] is not currently equipped." instead.
Carry out unequipping:
	if the noun is a weapon:
		unequip weapon the noun;
	otherwise:
		unequip armor the noun.
	
To unequip weapon (item - a weapon):
	decrease the ATK of the player by the ATK of the item;
	decrease the HP of the player by the HP of the item;
	decrease the DEF of the player by the DEF of the item;
	say "You unequipped the [item].";
	now the equipped weapon is nothing;
To unequip armor (item - an armor):
	decrease the ATK of the player by the ATK of the item;
	decrease the HP of the player by the HP of the item;
	decrease the DEF of the player by the DEF of the item;
	say "You unequipped the [item].";
	now the equipped armor is nothing;
	

Changing it with is an action applying to two things.
Understand "change [something] with [something]" and "swap [something] with [something]" and "replace [something] with [something]" as changing it with.
Check changing it with:
	if the noun is the second noun:
		say "The [noun] is already equipped. No replacement is needed." instead;
	if the noun is a weapon:
		if the second noun is not a weapon:
			say "A weapon can only be replaced with another weapon." instead;
		if the noun is not the equipped weapon:
			say "The [noun] is not currently equipped." instead;
		if the second noun is not carried by the player:
			say "You do not have [the second noun]." instead;
	otherwise if the noun is an armor:
		if the second noun is not an armor:
			say "Armor can only be replaced with another piece of armor." instead;
		if the noun is not the equipped armor:
			say "The [noun] is not currently equipped." instead;
		if the second noun is not carried by the player:
			say "You do not have [the second noun]." instead;
	otherwise:
		say "You cannot change that item." instead.
Carry out changing it with:
	if the noun is a weapon:
		change weapon the noun with the second noun;
	otherwise:
		change armor the noun with the second noun.
	
To change weapon (item - a weapon) with (item2 - a weapon):
	decrease the ATK of the player by the ATK of item;
	decrease the HP of the player by the HP of item;
	decrease the DEF of the player by the DEF of item;
	increase the ATK of the player by the ATK of item2;
	increase the HP of the player by the HP of item2;
	increase the DEF of the player by the DEF of item2;
	now the equipped weapon is item2;
	say "You replaced the [item] with the [item2]."
To change armor (item - an armor) with (item2 - an armor):
	decrease the ATK of the player by the ATK of item;
	decrease the HP of the player by the HP of item;
	decrease the DEF of the player by the DEF of item;
	increase the ATK of the player by the ATK of item2;
	increase the HP of the player by the HP of item2;
	increase the DEF of the player by the DEF of item2;
	now the equipped armor is item2;
	say "You replaced the [item] with the [item2].".

[Weapon]
Bone Dagger is a weapon.
The description of Bone Dagger is "A simple dagger crafted from the sharpened tusk of a wild beast. Its crude but sturdy blade is secured to a small handle with leather bindings.[bold type][line break]ATK: [ATK of the Bone Dagger][roman type]".
The ATK of Bone Dagger is 8.

Beginner's Sword is a weapon.
The description of Beginner's Sword is "A standard-issue sword manufactured in the kingdom's capital. Lightweight and easy to handle, it is well suited for beginners.[bold type][line break]ATK: [ATK of the Beginner's Sword][roman type]".
The ATK of Beginner's Sword is 14.

Iron Sword is a weapon.
The description of Iron Sword is "A sturdy iron blade with a simple leather-wrapped hilt.[bold type][line break]ATK: [ATK of the Iron Sword][roman type]".
The ATK of Iron Sword is 18.

Iron Axe is a weapon.
The description of Iron Axe is "A sturdy axe forged from solid iron, fitted with a reinforced wooden handle. Its heavy blade is designed to cut through thick wood and dense vegetation with ease. Unlike ordinary weapons, this axe is strong enough to break through the tough thorny bushes blocking the deeper parts of the forest, opening a path to places otherwise beyond reach.[bold type][line break]ATK: [ATK of Iron Axe][roman type]".
The ATK of Iron Axe is 16.

Enchanted Sword is a weapon.
The description of Enchanted Sword is "A roughly crafted sword infused with magical energy. Its blade is decorated with imitation patterns, while faint magical runes barely shimmer along its surface.[bold type][line break]ATK: [ATK of Enchanted Sword][roman type]".
The ATK of Enchanted Sword is 25.

FairySword is a weapon.
The printed name of FairySword is "Fairy Sword".
Understand "Fairy Sword" and "fairy sword" as FairySword.
The description of FairySword is "A beautifully crafted sword infused with magical energy. Its elegant blade is decorated with delicate patterns, while magical runes shimmer along its surface.[bold type][line break]ATK: [ATK of FairySword][roman type]".
The ATK of FairySword is 30.

Guard's Lance is a weapon.
The description of Guard's Lance is "A standard-issue lance designed for the guards. Its long, tapered blade and hard, smoothly polished shaft give it excellent piercing power, allowing it to penetrate ordinary objects with ease.[bold type][line break]ATK: [ATK of Guard's Lance][roman type]".
The ATK of Guard's Lance is 32.

Tidepiercer is a weapon.
The description of Tidepiercer is "An entire swordfish, dried and preserved with salt, repurposed as a rather unusual weapon. Its hardened bill remains sharp enough to pierce unsuspecting enemies, while its stiff body makes for an unconventional handle. Who needs a proper spear when you have a salted fish?[bold type][line break]ATK: [ATK of Tidepiercer][roman type]".
The ATK of Tidepiercer is 37.

Cactus Club is a weapon.
The description of Cactus Club is "A massive club fashioned from a thick and sturdy piece of cactus. Its surface is covered in sharp spines, making it a particularly dangerous weapon capable of delivering devastating blows. Unfortunately, those same spines make it rather uncomfortable to hold, and even its wielder is not entirely safe from its prickly surface.[bold type][line break]HP: [HP of Cactus Club][line break]ATK: [ATK of Cactus Club][roman type]".
The HP of Cactus Club is -50.
The ATK of Cactus Club is 61.

Abyssbreaker is a weapon.
The description of Abyssbreaker is "A magnificent blue trident forged from a special alloy infused with toxins extracted from deep-sea monsters. Its three sharp prongs are exceptionally keen, while the reinforced metal grants the weapon remarkable strength and durability. When held, a subtle life force can be felt flowing within the weapon, as though it carries the vitality of the creatures from which it was forged.[bold type][line break]HP: [HP of Abyssbreaker][line break]ATK: [ATK of Abyssbreaker][roman type]".
The HP of Abyssbreaker is 35.
The ATK of Abyssbreaker is 68.

Holy Sword of Divine Judgment is a weapon.
Understand "holy sword" and "sword of judgement" and "divine sword" and "sword of divine" as Holy Sword of Divine Judgment.
The description of Holy Sword of Divine Judgment is "[italic type]'Forged from ancient, silver-white,[line break]Crowned with wings and crystal light.[line break]A living heartbeat burns within,[line break]Where mortal grasp and heavens join.[line break]Hold fast the hilt, and feel the grace—[line break]The wrath of gods in your embrace.'[roman type][bold type][line break]HP: [HP of Holy Sword of Divine Judgment][line break]ATK: [ATK of Holy Sword of Divine Judgment][line break]DEF: [DEF of Holy Sword of Divine Judgment][roman type]".
The HP of Holy Sword of Divine Judgment is 75.
The ATK of Holy Sword of Divine Judgment is 83.
The DEF of Holy Sword of Divine Judgment is 12.

Developer's Sword is a weapon.
The ATK of Developer's Sword is 9999.
The HP of Developer's Sword is 9999.
The DEF of Developer's Sword is 9999.

[Armor]
Leather Armor is an armor.
The description of Leather Armor is "A basic set of armor made from thick wolf hides carefully treated and stitched together. Though it offers limited protection compared to metal armor, its lightweight construction allows for easy movement without sacrificing too much defense.[bold type][line break]HP: [HP of Leather Armor][line break]DEF: [DEF of Leather Armor][roman type]".
The HP of Leather Armor is 30.
The DEF of Leather Armor is 5.

Beginner's Armor is an armor.
The description of Beginner's Armor is "A standard-issue suit of armor manufactured in the kingdom's capital. Lightweight and comfortable to wear, it is well suited for beginners.[bold type][line break]HP: [HP of Beginner's Armor][line break]DEF: [DEF of Beginner's Armor][roman type]".
The HP of Beginner's Armor is 60.
The DEF of Beginner's Armor is 8.

Iron Armor is an armor.
The description of Iron Armor is "A set of solid iron armor designed to protect its wearer from ordinary weapons.[bold type][line break]HP: [HP of the Iron Armor][line break]DEF: [DEF of the Iron Armor][roman type]".
The HP of Iron Armor is 70.
The DEF of Iron Armor is 10.

Enchanted Robe is an armor.
The description of Enchanted Robe is "A roughly woven robe made from coarse spider silk. Its fabric is decorated with imitation patterns, and a faint magical glow can be seen running through its fibers.[bold type][line break]HP: [HP of Enchanted Robe][line break]DEF: [DEF of Enchanted Robe][roman type]".
The HP of Enchanted Robe is 120.
The DEF of Enchanted Robe is 15.

FairyRobe is an armor.
The printed name of FairyRobe is "Fairy Robe".
Understand "Fairy Robe" and "fairy robe" as FairyRobe.
The description of FairyRobe is "An elegant robe woven from exceptionally fine magical threads. Its soft fabric is decorated with delicate patterns, and a magical glow can be seen running through its fibers.[bold type][line break]HP: [HP of FairyRobe][line break]DEF: [DEF of FairyRobe][roman type]".
The HP of FairyRobe is 144.
The DEF of FairyRobe is 18.

Improved Armor is an armor.
The description of Improved Armor is "A standard-issue suit of heavy armor designed for the guards. It covers the entire body and head while leaving only narrow openings for the eyes.[bold type][line break]HP: [HP of Improved Armor][line break]DEF: [DEF of Improved Armor][roman type]".
The HP of Improved Armor is 175.
The DEF of Improved Armor is 22.

Tide Warden is an armor.
The description of Tide Warden is "A sturdy suit of armor crafted from the enormous scales of a giant arapaima. Each scale has been carefully cleaned, shaped, and fitted together in overlapping layers, forming a protective shell. Its remarkable density offers excellent resistance against physical attacks, while the natural flexibility of the scales allows for comfortable movement.[bold type][line break]HP: [HP of Tide Warden][line break]DEF: [DEF of Tide Warden][roman type]".
The HP of Tide Warden is 203.
The DEF of Tide Warden is 25.

Crab Shell is an armor.
The description of Crab Shell is "An enormous crab shell of extraordinary hardness. Its thick, polished surface gleams with a deep red luster, so solid and unyielding that even the strongest weapons would struggle to leave a mark. Despite its massive size, it can be worn as remarkably durable armor, offering exceptional protection against physical attacks.[bold type][line break]HP: [HP of Crab Shell][line break]DEF: [DEF of Crab Shell][roman type]".
The HP of Crab Shell is 500.
The DEF of Crab Shell is 99.

Sand Guardian is an armor.
The description of Sand Guardian is "A suit of dark armor crafted from the hardened shells of desert scarabs, with layers of vulture feathers carefully arranged across its surface. Its imposing black exterior gives it a solemn and dignified appearance, while the lightweight feathers allow for greater freedom of movement.[bold type][line break]HP: [HP of Sand Guardian][line break]DEF: [DEF of Sand Guardian][roman type]".
The HP of Sand Guardian is 409.
The DEF of Sand Guardian is 37.

Leviathan's Aegis is an armor.
The description of Leviathan's Aegis is "A formidable suit of armor fashioned from the remains of deep-sea creatures. Its outer surface is covered in overlapping layers of hardened scales, with jagged protrusions that can wound anyone who strikes against them. Beneath the scales lies a flexible layer of resilient tissue, providing both protection and freedom of movement. Forged to endure the crushing pressure of the deepest waters, this armor offers exceptional protection to its wearer.[bold type][line break]HP: [HP of Leviathan's Aegis][line break]ATK: [ATK of Leviathan's Aegis][line break]DEF: [DEF of Leviathan's Aegis][roman type]".
The HP of Leviathan's Aegis is 715.
The ATK of Leviathan's Aegis is 5.
The DEF of Leviathan's Aegis is 53.

[Material]
A material is a kind of thing.
A material has a number called stack count.
A material has a number called sell value.

To obtain (item - a material):
	if the player carries item:
		increase the stack count of item by 1;
	otherwise:
		now the stack count of item is 1;
		now the player carries item;
		
Gel is a material.
The description of Gel is "A lump of translucent green gel collected from the remains of a Slime. It has a thick, sticky texture and a faintly shimmering surface.[line break][bold type]Sell Value: Gold * [sell value of Gel][roman type]".
The sell value of Gel is 5.

WolfHide is a material.
The printed name of WolfHide is "Wolf Hide".
Understand "Wolf Hide" and "Wolf hide" and "wolf hide" and "hide" as WolfHide.
The description of WolfHide is "A thick pelt taken from a wild wolf. Its coarse gray fur provides decent protection against cold weather, making it a useful material for crafting clothing and light armor.[line break][bold type]Sell Value: Gold * [sell value of WolfHide][roman type]".
The sell value of WolfHide is 13.

Tusk is a material.
The description of Tusk is "A large, curved tusk taken from a wild boar. Its surface is hard and slightly worn from years of use.[line break][bold type]Sell Value: Gold * [sell value of Tusk][roman type]".
The sell value of Tusk is 17.

Tough Branch is a material.
The description of Tough Branch is "A sturdy branch collected from a Treant. Despite its woody appearance, it is remarkably tough and resistant to breaking.[line break][bold type]Sell Value: Gold * [sell value of Tough Branch][roman type]".
The sell value of Tough Branch is 20.

Magic Dust is a material.
The description of Magic Dust is "A small quantity of sparkling powder left behind by a fairy. It glimmers with a faint magical light, and tiny particles seem to drift above its surface even when left undisturbed.[line break][bold type]Sell Value: Gold * [sell value of Magic Dust][roman type]".
The sell value of Magic Dust is 200.

Iron Ore is a material.
The description of Iron Ore is "A piece of rough ore containing a considerable amount of iron. Its dark, rugged surface is marked with uneven edges and faint metallic streaks.[line break][bold type]Sell Value: Gold * [sell value of Iron Ore][roman type]".
The sell value of Iron Ore is 30.

Silver Ore is a material.
The description of Silver Ore is "A piece of ore containing traces of pure silver. Its smooth, grayish surface reflects light with a subtle metallic sheen.[line break][bold type]Sell Value: Gold * [sell value of Silver Ore][roman type]".
The sell value of Silver Ore is 50.

Gold Ore is a material.
The description of Gold Ore is "A piece of ore containing traces of pure gold. Its rugged surface is scattered with bright golden veins that shimmer under the light.[line break][bold type]Sell Value: Gold * [sell value of Gold Ore][roman type]".
The sell value of Gold Ore is 120.

Spider Silk is a material.
The description of Spider Silk is "A bundle of incredibly fine yet durable threads collected from a giant spider's web. Despite its delicate appearance, the silk is remarkably strong and flexible.[line break][bold type]Sell Value: Gold * [sell value of Spider Silk][roman type]".
The sell value of Spider Silk is 45.

Sharp Bill is a material.
The description of Sharp Bill is "A long, pointed bill taken from a swordfish. Its surface is exceptionally hard and its tip remains remarkably sharp, even after being separated from the creature.[line break][bold type]Sell Value: Gold * [sell value of Sharp Bill][roman type]".
The sell value of Sharp Bill is 48.

Giant Scales are a material.
The description of Giant Scales is "A collection of enormous scales taken from a giant arapaima. Each scale is thick and remarkably durable, with a layered structure that provides excellent resistance against physical impacts.[line break][bold type]Sell Value: Gold * [sell value of Giant Scales][roman type]".
The sell value of Giant Scales is 42.

VultureFeather is a material.
The printed name of VultureFeather is "Vulture Feather".
Understand "feather" and "vulture feather" as VultureFeather.
The description of VultureFeather is "A large feather collected from a desert vulture. Its dark surface is covered in fine, tightly arranged barbs, making it both lightweight and surprisingly durable.[line break][bold type]Sell Value: Gold * [sell value of VultureFeather][roman type]".
The sell value of VultureFeather is 80.

ScarabShell is a material.
The printed name of ScarabShell is "Scarab Shell".
Understand "scarab shell" as ScarabShell.
The description of ScarabShell is "A thick and sturdy shell collected from a defeated scarab. Its curved surface is covered in a dark metallic coating, providing remarkable resistance against physical impacts.[line break][bold type]Sell Value: Gold * [sell value of ScarabShell][roman type]".
The sell value of ScarabShell is 96.

Cactus Segment is a material.
The description of Cactus Segment is "A thick section of cactus collected from a cactus monster. Its tough green outer skin is covered in sharp spines, while the interior contains dense, moisture-rich tissue.[line break][bold type]Sell Value: Gold * [sell value of Cactus Segment][roman type]".
The sell value of Cactus Segment is 75.

Angler Lure is a material.
The description of Angler Lure is "A glowing organ taken from a defeated Mirage Angler. Despite being removed from its original body, it continues to emit an eerie light.[line break][bold type]Sell Value: Gold * [sell value of Angler Lure][roman type]".
The sell value of Angler Lure is 133.

Void Membrane is a material.
The description of Void Membrane is "A piece of tough, translucent skin taken from an Abyssal Worm. Its surface is covered in a thick, sticky substance that clings stubbornly to anything it touches.[line break][bold type]Sell Value: Gold * [sell value of Void Membrane][roman type]".
The sell value of Void Membrane is 140.

Venomspike Tendril is a material.
The description of Venomspike Tendril is "A long tentacle collected from an Eldritch Gossamer. Its surface is covered in numerous sharp venomous barbs, which retain their poisonous properties even after being detached.[line break][bold type]Sell Value: Gold * [sell value of Venomspike Tendril][roman type]".
The sell value of Venomspike Tendril is 147.

[Quest Items]
Blade Fragment is a thing.
Hilt Fragment is a thing.
Crossguard Fragment is a thing.
Divine Core is a thing.
Understand "blade" and "Blade" as Blade Fragment.
Understand "hilt" and "Hilt" as Hilt Fragment.
Understand "crossguard" and "Crossguard" as Crossguard Fragment.
Understand "core" and "Core" as Divine Core.
The description of Blade Fragment is "A broken section of an ancient sword blade, forged from an unknown silver-white metal. Despite the damage, its edge remains remarkably sharp, while its polished surface reflects light with an unusual brilliance. Even after countless years, the blade shows no signs of rust or decay."
The description of Hilt Fragment is "A fragment of an ancient sword hilt, crafted with remarkable precision. Its worn surface bears subtle marks left by countless years of use, suggesting that it was once held by a great warrior. Though its original grip has long since disappeared, the remaining structure still feels sturdy and well-balanced."
The description of Crossguard Fragment is "A fragment of an ornate sword guard, shaped like a pair of wings extending from either side of its center. Its elegant silver-white structure curves outward, resembling the outstretched wings of a celestial bird. Though broken, its unusual design remains graceful and unmistakable."
The description of Divine Core is "A mysterious crystal containing an immense source of divine energy. A brilliant light pulses deep within its translucent surface, growing brighter and dimmer like a living heartbeat. Even without the rest of the sword, the crystal radiates a powerful presence that can be felt from a distance."

Fishing Boat is a thing.
Understand "fish boat" and "boat" as Fishing Boat.
The description of Fishing Boat is "A sturdy fishing boat that has been carefully repaired and reinforced. Though modest in size, it is well suited for traveling across the open sea."

Treasure Map is a thing.
Understand "map" as Treasure map.
The description of Treasure Map is "A yellowed piece of parchment covered in dried ink. The map depicts the rough outline of an island, with a large red cross marking a particular spot. Beneath the drawing, a single line of cryptic letters reads [bold type]ENEESW[roman type]. You stare at the strange markings for a while, but they make little sense to you. Feeling rather cheated, you shake your head and carefully fold the map before putting it away."

Arena Champion Certificate is a thing.
Understand "Certificate" as Arena Champion Certificate.
The description of Arena Champion Certificate is "A certificate bearing your portrait and personal registration details. Three golden stars adorn its surface, each representing one of the three formidable challengers you have defeated and their recognition of your strength. This certificate stands as a testament to your skill and achievement."

Compass is a thing.
The description of Compass is "An elegant compass designed in the shape of a pocket watch. Wherever its owner may wander, the delicate silver needle always points south, offering guidance to travelers who have lost their way."

Amulet of the Deep is a thing.
Understand "amulet" as Amulet of the Deep.
The description of Amulet of the Deep is "A precious necklace obtained from the Pharaoh's collection. A deep blue gem is set into its golden pendant, radiating a mysterious connection to the waters. Its unusual affinity with the sea may grant its wearer the ability to breathe beneath the surface."

Box of Matches is a thing.
Understand "matches" and "match" as Box of Matches.
The description of Box of Matches is "A small box of matches enclosed in a red cardboard sleeve. A gentle strike is all it takes to produce a bright, warm flame. Having just been taken from the little girl's arms, the box still seems to retain a trace of her warmth."

Ancient Fragment I is a thing in Central Temple.
Ancient Fragment I is undescribed.
Understand "fragment I" or "fragment 1" or "ancient fragment 1" as Ancient Fragment I.
The description of Ancient Fragment I is "A yellowed bamboo scroll carved with quiet, enduring characters. Its edge suggests it once formed part of a complete old volume."
After taking Ancient Fragment I:
	say "You carefully take down the bamboo scroll and store it in your inventory.";
	say "You gained [bold type]Ancient Fragment I[roman type]!";
Instead of examining Ancient Fragment I:
	if the player carries the Ancient Fragment I:
		say "[italic type]Old bindings grew loose, and chill air from the deep abyss crept through the cracks. Distant villages often heard low growls at midnight, while wild plants touched by dark breath kept a scorched hue for a long time.

High on a cliff, the white fox stood in the wind, her tail tip brushing across the frost. No blood marked her claws, only a few strands of silver fur scattered by the wind into the chasm. People only saw a feared omen beneath the Demon King, yet none knew she often watched mortal lights in silence late at night.[roman type]";
	otherwise:
		say "[description of Ancient Fragment I]";

Ancient Fragment II is a thing in Southeastern District.
Ancient Fragment II is undescribed.
Understand "fragment II" or "fragment 2" or "ancient fragment 2" as Ancient Fragment II.
The description of Ancient Fragment II is "A yellowed bamboo scroll carved with quiet, enduring characters. Its edge suggests it once formed part of a complete old volume."
After taking Ancient Fragment II:
	say "You stand on your tiptoes and take down the scroll from the eaves.";
	say "You gained [bold type]Ancient Fragment II[roman type]!";
Instead of examining Ancient Fragment II:
	if the player carries the Ancient Fragment II:
		say "[italic type]Clashes broke out beyond the woods. She defied the Demon King's command to shield villagers at the foot of the mountain, only to be ambushed by her own kind on the way back. When the white fox fell into the deep forest, her snow-white fur was already stiff with dark red frost, and she lay beneath the bamboo roots almost without a sound.

The swordsman living in seclusion did not draw his blade. He fetched spring water to melt the frost, fed bitter herbs from his fingertips, and stayed beside her day after day. As her wounds eased, she remained in the woods in the shape of a woman in white. At dawn she watched dew slide along bamboo tips, and by afternoon she watched him test his edge in silence, speaking little while her gaze stayed gentle.

On a cold moonlit night, each took one half of a twin fish jade. One half bore the small inscription 'Devoted for One Life', and the other bore the small inscription 'Brief Fate Across Three Lives'. They fastened them to their waists and said nothing more.[roman type]";
	otherwise:
		say "[description of Ancient Fragment II]";

Ancient Fragment III is a thing in Coastal Fishing Village.
Ancient Fragment III is undescribed.
Understand "fragment III" or "fragment 3" or "ancient fragment 3" as Ancient Fragment III.
The description of Ancient Fragment III is "A yellowed bamboo scroll carved with quiet, enduring characters. Its edge suggests it once formed part of a complete old volume."
After taking Ancient Fragment III:
	say "You lower your head, roll up the unrolled bamboo scroll, and place it into your inventory.";
	say "You gained [bold type]Ancient Fragment III[roman type]!";
Instead of examining Ancient Fragment III:
	if the player carries the Ancient Fragment III:
		say "[italic type]On a late autumn night, chains deep underground shuddered with a heavy roar. The Demon King's power surged as he broke free, and an unseen call pierced the forest mist straight to her life force.

She opened her eyes from sleep with a slight frown, her fingers brushing the jade at her waist. If she stayed longer, the Demon King's cruelty and hunger would sweep the land, turning this quiet bamboo grove and wooden cabin into ash.

In the coldest hour before dawn, she stood by the door and looked once at the sleeping swordsman. Then she stepped quietly into the frost mist, her tread not stirring half a bamboo leaf. When the swordsman pushed the door open, only a cup of cold tea and a fallen dry leaf remained on the stone table.[roman type]";
	otherwise:
		say "[description of Ancient Fragment III]";

Ancient Fragment IV is a thing in Forgotten Road.
Ancient Fragment IV is undescribed.
Understand "fragment IV" or "fragment 4" or "ancient fragment 4" as Ancient Fragment IV.
The description of Ancient Fragment IV is "A yellowed bamboo scroll carved with quiet, enduring characters. Its edge suggests it once formed part of a complete old volume."
After taking Ancient Fragment IV:
	say "You pick up the bamboo scroll from the pile of debris and lightly blow away the sand and dust covering it.";
	say "You gained [bold type]Ancient Fragment IV[roman type]!";
Instead of examining Ancient Fragment IV:
	if the player carries the Ancient Fragment IV:
		say "[italic type]War swept across the southern wastes as the Demon King entered the mortal world, swallowing cities in dark tides and bringing ruin to the living. Although the swordsman lived apart in the deep woods, he had no heart of stone. Seeing the realm on the brink, he unsealed his long-rested sword and marched south with the hero and the goddess against the Demon King.

Across the southern sand sea, fierce winds whipped up golden dust while heavy cavalry charged and blades rang out. Fighting through the chaos of enemy lines, the swordsman suddenly saw a giant white fox bound out of the sand cloud. Her silver tail trailed over drifting sand and her red eyes looked cold, driving nearby soldiers back.

Just as his blade was about to rise, a gust parted the silver fur along her neck. Lunar Jade caught the desert wind, and the swordsman's breath stopped. Her cold red eyes met his gaze and gave a faint tremor amid the flying sand.[roman type]";
	otherwise:
		say "[description of Ancient Fragment IV]";

Ancient Fragment V is a thing in Cemetery.
Ancient Fragment V is undescribed.
Understand "fragment V" or "fragment 5" or "ancient fragment 5" as Ancient Fragment V.
The description of Ancient Fragment V is "A yellowed bamboo scroll carved with quiet, enduring characters. Its edge suggests it once formed part of a complete old volume."
After taking Ancient Fragment V:
	say "You pick up a fragment scroll from before the gravestone carved with the image of a fox.";
	say "You gained [bold type]Ancient Fragment V[roman type]!";
Instead of examining Ancient Fragment V:
	if the player carries the Ancient Fragment V:
		say "[italic type]The Demon King's will pressed upon her body, driving her to lunge at the one before her. She let out a sharp cry and darted toward him like lightning, fierce on the surface yet leaving every opening bare before his edge.

The swordsman's wrist sank slightly, though his long blade could scarcely be checked. The instant the point touched her silver fur, she let go of her spirit power and transformed back into the slight, pale woman from the bamboo grove, stepping half a pace forward into the cold steel.

As the long blade pierced her chest, a wave of shock washed over the swordsman. His strike had clearly aimed away from any fatal spot, meant only to turn her aside rather than take her life. Yet she only drew him gently into her arms and held him tight, letting the blade sink deeper through her chest as she left a tender, lingering kiss upon his bloodstained, split lips. Deep crimson soaked into the yellow sand, and then she faded like drifting sand. Lunar Jade slipped down and was quickly swept into the ancient battlefield by hooves and shifting sand.[roman type]";
	otherwise:
		say "[description of Ancient Fragment V]";

Ancient Fragment VI is a thing in Bamboo Grove.
Ancient Fragment VI is undescribed.
Understand "fragment VI" or "fragment 6" or "ancient fragment 6" as Ancient Fragment VI.
The description of Ancient Fragment VI is "A yellowed bamboo scroll carved with quiet, enduring characters. Its edge suggests it once formed part of a complete old volume."
After taking Ancient Fragment VI:
	say "You pick up the bamboo scroll resting beside the tea ware on the table and place it into your inventory.";
	say "You gained [bold type]Ancient Fragment VI[roman type]!";
Instead of examining Ancient Fragment VI:
	if the player carries the Ancient Fragment VI:
		say "[italic type]The Demon King was defeated at last by the hero and the goddess and sealed once more within the dark Nether. Winds over the southern sand sea gradually grew still, and quiet returned to the mortal world.

The swordsman declined all honors, tucked Solar Jade into his robe, and walked alone back into the deep woods. Bamboo shadows still swayed, yet the door of the weathered cabin would not open again. He drove his long sword into the earth and sat cross-legged beside the stone where they once sat together, closing his eyes in silent waiting.

Seasons turned, fallen leaves covered his shoulders, the cabin grew more worn, and moss crept up his hem. One day mountain wind blew through the bamboo grove and his breath faded away. At last his spirit returned from longing, following old memory toward that white shadow.[roman type]";
	otherwise:
		say "[description of Ancient Fragment VI]";

Solar Jade is a thing in Bamboo Grove.
Solar Jade is undescribed.
Understand "solar" as Solar Jade.
The description of Solar Jade is "Half of a twin fish jade carved from warm, luminous jade, with a short red cord threaded through its top. Subtle amber threads drift across its smooth surface, catching soft light along the rounded edges. Fine lines trace the curve of a fish, and a line of small characters is carved quietly across its surface.[line break][italic type]'Devoted for One Life'[roman type]".
After taking Solar Jade:
	say "You lift the warm piece of jade from the flat meditation boulder and place it into your inventory.";
	say "You gained [bold type]Solar Jade[roman type]!";

Lunar Jade is a thing.
The description of Lunar Jade is "Half of a twin fish jade carved from cool, pale jade, with a short red cord threaded through its top. Subtle cloud veins drift across its smooth surface, catching faint light along the rounded edges. Fine lines trace the curve of a fish, and a line of small characters is carved quietly across its surface.[line break][italic type]'Brief Fate Across Three Lives'[roman type]".

[Monsters]
A monster is a kind of thing.
A monster has a number called HP.
A monster has a number called ATK.
A monster has a number called DEF.
A monster has a material called loot material.
A monster has a number called drop chance.
A monster has a number called minimum gold drop.
A monster has a number called maximum gold drop.

Instead of examining a monster (called target):
	if the target is Demon King:
		say "As you attempt to probe the Demon King with your divine insight, an overwhelming force suddenly strikes back, violently severing your connection. A deep, contemptuous voice echoes through your mind.[paragraph break]";
		say "[italic type]'Weak little insect. You are not worthy of even looking upon me.'[roman type]";
	otherwise if the target is First Challenger and ArenaStage is not 0:
		say "The challenger gives you a puzzled look. 'What are you staring at? I'm not the one you're supposed to be fighting right now.'";
	otherwise if the target is Second Challenger and ArenaStage is not 1:
		say "The challenger shakes his head. 'I'm not up next. You'll have to defeat the previous challenger first.'";
	otherwise if the target is Third Challenger and ArenaStage is not 2:
		say "The challenger crosses his arms. 'You haven't earned the right to face me yet. Defeat the other challengers first.'";
	otherwise if the target is a boss and the isdefeated of the target is true:
		say "You sense no trace of it here.";
	otherwise:
		if the location is Arena:
			say "You carefully study [the target], observing their stance, equipment, and every movement. Their appearance reveals much about their combat experience and fighting capabilities.[paragraph break]";
		otherwise:
			say "You focus your mind and channel the divine insight granted to you by the Goddess toward the [target]. A faint shimmer of divine energy surrounds the [target] as your consciousness penetrates its outer appearance, revealing the vital force and combat capabilities hidden within.[paragraph break]";
		say "[bold type][The target]'s Attributes[roman type][line break]";
		say "[The description of the target][line break]";
		say "HP: [HP of the target][line break]";
		say "ATK: [ATK of the target][line break]";
		say "DEF: [DEF of the target][line break]";
		if the target is not a boss:
			say "Loot: ";
			if the drop chance of the target > 0:
				say "[printed name of the loot material of the target] ([drop chance of the target]%), ";
			say "Gold ([minimum gold drop of the target]~[maximum gold drop of the target])".
	
Slime is a monster in Blossom Plains.
The description of Slime is "A small, gelatinous creature with a translucent green body. It slowly bounces across the grass, leaving a faint trail of sticky residue wherever it goes."
The HP of the Slime is 25.
The ATK of the Slime is 10.
The DEF of the Slime is 3.
The loot material of Slime is Gel.
The drop chance of Slime is 100.
The minimum gold drop of Slime is 5.
The maximum gold drop of Slime is 15.

Wolf is a monster in Blossom Plains.
The description of Wolf is "A wild wolf that roams the open grasslands in search of prey, with its thick gray fur and sharp teeth and claws."
The HP of the Wolf is 40.
The ATK of the Wolf is 13.
The DEF of the Wolf is 10.
The loot material of Wolf is WolfHide.
The drop chance of Wolf is 95.
The minimum gold drop of Wolf is 8.
The maximum gold drop of Wolf is 13.

Boar is a monster in Blossom Plains.
The description of Boar is "A sturdy beast with coarse brown fur and a pair of prominent tusks. When threatened, it lowers its head and charges at its opponent with considerable force."
The HP of the Boar is 70.
The ATK of the Boar is 15.
The DEF of the Boar is 12.
The loot material of Boar is Tusk.
The drop chance of Boar is 90.
The minimum gold drop of Boar is 11.
The maximum gold drop of Boar is 14.

Treant is a monster in Silent Forest.
The description of Treant is "An ancient creature resembling a towering tree. Its massive body is covered in rough bark, while thick branches extend from its limbs like twisted arms. Moss and vines grow across its wooden frame, making it difficult to distinguish from the surrounding trees at a distance."
The HP of the Treant is 149.
The ATK of the Treant is 20.
The DEF of the Treant is 16.
The loot material of Treant is Tough Branch.
The drop chance of Treant is 70.
The minimum gold drop of Treant is 21.
The maximum gold drop of Treant is 25.

Fairy is a monster in Silent Forest.
The description of Fairy is "A tiny, enchanting creature with delicate wings and a faint magical glow surrounding its body. It flutters gracefully between the trees, occasionally stopping to observe passing travelers with curious eyes. They seem more interested in watching you than driving you away, as though you were a fascinating visitor from a distant world."
The HP of the Fairy is 5.
The ATK of the Fairy is 1.
The DEF of the Fairy is 1.
The loot material of Fairy is Magic Dust.
The drop chance of Fairy is 5.
The minimum gold drop of Fairy is 3.
The maximum gold drop of Fairy is 5.
FairyKillCount is a number variable.
FairyKillCount is 0.

Giant Spider is a monster in Silent Forest.
The description of Giant Spider is "A large and venomous spider that lurks among the trees. Its dark, hairy body is supported by eight long legs, each ending in a sharp point capable of gripping almost any surface. It spins incredibly strong webs between trees and uses them to trap unsuspecting prey."
The HP of the Giant Spider is 120.
The ATK of the Giant Spider is 21.
The DEF of the Giant Spider is 23.
The loot material of Giant Spider is Spider Silk.
The drop chance of Giant Spider is 80.
The minimum gold drop of Giant Spider is 18.
The maximum gold drop of Giant Spider is 22.

Iron Ore Golem is a monster in Whitecrest Mountains.
The description of Iron Ore Golem is "A strange spherical creature made of rough stone and earth, rolling slowly across the open highlands. Its rocky body is covered in cracks and uneven surfaces, with a cluster of dark iron crystals embedded deep within its exterior.".
The HP of the Iron Ore Golem is 120.
The ATK of the Iron Ore Golem is 18.
The DEF of the Iron Ore Golem is 14.
The loot material of Iron Ore Golem is Iron Ore.
The drop chance of Iron Ore Golem is 65.
The minimum gold drop of Iron Ore Golem is 8.
The maximum gold drop of Iron Ore Golem is 10.

Silver Ore Golem is a monster in Whitecrest Mountains.
The description of Silver Ore Golem is "A strange spherical creature made of rough stone and earth, rolling slowly across the open highlands. Its rocky body is covered in cracks and uneven surfaces, with a cluster of gleaming silver crystals embedded deep within its exterior.".
The HP of the Silver Ore Golem is 205.
The ATK of the Silver Ore Golem is 17.
The DEF of the Silver Ore Golem is 23.
The loot material of Silver Ore Golem is Silver Ore.
The drop chance of Silver Ore Golem is 50.
The minimum gold drop of Silver Ore Golem is 8.
The maximum gold drop of Silver Ore Golem is 10.

Gold Ore Golem is a monster in Whitecrest Mountains.
The description of Gold Ore Golem is "A strange spherical creature made of rough stone and earth, rolling slowly across the open highlands. Its rocky body is covered in cracks and uneven surfaces, with a cluster of golden crystals embedded deep within its exterior.".
The HP of the Gold Ore Golem is 232.
The ATK of the Gold Ore Golem is 19.
The DEF of the Gold Ore Golem is 26.
The loot material of Gold Ore Golem is Gold Ore.
The drop chance of Gold Ore Golem is 25.
The minimum gold drop of Gold Ore Golem is 8.
The maximum gold drop of Gold Ore Golem is 10.

A swordfish is a kind of monster.
The description of a swordfish is "A large and aggressive fish that roams the open waters of the Eastern Sea. Its most distinctive feature is a long, rigid bill extending from its head, as sharp and sturdy as a spear. It uses this natural weapon to thrust at its prey with tremendous speed and force."
The HP of the swordfish is 225.
The ATK of the swordfish is 48.
The DEF of the swordfish is 10.
The loot material of swordfish is Sharp Bill.
The drop chance of swordfish is 65.
The minimum gold drop of swordfish is 21.
The maximum gold drop of swordfish is 28.
fish0 is a swordfish in Eastern Sea.
The printed name of fish0 is "Swordfish".
fish1 is a swordfish in Sea Area 1.
The printed name of fish1 is "Swordfish".
fish2 is a swordfish in Sea Area 2.
The printed name of fish2 is "Swordfish".
fish3 is a swordfish in Sea Area 3.
The printed name of fish3 is "Swordfish".
fish4 is a swordfish in Sea Area 4.
The printed name of fish4 is "Swordfish".
fish5 is a swordfish in Sea Area 5.
The printed name of fish5 is "Swordfish".
fish6 is a swordfish in Sea Area 6.
The printed name of fish6 is "Swordfish".
fish7 is a swordfish in Sea Area 7.
The printed name of fish7 is "Swordfish".
fish8 is a swordfish in Sea Area 8.
The printed name of fish8 is "Swordfish".
fish9 is a swordfish in Sea Area 9.
The printed name of fish9 is "Swordfish".

An arapaima is a kind of monster.
The description of an arapaima is "An enormous fish inhabiting the deeper waters of the Eastern Sea. Its massive body is covered in thick, overlapping scales that form a natural layer of armor, making it remarkably resistant to physical attacks."
The HP of the arapaima is 360.
The ATK of the arapaima is 23.
The DEF of the arapaima is 30.
The loot material of the arapaima is Giant Scales.
The drop chance of the arapaima is 55.
The minimum gold drop of the arapaima is 25.
The maximum gold drop of the arapaima is 32.
fish10 is an arapaima in Eastern Sea.
The printed name of fish10 is "Giant Arapaima".
Understand "giant arapaima" and "arapaima" as fish10.
fish11 is an arapaima in Sea Area 1.
The printed name of fish11 is "Giant Arapaima".
Understand "giant arapaima" and "arapaima" as fish11.
fish12 is an arapaima in Sea Area 2.
The printed name of fish12 is "Giant Arapaima".
Understand "giant arapaima" and "arapaima" as fish12.
fish13 is an arapaima in Sea Area 3.
The printed name of fish13 is "Giant Arapaima".
Understand "giant arapaima" and "arapaima" as fish13.
fish14 is an arapaima in Sea Area 4.
The printed name of fish14 is "Giant Arapaima".
Understand "giant arapaima" and "arapaima" as fish14.
fish15 is an arapaima in Sea Area 5.
The printed name of fish15 is "Giant Arapaima".
Understand "giant arapaima" and "arapaima" as fish15.
fish16 is an arapaima in Sea Area 6.
The printed name of fish16 is "Giant Arapaima".
Understand "giant arapaima" and "arapaima" as fish16.
fish17 is an arapaima in Sea Area 7.
The printed name of fish17 is "Giant Arapaima".
Understand "giant arapaima" and "arapaima" as fish17.
fish18 is an arapaima in Sea Area 8.
The printed name of fish18 is "Giant Arapaima".
Understand "giant arapaima" and "arapaima" as fish18.
fish19 is an arapaima in Sea Area 9.
The printed name of fish19 is "Giant Arapaima".
Understand "giant arapaima" and "arapaima" as fish19.

Vulture is a monster in Lost Desert.
The description of Vulture is "A large bird of prey commonly found soaring above the vast deserts. Its dark feathers provide excellent camouflage against the rocky landscape, while its sharp beak and powerful talons make it an effective hunter. It circles high above the dunes, patiently searching for weakened creatures before swooping down to attack."
The HP of the Vulture is 307.
The ATK of the Vulture is 45.
The DEF of the Vulture is 22.
The loot material of Vulture is VultureFeather.
The drop chance of Vulture is 45.
The minimum gold drop of Vulture is 60.
The maximum gold drop of Vulture is 80.

Cactus Monster is a monster in Lost Desert.
The description of Cactus Monster is "A strange creature resembling a large walking cactus. Its thick green body is covered in numerous sharp spines, which it uses to defend itself and attack nearby enemies."
The HP of the Cactus Monster is 186.
The ATK of the Cactus Monster is 68.
The DEF of the Cactus Monster is 14.
The loot material of Cactus Monster is Cactus Segment.
The drop chance of Cactus Monster is 40.
The minimum gold drop of Cactus Monster is 69.
The maximum gold drop of Cactus Monster is 83.

Scarab is a monster in Lost Desert.
The description of Scarab is "A large beetle that inhabits the scorching sands of the desert. Its broad body is protected by a thick, dark shell with a metallic sheen, making it highly resistant to physical attacks. It buries itself beneath the sand to avoid the heat, emerging when it senses movement nearby."
The HP of the Scarab is 512.
The ATK of the Scarab is 33.
The DEF of the Scarab is 41.
The loot material of Scarab is ScarabShell.
The drop chance of Scarab is 60.
The minimum gold drop of Scarab is 75.
The maximum gold drop of Scarab is 91.

Mirage Angler is a monster in Underwater.
The description of Mirage Angler is "A vicious predator that roams the deep waters of the Eastern Sea. Its body is grotesquely twisted and covered in hard, uneven skin. A glowing lure extends from its head, emitting an alluring light that attracts unsuspecting prey."
The HP of the Mirage Angler is 494.
The ATK of the Mirage Angler is 66.
The DEF of the Mirage Angler is 50.
The loot material of Mirage Angler is Angler Lure.
The drop chance of Mirage Angler is 30.
The minimum gold drop of Mirage Angler is 122.
The maximum gold drop of Mirage Angler is 139.

Abyssal Worm is a monster in Underwater.
The description of Abyssal Worm is "A gigantic worm that crawls along the deep ocean floor. Its long, translucent body reveals strange shapes beneath its pale skin, while its eyeless head gives it an unsettling appearance. Where its face should be lies an enormous gaping mouth, capable of swallowing almost anything in its path."
The HP of the Abyssal Worm is 896.
The ATK of the Abyssal Worm is 60.
The DEF of the Abyssal Worm is 34.
The loot material of Abyssal Worm is Void Membrane.
The drop chance of Abyssal Worm is 40.
The minimum gold drop of Abyssal Worm is 115.
The maximum gold drop of Abyssal Worm is 130.

Eldritch Gossamer is a monster in Underwater.
The description of Eldritch Gossamer is "A bizarre jellyfish drifting silently through the deep waters. Its translucent body emits an eerie glow, while numerous long tentacles trail beneath it, lined with deadly venomous barbs."
The HP of the Eldritch Gossamer is 450.
The ATK of the Eldritch Gossamer is 85.
The DEF of the Eldritch Gossamer is 41.
The loot material of Eldritch Gossamer is Venomspike Tendril.
The drop chance of Eldritch Gossamer is 40.
The minimum gold drop of Eldritch Gossamer is 105.
The maximum gold drop of Eldritch Gossamer is 135.

[Boss]
A boss is a kind of monster.
A boss has a list of things called reward list.
A boss has a truth state called isdefeated.

Fairy Queen is a boss in Forest Sanctuary.
Understand "enraged fairy queen" and "queen" as Fairy Queen.
The description of Fairy Queen is "[if FairyKillCount <= 30]An elegant fairy with an extraordinary presence. Her delicate wings shimmer with a soft magical glow, while an ancient crown rests gracefully upon her head. Her calm expression and composed demeanor reveal the wisdom of a guardian who has watched over this forest for countless generations.[otherwise]A terrifying aura surrounds the Fairy Queen, whose once graceful appearance has been consumed by overwhelming rage. Her wings beat violently, scattering sparks of magical energy through the air, while her eyes burn with an intense light. The gentle guardian has vanished, replaced by a furious ruler determined to punish anyone who dares threaten her kind.[end if]".
The HP of Fairy Queen is 250.
The ATK of Fairy Queen is 25.
The DEF of Fairy Queen is 15.
The reward list of Fairy Queen is {Divine Core}.

Ice Golem is a boss in Frozen Cavern.
The description of Ice Golem is "A massive golem formed entirely from solid ice. Its enormous body is covered in thick layers of frost, giving its surface an irregular and jagged appearance, with countless sharp edges protruding from its limbs and torso. Freezing vapor constantly escapes from within its body, causing the surrounding ice to grow thicker with every passing moment. Strangely, where its heart should be, a peculiar rod-shaped object can be seen embedded deep within its chest."
The HP of Ice Golem is 650.
The ATK of Ice Golem is 40.
The DEF of Ice Golem is 27.
The reward list of Ice Golem is {Hilt Fragment}.

Crab King is a boss in Mysterious Island.
The description of Crab King is "A gigantic crab that has roamed this island for who knows how many years. Its massive red shell has a smooth, polished surface that gleams brightly in the sunlight, appearing almost impenetrable. Its enormous claws snap menacingly as it moves across the sandy shore on its sturdy legs, occasionally raising them to ward off intruders."
The HP of Crab King is 999.
The ATK of Crab King is 20.
The DEF of Crab King is 999.
The reward list of Crab King is {Crab Shell}.

First Challenger is a boss in Arena.
The description of First Challenger is "A young and energetic warrior dressed in lightweight leather armor. He carries a well-maintained longsword at his side, its polished blade reflecting the light of the arena. His confident posture and eager expression suggest someone who enjoys the thrill of battle. Though relatively inexperienced, his quick movements and fearless attitude make him a capable opponent."
The HP of First Challenger is 150.
The ATK of First Challenger is 27.
The DEF of First Challenger is 15.

Second Challenger is a boss in Arena.
Second Challenger is undescribed.
The description of Second Challenger is "A broad-shouldered fighter wearing sturdy iron armor, with several scratches and dents marking its surface. He wields a heavy battle axe with practiced ease, showing little effort despite its considerable weight. His calm expression and steady stance reveal a disciplined warrior who relies on strength, patience, and careful judgment rather than reckless aggression."
The HP of Second Challenger is 288.
The ATK of Second Challenger is 34.
The DEF of Second Challenger is 22.

Third Challenger is a boss in Arena.
Third Challenger is undescribed.
The description of Third Challenger is "A seasoned warrior clad in finely crafted steel armor, standing with an air of quiet authority. A magnificent greatsword rests in his hands, its broad blade bearing the marks of countless battles. Unlike the other challengers, he shows no eagerness to impress the crowd. His composed expression and precise movements speak of years of experience, making it clear that he is no ordinary arena fighter."
The HP of Third Challenger is 357.
The ATK of Third Challenger is 45.
The DEF of Third Challenger is 31.

Pharaoh is a boss in pyramid.
The description of Pharaoh is "An imposing ancient ruler with a powerful build and a stern expression. A blue and gold striped headdress frames his face, while a broad golden collar adorns his bare chest. He wears a finely pleated linen kilt secured with an ornate golden belt, with matching golden bands around his arms. His regal bearing leaves no doubt that he was once the ruler of a mighty kingdom."
The HP of Pharaoh is 583.
The ATK of Pharaoh is 64.
The DEF of Pharaoh is 48.
The reward list of Pharaoh is {Crossguard Fragment, Amulet of the Deep}.

Dragon King is a boss in Abyss of Desolation.
The description of Dragon King is "A magnificent sea dragon lying at the deepest reaches of the ocean, the very creature whispered about in the old tales among fishermen. Its entire body is covered in pristine white scales, tightly fitted together like an impenetrable armor. A pair of magnificent antler-like horns spreads from its head, while its long, serpentine body is supported by four powerful legs, each ending in formidable claws. Even in its stillness, the creature carries an overwhelming sense of ancient power."
The HP of Dragon King is 1456.
The ATK of Dragon King is 88.
The DEF of Dragon King is 72.
The reward list of Dragon King is {Blade Fragment}.

Demon King is a boss in Nether.
The HP of Demon King is 1824.
The ATK of Demon King is 113.
The DEF of Demon King is 84.

[Combat System]
player battle HP is a number variable.
monster battle HP is a number variable.
player damage is a number variable.
monster damage is a number variable.
total player damage is a number variable.
total monster damage is a number variable.
turn count is a number variable.
loot roll is a number variable.
gold reward is a number variable.

The block attacking rule is not listed in the check attacking rulebook.
Understand "fight with [something]" and "fight [something]" and "combat with [something]" and "combat [something]" and "kill [something]" and "attack [something]" or "a [something]" as attacking.

Instead of attacking Fairy Queen when FairyKillCount is 0 and the isdefeated of Fairy Queen is false:
	say "As you prepare to strike, the Fairy Queen gently raises her hand. A soft magical light surrounds you, stopping your attack before it can reach her. She looks at you with a warm smile. 'There is no need for violence, traveler. You have shown kindness to my people, and I shall gladly offer you my blessing.'[paragraph break]";
	say "The Fairy Queen gestures toward a nearby fairy, who approaches and presents three precious gifts to you.[paragraph break]";
	say "'Now that the core I have protected has found its way into the hands of the one destined to receive it, my duty is finally fulfilled. I believe it is time for me to depart.'[paragraph break]";
	say "A gentle breeze sweeps through the sanctuary. The Fairy Queen's figure begins to dissolve into countless tiny points of light, drifting slowly into the air. One by one, the other fairies follow, their delicate wings fading into the same shimmering glow. Soon, the entire grove falls silent, with nothing left behind but the soft light filtering through the ancient trees.[paragraph break]";
	say "You received [bold type]Divine Core, Fairy Sword, and Fairy Robe[roman type]!";
	now Divine Core is carried by the player;
	now FairySword is carried by the player;
	now FairyRobe is carried by the player;
	now the isdefeated of Fairy Queen is true;
	now Fairy Queen is undescribed;
	now Fairy is undescribed;
	now Fairy is off-stage;
	increase FragmentCount by 1;
	if FragmentCount is 4:
		now MainQuestStage is 3;
		say "[paragraph break]As you collect the final fragment, a powerful resonance stirs within the four pieces of the sacred sword. Their divine energies begin to draw toward one another, as though yearning to become whole once more. Perhaps it is time to return to the Central Temple and seek Aeloria's guidance.[paragraph break]";

Carry out attacking:
	now player battle HP is the HP of the player;
	now monster battle HP is the HP of the noun;
	now total player damage is 0;
	now total monster damage is 0;
	now turn count is 0;
	now player damage is the ATK of the player minus the DEF of the noun;
	if player damage < 1:
		now player damage is 1;
	now monster damage is the ATK of the noun minus the DEF of the player;
	if monster damage < 1:
		now monster damage is 1;
	if the noun is First Challenger:
		say "[paragraph break]The first challenger steps forward, drawing his weapon with a confident smile. He raises it toward you, taking a firm stance as the spectators erupt into cheers. 'Let's see what you've got! Don't expect me to go easy on you!'[paragraph break]";
	otherwise if the noun is Second Challenger:
		say "[paragraph break]The second challenger walks onto the arena floor, his heavy footsteps echoing across the battlefield. He carefully adjusts his grip on his weapon before fixing his gaze upon you. 'You've made it this far. But your real test starts now. Prepare yourself!'[paragraph break]";
	otherwise if the noun is Third Challenger:
		say "[paragraph break]The final challenger emerges before the roaring crowd. He calmly draws his weapon, showing no sign of hesitation. His experienced eyes study you for a moment before he speaks. 'So, you're the one who made it through the first two rounds. Let's see if you have what it takes to become champion!'[paragraph break]";
	otherwise if the noun is Fairy Queen:
		if FairyKillCount > 30:
			say "[paragraph break]The Fairy Queen's eyes burn with fury as she recognizes you. Her wings spread wide, releasing a violent surge of magical energy that sweeps through the sanctuary. The air grows heavy with her overwhelming presence, and the ground trembles beneath her power. 'You have taken so many of my people from me. I will make you pay for every single one!'[paragraph break]";
		otherwise:
			say "[paragraph break]The Fairy Queen's gentle expression slowly fades as she senses your hostile intentions. She rises gracefully into the air, her delicate wings spreading behind her as magical energy gathers around her body. Her gaze remains calm, yet carries the unmistakable resolve of a guardian prepared to defend her people. 'If you insist on raising your weapon against me, then I have no choice but to defend this sanctuary.'[paragraph break]";
	otherwise if the noun is Ice Golem:
		say "[paragraph break]The Ice Golem notices your presence. Its enormous body begins to move as it slowly stomps toward you. Each heavy step sends tremors through the cavern, causing sharp icicles to crack and fall from the ceiling. You draw your weapon, preparing to face the towering creature.[paragraph break]";
	otherwise if the noun is Crab King:
		say "[paragraph break]The Crab King raises its massive claws and charges toward you, ready to crush anything standing in its way.[paragraph break]";
	otherwise if the noun is Pharaoh:
		say "[paragraph break]The Pharaoh slowly rises from his golden throne, lifting his scepter and directing it toward you. His deep, commanding voice echoes through the chamber. 'So, another soul has come to lay claim to my treasures. You stand before the throne of a king, driven by greed and blinded by ambition. Know this, trespasser. None who covet my kingdom shall leave unpunished.'[paragraph break]";
	otherwise if the noun is Dragon King:
		say "[paragraph break]The Dragon King casts a disdainful glance at the tiny creature standing before it. It casually coils its enormous body, creating a powerful whirlpool that surges toward you. You swiftly dodge the incoming wave, raising your weapon and charging straight toward the mighty dragon.[paragraph break]";
	otherwise if the noun is Demon King:
		if DemonKingFightDefeated is false:
			say "[paragraph break]As you approach the Demon King, the dark violet and black flames around him surge more violently, and the last golden chain trembles under their relentless assault.[paragraph break]";
			say "'So, another hero has come to challenge me? How amusing. Do you truly believe a mere mortal can stand against me?'[paragraph break]";
			say "The Demon King lets out a low, contemptuous laugh. Fractures spiderweb across the white cross behind him as the remaining chain snaps apart. Freed from his restraints, he steps forward, his overwhelming presence filling the Nether.[paragraph break]";
			say "'Come, then. Let me show you the futility of your resistance.'[paragraph break]";
			say "You tighten your grip on the Holy Sword of Divine Judgment and surge forward toward the Demon King. The final battle begins![paragraph break]";
		otherwise:
			say "[paragraph break]You rise to your feet once more, gripping the Holy Sword of Divine Judgment. Aeloria's aid has kept your wounds from breaking you, and you refuse to yield.[paragraph break]";
			say "The Demon King turns toward you, his eyes burning with fury. 'You again? You should be grateful that you were allowed to crawl away with your life. And now you dare challenge me once more?'[paragraph break]";
			say "He raises his hand, and the dark flames surrounding him flare up. Yet the divine power left by Aeloria presses down on him, curbing his strength and keeping his full might in check.[paragraph break]";
			say "'Enough of this! I will crush you both and reduce this world to ashes!'[paragraph break]";
			say "You draw a steady breath and raise the Holy Sword before you. Protected by Aeloria's blessing, you charge toward the Demon King once more. The final battle resumes![paragraph break]";
	while player battle HP > 0 and monster battle HP > 0:
		increase turn count by 1;
		decrease monster battle HP by player damage;
		increase total player damage by player damage;
		if monster battle HP <= 0:
			say "[bold type]VICTORY![roman type][line break]";
			say "You have defeated the [noun]!";
			say "After [turn count] turns, you dealt [total player damage] damage to the [noun] and received [total monster damage] damage in return.";
			say "Your HP: [player battle HP]/[HP of player].";
			say "You survived the battle with [player battle HP] HP remaining.";
			if the noun is Demon King:
				if Resonance awakened is true and player carries FairyRobe and SignalFireQuestStage is 2 and FishingBoatQuestStage is 2 and DesertExplorerQuestStage is 2 and MatchGirlQuestStage is 1 and OreCollectionQuestStage is 2 and PainterQuestStage is 2:
					say "[line break]After a fierce battle, the purple-black flames surrounding the Demon King are gradually purified by the sacred power of your sword. With his strength exhausted, he drops to one knee, struggling to keep himself upright.[paragraph break]";
					say "'That disgusting holy power again... Is this all you humans have relied upon for thousands of years, leaning on nothing but sacred relics? As expected, you are nothing but worthless fools!'[paragraph break]";
					say "You pay no heed to his curses. Yet as you raise the Holy Sword of Divine Judgment, quiet voices from roadsides and villages seem to answer from afar, while a soft warmth like silver fur and settled wind gathers along the edge, joined by a clear, gentle hush that belongs to ancient woods.[paragraph break]";
					say "Unseen faith flows into the steel and shapes a radiance far steadier than relic light alone. Stepping forward, you grasp the hilt with both hands and drive the blade straight into the Demon King.[paragraph break]";
					say "Brilliant light surges along the edge and breaks outward from within the Demon King's body. His dark, corrupting power shatters and disperses into thin mist as his roars cut short and his form dissolves into nothingness. When the mist clears, the heavy chains and weary wards of old ages leave no trace behind.[paragraph break]";
					say "Aeloria stands still for a heartbeat, disbelief lingering in her wide eyes as she looks at the empty space where the Demon King once stood. For thousands of years, every hero before you could do no more than seal him away again, yet you have completely destroyed him for the first time.[paragraph break]";
					say "Slowly, she approaches and gently takes your hand, her voice softer than usual. 'Truly gone... For thousands of years, only seals were possible. You have ended it completely, and true peace returns to the Four Realms. Come, let us return to the Central Temple.'[paragraph break]";
					say "A familiar radiance surrounds you both. In the blink of an eye, the Nether fades away, leaving you standing back within the Central Temple.";
					now player is in Central Temple;
					now MainQuestStage is 6;
					now EndingType is 3;
				otherwise:
					say "[line break]After a fierce battle, the purple-black flames surrounding the Demon King are gradually purified by the sacred power of your sword. With his strength exhausted, he drops to one knee, struggling to keep himself upright.[paragraph break]";
					say "'That disgusting holy power again... Is this all you humans have relied upon for thousands of years, leaning on nothing but sacred relics? As expected, you are nothing but worthless fools!'[paragraph break]";
					say "You pay no heed to his curses. Stepping forward, you grasp the Holy Sword of Divine Judgment with both hands, raise it high above the Demon King, and drive the blade straight down in one decisive motion.[paragraph break]";
					say "The sword erupts in brilliant divine light as its blade transforms into a pure-white cross, while golden chains surge forth and wrap tightly around the Demon King's body. His furious roars gradually fade as he falls motionless, sealed away once more in a deep slumber.[paragraph break]";
					say "Aeloria approaches and gently takes your hand. 'The danger has passed. The Demon King has been sealed once more, and peace shall return to the Four Realms. Come, let us return to the Central Temple.'[paragraph break]";
					say "A familiar radiance surrounds you both. In the blink of an eye, the Nether fades away, leaving you standing back within the Central Temple.";
					now player is in Central Temple;
					now MainQuestStage is 6;
					now EndingType is 2;
			otherwise if the noun is a boss:
				if the noun is First Challenger:
					say "[line break]The first challenger staggers backward, struggling to keep his balance before finally dropping to one knee. He looks at you with a surprised expression, then lets out a hearty laugh. 'Well fought! I didn't expect you to be that strong. You've earned your victory!'[paragraph break]";
					now ArenaStage is 1;
					now First Challenger is undescribed;
					now Second Challenger is described;
					say "The Arena Receptionist approaches and hands you a pouch containing [bold type]Gold * 500[roman type]. 'Congratulations on your first victory! Here's your reward. But don't get too comfortable. The next challenger is waiting for you.'[paragraph break]";
					increase the player's gold by 500;
					try looking;
				otherwise if the noun is Second Challenger:
					say "[line break]The second challenger takes a step back and lowers his weapon. He studies you for a moment before giving a firm nod. 'You've got real skill. I can see why you made it this far. The final challenger won't be an easy opponent, but I have no doubt you'll give him a worthy fight.'[paragraph break]";
					now ArenaStage is 2;
					now Second Challenger is undescribed;
					now Third Challenger is described;
					say "The Arena Receptionist walks over with a considerably heavier pouch of gold and places it in your hands. 'Another impressive victory! As promised, here's your reward of [bold type]Gold * 2000[roman type]. You're just one step away from becoming the arena champion. Give it everything you've got!'[paragraph break]";
					increase the player's gold by 2000;
					try looking;
				otherwise if the noun is Third Challenger:
					say "[line break]The final challenger stands silently for a moment, then places his weapon aside and raises one hand toward the cheering spectators. The crowd erupts into applause as he turns to face you. 'It seems my time as champion has come to an end. You've earned this victory. From this day forward, the title belongs to you!'[paragraph break]The Arena Receptionist steps forward and presents you with a beautifully prepared certificate. 'Ladies and gentlemen, we have a new arena champion! For your three victories, this [bold type]Arena Champion Certificate[roman type] is yours. Wear your title with pride!'[paragraph break]He then turns to you with an enthusiastic smile. 'Congratulations, champion! That concludes today's challenge. Come along, let me show you the way out!'[paragraph break]You follow the Arena Receptionist out of the arena and return to the Northwestern District.";
					now the player is in Northwestern District;
					now ArenaStage is 3;
					now the player carries Arena Champion Certificate;
				otherwise if the noun is Fairy Queen:
					if FairyKillCount > 30:
						say "[line break]The Fairy Queen lets out a furious cry as her wings begin to lose their glow. Her body trembles, and the magical energy surrounding her gradually breaks apart. Even as she falls, her burning gaze remains fixed upon you. 'You... will never understand what you have done to my people...' Her figure finally dissolves into countless sparks of fading light, scattered by the wind across the sanctuary.[paragraph break]";
					otherwise:
						say "[line break]The Fairy Queen slowly descends toward the ground, her wings losing their magical glow. She looks at you with a sorrowful expression, her strength finally exhausted. 'I have failed to protect the forest... May the spirits of my people forgive me.' Her figure begins to dissolve into countless tiny points of light, drifting quietly through the air until nothing remains but the sunlight filtering through the ancient trees.[paragraph break]";
				otherwise if the noun is Ice Golem:
					say "[line break]With one final blow, the Ice Golem's massive body shatters into countless pieces, scattering broken ice across the cavern floor. Among the fragments, you notice the strange rod-shaped object and pick it up. As you examine it more closely, you realize that it is the remains of the ancient sword's hilt.[paragraph break]";
				otherwise if the noun is Crab King:
					say "[line break]The Crab King abandons its incredibly hard shell and scuttles away toward the sea, disappearing beneath the waves before you can catch up.[paragraph break]";
				otherwise if the noun is Pharaoh:
					say "[line break]The Pharaoh lowers his scepter and regards you in silence for a moment. At last, he speaks in a solemn voice. 'You have proven your strength. Yet I see that you are unlike those who came before you. There is no greed in your blade, only unwavering resolve. Take these treasures. They shall serve you well on the journey ahead.'[paragraph break]";
				otherwise if the noun is Dragon King:
					say "[line break]The Dragon King finally falls, its enormous body sinking motionlessly onto the ocean floor. Within its belly, you find a blade fragment, another piece of the ancient weapon.[paragraph break]";
				repeat with item running through the reward list of the noun:
					now item is carried by the player;
					say "You gained [bold type][printed name of the item][roman type]![line break]";
					if item is Blade Fragment or item is Hilt Fragment or item is Crossguard Fragment or item is Divine Core:
						increase FragmentCount by 1;
						if FragmentCount is 4:
							now MainQuestStage is 3;
							say "[paragraph break]As you collect the final fragment, a powerful resonance stirs within the four pieces of the sacred sword. Their divine energies begin to draw toward one another, as though yearning to become whole once more. Perhaps it is time to return to the Central Temple and seek Aeloria's guidance.[paragraph break]";
				now the isdefeated of the noun is true;
				now the noun is undescribed;
				if the noun is not First Challenger and the noun is not Second Challenger and the noun is not Third Challenger:
					say "[line break]The [printed name of the noun] has been defeated. Its mighty presence has faded, leaving nothing behind but the silence.";
			otherwise:
				now loot roll is a random number from 1 to 100;
				if loot roll <= the drop chance of noun:
					obtain the loot material of noun;
					say "You gained [printed name of the loot material of noun].";
				now gold reward is a random number from the minimum gold drop of the noun to the maximum gold drop of noun;
				increase player's gold by gold reward;
				say "You gained Gold * [gold reward].";
				if the noun is Fairy:
					increase FairyKillCount by 1;
					if FairyKillCount > 30:
						now the printed name of Fairy Queen is "Enraged Fairy Queen";
						now the HP of Fairy Queen is 400;
						now the ATK of Fairy Queen is 35;
						now the DEF of Fairy Queen is 25;
				if the noun is Wolf:
					increase WolfKillCount by 1;
				if the noun is Boar:
					increase BoarKillCount by 1;
		otherwise:
			decrease player battle HP by monster damage;
			increase total monster damage by monster damage;
			if player battle HP <= 0:
				say "[bold type]DEFEAT![roman type][line break]";
				say "You have been defeated by the [noun]!";
				say "After [turn count] turns, you dealt [total player damage] damage to the [noun] before falling in battle.";
				say "The [noun]'s HP: [monster battle HP]/[HP of noun].";
				if the noun is Demon King:
					if DemonKingFightDefeated is false:
						say "[line break]After a long, grueling battle, exhaustion slows your movements until your guard slips. The Demon King seizes the gap and slams a fist into your abdomen, hurling you backward. You crash heavily on the land and remain sprawled there, unable to push yourself up. 'Pathetic. Is this truly the power of the hero chosen to oppose me? You are no different from the countless fools who came before you.'[paragraph break]";
						say "Aeloria, watching from beside the fray, darts to your side. Kneeling beside you, she presses her hand to your battered frame, letting warm divine light wash over you and steady your fading strength. 'You have fought bravely. Let me weaken him and help you get back up.'[paragraph break]";
						say "Aeloria stands tall before the Demon King and begins chanting an ancient incantation. Her voice echoes through the Nether as divine light gathers around her and strikes him, draining his strength and blunting his attacks.[paragraph break]";
						say "The Demon King staggers back under the incantation, his face contorting with rage. 'You dare interfere, Aeloria?!'";
						now DemonKingFightDefeated is true;
						now the HP of Demon King is 1624;
						now the ATK of Demon King is 108;
						now the DEF of Demon King is 79;
					otherwise:
						say "[line break]Once again, you are struck down by the Demon King, collapsing helplessly. Even under Aeloria's suppression, his patience has worn thin, weary of this lingering struggle. 'Enough. I shall put an end to your miserable existence myself.'[paragraph break]";
						say "Dark flames gather in the Demon King's hand and coalesce into a long spear. He lifts it, taking aim at your heart. You squeeze your eyes shut, bracing for the fatal blow.[paragraph break]";
						say "The blow you brace for never lands. Warmth surrounds you, and as you open your eyes, you see Aeloria standing in your path, having thrown herself before the spear. It drives through her chest, drawing crimson blood mixed with fading divine light.[paragraph break]";
						say "She turns to you, offering a faint, bitter smile. 'I'm all right. I was simply not strong enough. For years, I've had to lean on heroes like you to keep the Demon King sealed. But I made you a promise, remember? No matter what happens, I'll make sure you get home safely.'[paragraph break]";
						say "Summoning the last of her divine power, Aeloria rends open a rift in space. A gentle force lifts you and carries you toward it, away from the Nether and the world you fought so hard to save.[paragraph break]";
						say "Warmth wraps around you as your mind drifts and your eyelids grow too heavy to keep open. In a daze, a final vision flashes before you. The kingdom's grand spires toppling, its once-proud banners torn down, and waves of fire devouring the city as war engulfs the realm.[paragraph break]";
						say "Then, everything fades into darkness.";
						now EndingType is 1;
						now player is in Bedroom;
						say "You wake from what feels like a terrible nightmare, though everything within it still feels shockingly real. Aeloria, the guardians of the Four Realms, the sacred sword, the Demon King, and the kingdom swallowed by ruin, scene after scene surges back into your mind, refusing to fade.[paragraph break]";
						say "Half-dazed, your gaze drifts to the computer screen. The date and time continue ticking forward, second by second, while not even a single day seems to have passed since you first stepped into that world.[paragraph break]";
						say "Was it all just a dream? You sit in silence before the screen, unable to find an answer.";
						end the story;
				otherwise if the noun is First Challenger:
					say "[line break]The first challenger lowers his weapon and approaches you. 'Not bad, but you've still got a long way to go. Keep training, and perhaps you'll have better luck next time.'[paragraph break]The Arena Receptionist makes his way onto the arena floor and helps you back to your feet. 'That's enough for today. Don't let this defeat discourage you. The arena will always welcome those willing to test their strength. Take some time to recover, and you're welcome to try again whenever you're ready.'[paragraph break]";
					say "You leave the arena and return to the Northwestern District.";
					now the player is in Northwestern District;
				otherwise if the noun is Second Challenger:
					say "[line break]The second challenger calmly puts away his weapon. 'You fought well, but strength alone isn't enough to win every battle. Come back when you're ready.'[paragraph break]The Arena Receptionist makes his way onto the arena floor and helps you back to your feet. 'That's enough for today. Don't let this defeat discourage you. The arena will always welcome those willing to test their strength. Take some time to recover, and you're welcome to try again whenever you're ready.'[paragraph break]";
					say "You leave the arena and return to the Northwestern District.";
					now the player is in Northwestern District;
				otherwise if the noun is Third Challenger:
					say "[line break]The final challenger looks down at you before turning toward the cheering crowd. 'You came a long way to reach this stage, but the title of champion cannot be claimed so easily. Better luck next time.'[paragraph break]The Arena Receptionist makes his way onto the arena floor and helps you back to your feet. 'That's enough for today. Don't let this defeat discourage you. The arena will always welcome those willing to test their strength. Take some time to recover, and you're welcome to try again whenever you're ready.'[paragraph break]";
					say "You leave the arena and return to the Northwestern District.";
					now the player is in Northwestern District;
				otherwise:
					if monster battle HP <= (HP of noun / 4):
						say "The [noun] barely survived the encounter.";
					otherwise if monster battle HP <= (HP of noun / 2):
						say "The [noun] suffered heavy injuries.";
					otherwise:
						say "The [noun] remains standing, largely unharmed.";
Check attacking:
	if the noun is not a monster:
		say "You cannot fight with that." instead;
	if the noun is First Challenger and ArenaStage is not 0:
		say "This is not the opponent you are supposed to face right now." instead;
	if the noun is Second Challenger and ArenaStage is not 1:
		say "This is not the opponent you are supposed to face right now." instead;
	if the noun is Third Challenger and ArenaStage is not 2:
		say "This is not the opponent you are supposed to face right now." instead;
	if the noun is a boss and the isdefeated of the noun is true:
		say "The [noun] has already been defeated. Its mighty presence has faded, leaving nothing behind but the silence." instead;
	if the noun is not visible:
		say "You sense no trace of it here." instead;

[Forge Recipes]
A forgeable item is a kind of thing.
A weapon is a kind of forgeable item.
An armor is a kind of forgeable item.

Table of Forge Recipes
topic	forged item	workshop	forge price
"bone dagger"	Bone Dagger	Northeastern District	50
"beginner's sword"	Beginner's Sword	Northeastern District 	500
"iron axe"	Iron Axe	Northeastern District	200
"iron sword"	Iron Sword	Northeastern District	300
"enchanted sword"	Enchanted Sword	Northeastern District	800
"guard's lance"	Guard's Lance	Northeastern District	5000
"tidepiercer"	Tidepiercer	Northeastern District	1500
"cactus club"	Cactus Club	Northeastern District	3000
"abyssbreaker"	Abyssbreaker	Northeastern District	5000
"leather armor"	Leather Armor	Armorer's Workshop	50
"beginner's armor"	Beginner's Armor	Armorer's Workshop	500
"iron armor"	Iron Armor	Armorer's Workshop	300
"enchanted robe"	Enchanted Robe	Armorer's Workshop	800
"improved armor"	Improved Armor	Armorer's Workshop	5000
"tide warden"	Tide Warden	Armorer's Workshop	1500
"sand guardian"	Sand Guardian	Armorer's Workshop	3000
"leviathan's aegis"	Leviathan's Aegis	Armorer's Workshop	5000

Table of Forge Ingredients
recipe item	ingredient	quantity
Bone Dagger	Tusk	3
Bone Dagger	WolfHide	1
Iron Axe	Iron Ore	3
Iron Axe	Tough Branch	2
Iron Sword	Iron Ore	5
Iron Sword	Tough Branch	2
Leather Armor	WolfHide	3
Iron Armor	Iron Ore	5
Enchanted Sword	Magic Dust	1
Enchanted Sword	Iron Ore	3
Enchanted Sword	Silver Ore	3
Enchanted Sword	Gold Ore	1
Enchanted Robe	Magic Dust	1
Enchanted Robe	Spider Silk	5
Tide Warden	Giant Scales	5
Tide Warden	Spider Silk	3
Tidepiercer	Sharp Bill	8
Sand Guardian	ScarabShell	5
Sand Guardian	VultureFeather	7
Cactus Club	Cactus Segment	8
Cactus Club	Tough Branch	3
Abyssbreaker	Angler Lure	3
Abyssbreaker	Venomspike Tendril	3
Abyssbreaker	Iron Ore	5
Abyssbreaker	Silver Ore	4
Abyssbreaker	Gold Ore	2
Leviathan's Aegis	Void Membrane	5
Leviathan's Aegis	Giant Scales	5
Leviathan's Aegis	Angler Lure	2
Leviathan's Aegis	Venomspike Tendril	2



[NPC Defaults]
To display forge recipes for (place - a room):
	repeat through the Table of Forge Recipes:
		if the workshop entry is place:
			let current item be the forged item entry;
			let current price be the forge price entry;
			say "[current item][if current item is not Beginner's Sword and current item is not Beginner's Armor and current item is not Guard's Lance and current item is not Improved Armor][line break][end if]";
			if current item is not Beginner's Sword and the current item is not Beginner's Armor and current item is not Guard's Lance and current item is not Improved Armor:
				say "    Materials: ";
				let first ingredient be true;
				repeat through the Table of Forge Ingredients:
					if the recipe item entry is current item:
						if first ingredient is false:
							say ", ";
						say "[ingredient entry] * [quantity entry]";
						now first ingredient is false;
			say "[line break]    Cost: Gold * [current price][line break]";
			if the HP of current item is not 0:
				say "    HP: [HP of current item][line break]";
			if the ATK of current item is not 0:
				say "    ATK: [ATK of current item][line break]";
			if the DEF of current item is not 0:
				say "    DEF: [DEF of current item][line break]";
			say "[line break]";

A character is a kind of person.
Interacting with is an action applying to one thing.
Understand "interact with [someone]" and "talk to [someone]" and "discuss with [someone]" and "speak to [someone]" and "speak with [someone]" as interacting with.
Check interacting with:
	if the noun is not a character:
		say "You have nothing to discuss with [the noun]." instead.
Carry out interacting with:
	if the noun is Dealer:
		say "'Welcome, traveler! Tired of earning your gold the hard way? How about trying your luck at a game or two? We have [bold type]Sic Bo and Roulette[roman type], each offering a chance to win big! Just tell me which game you'd like to play, or [bold type]ask[roman type] me [bold type]about[roman type] any game if you'd like to learn its rules first.'";
	otherwise if the noun is Aeloria:
		if MainQuestStage is 1:
			say "Aeloria turns toward you, her expression growing serious.

'An ancient evil is stirring again. The Demon King, sealed within the Nether, is slowly waking, and his centuries-old prison is weakening. If he breaks free, darkness will swallow this world. For generations, heroes who could resonate with the sacred blade have risen to stop him and keep the peace. Yet after the last hero sealed him away, the blade shattered into four fragments across the Four Realms.

'Now you bear that same gift and must carry on their legacy. Defeat the guardians across the Four Realms and claim all four pieces. Once you bring them to me, I will use my divine power to forge the Holy Sword of Divine Judgment anew. With that blade in hand, we can face the Demon King, and whenever you are ready, I will open the path to the Nether.'

Aeloria looks at you with warmth and a hint of sorrow. 'I know this is a great deal to ask of someone who has only just arrived in an unfamiliar world. I would never ask this of you if there were another way. Yet I believe that, together, we can give this world another chance. Whatever path you choose, you need not face this unfamiliar world alone. The Four Realms are open to you now. Take your time, meet the people who call this world home, and prepare for whatever lies ahead. Whenever you need guidance, I will be here. You may also use [bold type]HELP[roman type] to review the commands. May the light watch over you.'[paragraph break]";
			[say "[bold type](Press any key to continue...)[roman type][paragraph break]";
			wait for any key;]
			now MainQuestStage is 2;
			try looking;
		otherwise if MainQuestStage is 2:
			say "'Tell me, how fares your journey? Let me see which fragments have found their way into your hands.'[paragraph break]";
			say "She raises one hand, and the golden light slowly passes over you. Each fragment in your possession responds with a brief shimmer, revealing itself to her divine sight.[paragraph break]";
			say "[bold type]Fragments Found:[roman type][line break]";
			if the player carries Divine Core:
				say "Divine Core[line break]";
			if the player carries Hilt Fragment:
				say "Hilt Fragment[line break]";
			if the player carries Blade Fragment:
				say "Blade Fragment[line break]";
			if the player carries Crossguard Fragment:
				say "Crossguard Fragment[line break]";
			say "[paragraph break][bold type]Fragments Remaining:[roman type][line break]";
			if the player does not carry Divine Core:
				say "Divine Core[line break]";
			if the player does not carry Hilt Fragment:
				say "Hilt Fragment[line break]";
			if the player does not carry Blade Fragment:
				say "Blade Fragment[line break]";
			if the player does not carry Crossguard Fragment:
				say "Crossguard Fragment[line break]";
			say "[line break]The golden light fades, and Aeloria lowers her hand. She regards you with a tender expression. 'Each fragment brings us one step closer to restoring the sacred sword. Do not let the distance ahead trouble you. I shall keep watch over your journey, just as I have watched over this world since its beginning.'";
		otherwise if MainQuestStage is 3:
			say "You place the four fragments into Aeloria's hands. She closes her eyes and begins to chant an ancient, melodious incantation. A surge of divine power bursts forth from her, enveloping the fragments in its radiance.[paragraph break]";
			say "Under the guidance of her divine power, the four fragments slowly draw together, their broken edges fitting perfectly into place. A stream of pure white light flows along the blade, erasing the cracks one by one wherever it passes. The shattered edge reforms into a sharp, flawless blade, while the wing-shaped ornaments on the crossguard unfold like a pair of spreading wings. Even the worn surface of the hilt is gradually restored, and the crystal at its center shines with ever-brighter brilliance. Before long, the Holy Sword of Divine Judgment is fully restored and placed into your hands.[paragraph break]";
			say "'At long last, the sacred sword is whole again. May its power guide you in the battle ahead.'[paragraph break]";
			say "You gained [bold type]Holy Sword of Divine Judgment[roman type]!";
			now Blade Fragment is off-stage;
			now Hilt Fragment is off-stage;
			now Crossguard Fragment is off-stage;
			now Divine Core is off-stage;
			now Holy Sword of Divine Judgment is carried by the player;
			now MainQuestStage is 4;
		otherwise if MainQuestStage is 4:
			say "'The final battle lies ahead. The journey will be perilous, so make sure you are fully prepared before we depart. Are you ready now?'[paragraph break][bold type](No return awaits beyond this point. Recommend saving.)[roman type][paragraph break]";
			if player consents:
				say "[line break]Aeloria raises one hand, her slender fingers sweeping through the air. A sharp tear splits the space before you, opening a rift into the unknown. You tighten your grip on the sword and follow Aeloria into the rift, with the world dissolves into darkness around you.";
				now player is in Nether;
				now MainQuestStage is 5;
			otherwise:
				say "[line break]Aeloria gives you a gentle, reassuring smile. 'Take your time. Make all the preparations you need before we set out.'";
		otherwise if MainQuestStage is 6:
			if EndingType is 3:
				say "Aeloria turns to you in the quiet light of the Central Temple, deep gratitude and wonder shining in her eyes as a warm smile softens her features. 'You did it. For the first time, the Demon King is gone for good, and the Four Realms are truly free. Words can hardly hold how grateful I am to you.'[paragraph break]";
				say "She pauses for a moment, looking at you with quiet affection. 'Now that lasting peace has come, do you wish to return to your own world? Or would you rather stay here a while longer and explore this realm at your own pace?'[paragraph break]Type [bold type]yes[roman type] to return to your original world, or [bold type]no[roman type] to stay and continue exploring.";
				if player consents:
					say "[line break]'I understand. Everything here has been brought to a true close, and your own world awaits.'[paragraph break]";
					say "Aeloria raises her hand gently as soft, golden light gathers around you. The familiar warmth of the Central Temple slowly dissolves into calm stillness.[paragraph break]";
					now player is in Bedroom;
					say "You slowly open your eyes as a sweet dream fades away, leaving behind a lingering warmth and the gentle rhythm of a peaceful day. When your fingers curl slightly, you find a tiny figurine of Aeloria resting in your palm, quiet proof that it was never merely a dream.";
					end the story;
				otherwise:
					say "[line break]'Then stay as long as you wish,' Aeloria says with a gentle nod. 'True peace rests over the realm now, and there is still much of this world to see at your own leisure.[paragraph break]";
					say "'Whenever you decide you are ready to return home, come back to the Central Temple and speak with me. I will be right here.'";
			otherwise:
				say "Aeloria turns to you in the quiet light of the Central Temple, a warm and genuine smile softening her features. 'You did it. The Demon King has been sealed once more, and the Four Realms are safe because of your courage. Thank you truly, from the bottom of my heart.'[paragraph break]";
				say "She pauses for a moment, looking at you thoughtfully. 'Now that the greatest threat is gone, do you wish to return to your own world? Or would you rather stay here a while longer and explore this realm at your own pace?'[paragraph break]Type [bold type]yes[roman type] to return to your original world, or [bold type]no[roman type] to stay and continue exploring.";
				if player consents:
					say "[line break]'I understand. Everything you need to do here is complete, and your own world awaits.'[paragraph break]";
					say "Aeloria raises her hand gently as soft, golden light gathers around you. The familiar warmth of the Central Temple slowly dissolves into calm stillness.[paragraph break]";
					now player is in Bedroom;
					say "You slowly open your eyes as a normal dream fades away, leaving behind only a quiet sense of warmth and the gentle rhythm of an ordinary day. What happened in that realm feels like a vivid and distant dream that has finally come to a peaceful close.";
					end the story;
				otherwise:
					say "[line break]'Then stay as long as you wish,' Aeloria says with a gentle nod. 'The realm is at peace now, and there is still much of this world to see at your own leisure.[paragraph break]";
					say "'Whenever you decide you are ready to return home, come back to the Central Temple and speak with me. I will be right here.'";
	otherwise if the noun is the Collector:
		say "'Greetings, traveler! I am a collector of all kinds of materials. My greatest passion is discovering and collecting rare materials from across the kingdom. If you have any materials to spare, I would be more than happy to exchange them for gold!'[paragraph break]To sell an item, type [bold type]sell [italic type]item name[roman type].";
	otherwise if the noun is the Tavern Keeper:
		say "'Welcome, traveler! Care for something to eat? Take a look at what we have to offer!'[paragraph break][bold type]TAVERN MENU[roman type][line break]Malted Ale: 500 Gold (HP +20)[line break]Roasted Meat: 800 Gold (ATK +3)[line break]Black Bread: 800 Gold (DEF +3)";
		if the mysterious stew purchased is false:
			say "[line break]Mysterious Stew: 4000 Gold (HP +100, ATK +10, DEF +10)";
		say "[paragraph break]To purchase an item, type [bold type]buy [italic type]item name[roman type].";
	otherwise if the noun is the Blacksmith:
		say "'Welcome, traveler. Looking to improve your weapon? You've come to the right place. I can forge sturdy weapons from the ores and materials you bring me. Take a look at what I can make.'[paragraph break]";
		say "[bold type]BLACKSMITH'S FORGE RECIPES[roman type][line break]";
		display forge recipes for Northeastern District;
		say "To forge an item, type [bold type]forge[roman type] followed by its name.";
	otherwise if the noun is the Armorer:
		say "'Welcome! A good adventurer knows that a reliable set of armor is just as important as a sharp weapon. I can craft protective equipment using ores, animal pelts, and other materials. Have a look at my available designs.'[paragraph break]";
		say "[bold type]ARMORER'S CRAFT RECIPES[roman type][line break]";
		display forge recipes for Armorer's Workshop;
		say "To craft an item, type [bold type]craft[roman type] followed by its name.";
	otherwise if the noun is the Northern Guard:
		if SignalFireQuestStage is 0:
			say "The guard glances toward the signal fires along the northern walls before turning back to you. 'We've been having trouble keeping the signal fires burning along the northern walls. Our supply of fuel is running dangerously low. We could use some help gathering the necessary materials. We need [bold type]Gel * 10 and Tough Branches * 10[roman type]. The northern guard is offering a reward of [bold type]Gold * 1000[roman type] for anyone who can deliver these supplies. Would you be willing to take on this task?'";
			if the player consents:
				now SignalFireQuestStage is 1;
				say "[line break]The guard gives an approving nod. 'Excellent! We shall be counting on you. Please bring the materials back here once you've gathered enough.'";
			otherwise:
				say "[line break]The guard gives a slight nod, accepting your decision. 'I understand. If you change your mind, feel free to come back.'";
		otherwise if SignalFireQuestStage is 1:
			if the stack count of Gel < 10 or the stack count of Tough Branch < 10:
				say "The guard looks over your supplies, then gives a slight shake of his head. 'Have you gathered the fuel materials yet? We need [bold type]Gel * 10 and Tough Branches * 10[roman type]. You currently have [bold type]Gel * [stack count of Gel] and Tough Branches * [stack count of Tough Branch][roman type]. Please return when you've collected everything.'";
			otherwise:
				say "The guard notices the materials you have collected and breaks into a relieved smile. 'Wonderful! You seem to have gathered everything we need. Would you like to hand over the materials and receive the reward of [bold type]Gold * 1000[roman type]?'";
				if the player consents:
					decrease the stack count of Gel by 10;
					decrease the stack count of Tough Branch by 10;
					if the stack count of Gel <= 0:
						now Gel is off-stage;
					if the stack count of Tough Branch <= 0:
						now Tough Branch is off-stage;
					increase the player's gold by 1000;
					now SignalFireQuestStage is 2;
					say "[line break]The guard accepts the materials with a grateful smile. He gives you a firm nod. 'Excellent work! These supplies should keep our signal fires burning for quite some time. The northern guard thanks you for your assistance. Here is your promised reward.'[paragraph break]";
					say "You received [bold type]Gold * 1000[roman type]!";
				otherwise:
					say "[line break]The guard nods and steps back slightly. 'No problem. You can keep the materials for now and bring them back whenever you're ready.'";
		otherwise if SignalFireQuestStage is 2:
			say "The guard gives you a warm smile as he notices you approaching. 'Thank you again for helping us replenish our fuel supplies. The signal fires are burning brightly once more, thanks to your efforts.'";
	otherwise if the noun is the Village Chief:
		if FishingBoatQuestStage is 0:
			say "The village chief gazes out toward the distant sea before turning to you. 'Have you ever heard the old stories about a mysterious island somewhere beyond the eastern sea? They say that great treasures lie buried there, waiting to be discovered. I've tried many times to find it myself, but every voyage ended without success.'[paragraph break]";
			say "He pauses for a moment, his expression growing more serious. 'On one of my return journeys, I saw something enormous moving beneath the water. I couldn't make out what it was, but its shadow was unlike anything I'd ever seen. I panicked and tried to get away as quickly as possible, only to strike a reef and badly damage my boat.'[paragraph break]";
			say "The village chief looks toward a small fishing boat resting near the pier. 'I've been hoping to repair it, but gathering all the necessary materials has proven difficult. I need [bold type]Tough Branches * 5, Iron Ore * 5, Silver Ore * 3, and Gel * 5[roman type]. If you can bring me everything I need, I'll give you the [bold type]repaired boat[roman type] as a reward. You could use it to travel across the sea and perhaps discover that mysterious island yourself. Would you be willing to help me?'";
			if the player consents:
				now FishingBoatQuestStage is 1;
				say "[line break]The village chief gives you an appreciative smile. 'Wonderful! I would be grateful for your help. Please come back once you've gathered everything.'";
			otherwise:
				say "[line break]The village chief nods understandingly. 'I understand. If you ever change your mind, I'll be here.'";
		otherwise if FishingBoatQuestStage is 1:
			if the stack count of Tough Branch < 5 or the stack count of Iron Ore < 5 or the stack count of Silver Ore < 3 or the stack count of Gel < 5:
				say "The village chief glances at the damaged boat near the pier. 'Have you managed to gather the materials yet? I need [bold type]Tough Branches * 5, Iron Ore * 5, Silver Ore * 3, and Gel * 5[roman type]. You currently have [bold type]Tough Branches * [stack count of Tough Branch], Iron Ore * [stack count of Iron Ore], Silver Ore * [stack count of Silver Ore], and Gel * [stack count of Gel][roman type]. Please come back when you've collected everything.'";
			otherwise:
				say "The village chief looks over your supplies, his face brightening with excitement. 'You've gathered everything! With these materials, I should be able to repair the boat properly. Would you like to hand them over and receive the repaired boat?'";
				if the player consents:
					decrease the stack count of Tough Branch by 5;
					decrease the stack count of Iron Ore by 5;
					decrease the stack count of Silver Ore by 3;
					decrease the stack count of Gel by 5;
					if the stack count of Tough Branch <= 0:
						now Tough Branch is off-stage;
					if the stack count of Iron Ore <= 0:
						now Iron Ore is off-stage;
					if the stack count of Silver Ore <= 0:
						now Silver Ore is off-stage;
					if the stack count of Gel <= 0:
						now Gel is off-stage;
					now the Fishing Boat is carried by the player;
					now FishingBoatQuestStage is 2;
					say "[line break]The village chief accepts the materials with a grateful smile. 'Excellent! I'll get to work right away.'[paragraph break]";
					say "After some time, the repairs are complete. The damaged sections of the hull have been replaced, and the boat is once again ready for a voyage. The village chief hands you the boat's ropes with a satisfied expression. 'It's yours now, traveler. May the sea guide you to places I've only dreamed of reaching.'[paragraph break]";
					say "You received the [bold type]Fishing Boat[roman type]!";
				otherwise:
					say "[line break]The village chief gives a small nod. 'No problem. You can hold on to the materials until you're ready.'";
		otherwise if FishingBoatQuestStage is 2:
			say "The village chief smiles as he sees you. 'How is the boat treating you? I hope it serves you well. Perhaps you'll succeed where I failed and discover what lies beyond the eastern sea.'";
	otherwise if the noun is Hooded Stranger:
		if HoodedTradeCompleted is true:
			say "The Hooded Stranger shakes his head. 'I'm afraid I have nothing more of value to offer you.'";
		otherwise:
			say "The stranger notices your gaze and slowly turns toward you. In a low, enticing voice, he whispers, 'Psst... interested in a little treasure hunt? I happen to have a map leading to a place filled with riches. It could be yours, for just [bold type]Gold Ore * 10[roman type]. What do you say? Care to make a deal?'";
			if player consents:
				if the stack count of Gold Ore < 10:
					say "[line break]The Hooded Stranger chuckles mockingly. 'Oh dear, it seems you're not quite as wealthy as I had hoped. Come back when you have enough Gold Ore, if you still know where to find me.'";
				otherwise:
					decrease the stack count of Gold Ore by 10;
					if the stack count of Gold Ore is 0:
						now Gold Ore is off-stage;
					now the player carries Treasure Map;
					now HoodedTradeCompleted is true;
					say "[line break]The Hooded Stranger hands you an old map. 'A wise choice, traveler. May fortune favor your journey.'[paragraph break]";
					say "You received [bold type]Treasure Map[roman type]!";
			otherwise:
				say "[paragraph break]You decline the offer. The Hooded Stranger gives a slight nod and pulls his cloak closer. 'Another time, perhaps.'";
	otherwise if the noun is Arena Receptionist:
		if ArenaStage is 3:
			say "The Arena Receptionist looks up from his parchment and gives you a congratulatory smile. 'Congratulations on becoming the arena champion! You've defeated all three challengers and proven yourself worthy of the title. I'm afraid there are no further rewards left to offer you here. You've earned your place among the arena's finest!'";
		otherwise:
			say "The Arena Receptionist notices you and enthusiastically gestures toward the arena. 'Welcome! Interested in joining our challenges? We have three formidable opponents waiting for anyone brave enough to step into the arena. Are you ready to take part?'";
			if player consents:
				say "[line break]The Arena Receptionist eagerly marks your name on his parchment. 'Excellent! Step right in. Your next opponent is waiting for you!'[paragraph break]You step onto the arena floor.[paragraph break]";
				now the player is in Arena;
			otherwise:
				say "[line break]The Arena Receptionist nods and returns to his parchment. 'No problem! The arena will be waiting whenever you feel ready.'";
	otherwise if the noun is Explorer:
		if DesertExplorerQuestStage is 0:
			say "The explorer notices you approaching and shifts his backpack aside, brushing some sand from his clothes.

'Oh, hello there! Always nice to meet another traveler out here. I'm an explorer, you see. I've been wandering through the desert collecting unusual things to take home as souvenirs. There are all sorts of fascinating treasures buried beneath those dunes!'

'Well, that was the plan, anyway. I got caught in a terrible sandstorm during my last expedition. Nearly lost my way out there, and by the time I made it back, most of my food and water were gone. I'm not in much shape to head out again just yet.'

'Since you're already traveling through these parts, perhaps you could lend me a hand? I'd love to get my collection back on track. I'm looking for [bold type]Cactus Segment * 3, Scarab Shell * 2, and Vulture Feather * 3[roman type]. In return, I can offer you [bold type]Gold * 2000[roman type] and a rather handy [bold type]Compass[roman type]. It's an old traveling instrument, but quite reliable. What do you say?'";
			if player consents:
				now DesertExplorerQuestStage is 1;
				say "[line break]The explorer's face brightens. 'Wonderful! I knew I could count on a fellow traveler. I'll be right here, sorting through what I've managed to salvage. Good luck out there!'";
			otherwise:
				say "[line break]The explorer gives a small shrug. 'Can't blame you. The desert isn't exactly the most welcoming place. Well, if you happen to change your mind, you know where to find me.'";
		otherwise if DesertExplorerQuestStage is 1:
			if the stack count of Cactus Segment < 3 or the stack count of ScarabShell < 2 or the stack count of VultureFeather < 3:
				say "The explorer rummages through his backpack, checking his collection before looking back at you. 'Hmm, looks like we're not quite there yet. I'm still looking for [bold type]Cactus Segments * 3, Scarab Shells * 2, and Vulture Feathers * 3[roman type]. You currently have [bold type]Cactus Segments * [stack count of Cactus Segment], Scarab Shells * [stack count of ScarabShell], and Vulture Feathers * [stack count of VultureFeather][roman type]. Keep an eye out for the rest!'";
			otherwise:
				say "The explorer's eyes light up as he examines the materials you've gathered. 'Well, would you look at that! These are exactly what I've been searching for. My collection is finally coming together! Shall we make a deal? I'll give you the promised [bold type]Gold * 2000[roman type] and [bold type]Compass[roman type] in exchange for these treasures. What do you say?'";
				if the player consents:
					decrease the stack count of Cactus Segment by 3;
					decrease the stack count of ScarabShell by 2;
					decrease the stack count of VultureFeather by 3;
					if the stack count of Cactus Segment <= 0:
						now Cactus Segment is off-stage;
					if the stack count of ScarabShell <= 0:
						now ScarabShell is off-stage;
					if the stack count of VultureFeather <= 0:
						now VultureFeather is off-stage;
					increase the player's gold by 2000;
					now the player carries Compass;
					now DesertExplorerQuestStage is 2;
					say "[line break]The explorer eagerly takes the materials and carefully arranges them inside his backpack, making sure each piece is safely packed away. He then hands you a pouch of gold and a small pocket-watch-shaped compass. 'A fine addition to my collection! And here's your reward. This little compass has traveled farther than you might imagine. Its needle always points south, no matter where you are. It might just save you from suffering the same fate I did!'[paragraph break]";
					say "You received [bold type]Gold * 2000[roman type] and [bold type]Compass[roman type]!";
				otherwise:
					say "[line break]The explorer carefully looks over the materials once more before nodding. 'Fair enough! No need to rush a deal. Just let me know when you're ready. I'll keep my backpack open.'";
		otherwise if DesertExplorerQuestStage is 2:
			say "The explorer gives you a cheerful wave. 'Ah, there you are! I've been sorting through those wonderful finds you brought me. They're going to make some excellent souvenirs! And how's that compass treating you? I told you it was reliable. Well, I won't keep you any longer. There's still plenty of desert out there waiting to be explored!'";
	otherwise if the noun is Match Girl:
		if MatchGirlQuestStage is 0:
			if MatchGirlRefusedOnce is false:
				say "The little girl looks up at you with wide, tired eyes. Her voice is quiet and hesitant, almost pleading.

	'Excuse me, sir... Would you like to buy some matches? They're very good quality, I promise. Just one strike is enough to bring a bright, warm flame. You can have a box for just [bold type]Gold * 50[roman type]. Would you... would you like to buy one?'";
			otherwise:
				say "The little girl looks up hopefully as you approach again, her voice soft and earnest.

	'Excuse me, sir... Have you thought it over? These matches really are very good quality, and they're not expensive at all, only [bold type]Gold * 50[roman type]. Would you like to buy one now?'";
			if the player's gold < 50:
				say "[line break]The little girl glances down, then lowers her head softly. 'Oh... I'm sorry. It seems you don't have enough gold right now. That's all right, sir.'";
			otherwise if player consents:
				decrease the player's gold by 50;
				now the player carries Box of Matches;
				now MatchGirlQuestStage is 1;
				say "[line break]The little girl's face brightens as she takes the gold and hands you a box of matches. She presses the rest of her cloth bag close to her chest, looking deeply relieved.[paragraph break]";
				say "'Thank you, sir! I've finally sold enough matches! Now I can go home. Father won't beat me tonight!' She clutches her remaining matches and hurries away.";
				say "[line break]You received [bold type]Box of Matches[roman type]!";
				now Match Girl is off-stage;
			otherwise:
				say "[line break]A trace of disappointment crosses the little girl's face. She lowers her eyes and quietly says, 'I understand, sir. But they really work well, I promise. If you change your mind, please come back if you can.'";
				now MatchGirlRefusedOnce is true;
	otherwise if the noun is Apprentice:
		if OreCollectionQuestStage is 0:
			say "The young apprentice wipes a streak of soot from his forehead with the back of his arm before turning to you. His voice carries an eager earnestness mixed with a touch of shyness.

	'Oh, hello there! Are you looking to get something forged? I hate to bother you right away, but we're in a tight spot at the forge. Our raw ores are running dangerously low, and we don't have enough stock to keep hammering out weapons. Master asked me to round up more, and I'm trying to do my part, though I could really use a hand. We need [bold type]Iron Ore * 8, Silver Ore * 5, and Gold Ore * 3[roman type]. I can offer you [bold type]Gold * 2000[roman type] if you bring them in. Would you be willing to help me out?'";
			if player consents:
				now OreCollectionQuestStage is 1;
				say "[line break]The apprentice lets out a breath of relief, his shoulders dropping as a bright, hopeful grin spreads across his smudged face. 'That's wonderful! Thank you so much for stepping up. I'll stay right here and sort through whatever scraps and ore we still have left. Please bring the ores back once you've gathered enough.'";
			otherwise:
				say "[line break]The apprentice rubs the back of his neck, looking a little crestfallen as he nods. 'I understand. No need to apologize. If you happen to change your mind later, please come back and see me. Our racks are looking awfully bare.'";
		otherwise if OreCollectionQuestStage is 1:
			if the stack count of Iron Ore < 8 or the stack count of Silver Ore < 5 or the stack count of Gold Ore < 3:
				say "The apprentice squints at your pack and taps a finger against a small, soot stained tally board in his hand. 'Hmm, let me see what you've got so far. We're still short on a few pieces. I need [bold type]Iron Ore * 8, Silver Ore * 5, and Gold Ore * 3[roman type]. Right now you've got [bold type]Iron Ore * [stack count of Iron Ore], Silver Ore * [stack count of Silver Ore], and Gold Ore * [stack count of Gold Ore][roman type]. Keep at it and bring the rest back when you're ready.'";
			otherwise:
				say "The apprentice's eyes widen as he spots the gleam of the ores, a burst of excitement breaking through his dusty composure. 'Whoa, look at those! These are just what we need. With this haul, we can finally get back to forging weapons properly. Would you like to hand them over for the promised [bold type]Gold * 2000[roman type]?'";
				if the player consents:
					decrease the stack count of Iron Ore by 8;
					decrease the stack count of Silver Ore by 5;
					decrease the stack count of Gold Ore by 3;
					if the stack count of Iron Ore <= 0:
						now Iron Ore is off-stage;
					if the stack count of Silver Ore <= 0:
						now Silver Ore is off-stage;
					if the stack count of Gold Ore <= 0:
						now Gold Ore is off-stage;
					increase the player's gold by 2000;
					now OreCollectionQuestStage is 2;
					say "[line break]The apprentice scoops up the ores as if they were treasures and carries them over to the workbench, testing the heft of a piece before turning back with a wide, grateful grin. 'Awesome work! This will keep the forge humming for a good while. Master is going to be thrilled when he sees this. Just as promised, here's your reward. Thank you again!'[paragraph break]";
					say "You received [bold type]Gold * 2000[roman type]!";
				otherwise:
					say "[line break]The apprentice nods earnestly, stepping back a pace while keeping an admiring eye on your ores. 'Sure thing. Hang onto them as long as you need. Whenever you're ready to trade, just bring them right back to me.'";
		otherwise if OreCollectionQuestStage is 2:
			say "The apprentice greets you with a lively, confident grin, looking much more at ease than when you first met. 'Hey again! Thanks a ton for bringing us those ores. The forge has been lively ever since, and Master doesn't have to worry about running dry anymore. You really saved us a lot of trouble!'";
	otherwise if the noun is Painter:
		if PainterQuestStage is 0:
			say "The painter pauses with a brush poised near his palette and turns toward you, a warm, artistic gleam in his eyes. 'Ah, hello there! Look at the light across these blooming fields. I came all this way to capture the colors of the blossoms before the wind shifts, yet my sessions keep getting broken up by wild beasts charging through the plains. Those wolves and boars dash about so recklessly that I fear for my canvas and paint pots every time. Could you help drive them back? I need [bold type]Wolves * 5 and Boars * 5 defeated [roman type], and I can offer you [bold type]Gold * 500[roman type] for the trouble. Would you lend a hand?'";
			if player consents:
				now PainterQuestStage is 1;
				now WolfKillCount is 0;
				now BoarKillCount is 0;
				say "[line break]The painter lets out a light, relieved laugh and wipes a dab of color from his thumb with a rag. 'Splendid! You have my sincere thanks. Once those restless beasts are dealt with, I can finally set my colors down in peace. I will be right here working on the sketch.'";
			otherwise:
				say "[line break]The painter gives a gentle, wistful nod and turns back to study the flowers ahead of him. 'I see. No harm done at all. If you change your mind later, come by whenever you wish. The blossoms will still be waiting.'";
		otherwise if PainterQuestStage is 1:
			if WolfKillCount < 5 or BoarKillCount < 5:
				say "The painter steps back a pace from his easel, tilting his head as he measures the scene before answering you. 'Have you managed to clear out those unruly animals yet? I need [bold type]Wolves * 5 and Boars * 5 defeated[roman type]. So far you have taken down [bold type]Wolves * [WolfKillCount] and Boars * [BoarKillCount][roman type]. Take your time, and deal with the rest when you can.'";
			otherwise:
				increase the player's gold by 500;
				now PainterQuestStage is 2;
				say "The painter sets his brush neatly across his paintbox and looks at you with bright, unhurried delight. 'You actually did it! Without wolves and boars charging through the grass, I can finally lay down the rest of the colors without watching my back. Please take this reward of [bold type]Gold * 500[roman type] with my deepest gratitude. Now the plains can keep their quiet grace, and I can finish this piece properly!'[paragraph break]";
				say "You received [bold type]Gold * 500[roman type]!";
		otherwise if PainterQuestStage is 2:
			say "The painter stands a little back from his easel, squinting thoughtfully as he adds delicate highlights to the canvas. 'Ah, welcome back! Thanks to your help, the painting is nearly coming together just the way I imagined. Doesn't the color of these flowers feel almost alive out here?'";

[NPC1 --- Collector]
Collector is a character in the Eastern District.
The description of the Collector is "A middle-aged merchant stands behind a small collection of materials and curiosities. His eyes light up whenever he notices something unusual. He seems particularly interested in collecting materials from distant lands."

The pending sale is an object variable.
The pending sale is nothing.
The sale payment is a number variable.
Selling is an action applying to one thing.
Understand "sell [something]" as selling.
Selling quantity is an action applying to one number.
Understand "sell [number]" as selling quantity.

Check selling:
	if the Collector is not visible:
		say "There is no merchant nearby to trade with." instead;
	if the noun is not a material:
		say "The Collector shakes his head. 'I'm afraid I only collect materials. I have no interest in anything else.'" instead;
	if the noun is not carried by the player:
		say "You do not have the [noun]." instead;
	if the stack count of the noun <= 0:
		say "You do not have any [noun] to sell." instead.	
Carry out selling:
	now the pending sale is the noun;
	say "'Ah, [printed name of the noun]! An interesting find indeed. How many would you like to sell?'[paragraph break]";
	say "You currently have [stack count of the noun]. Enter [bold type]sell[roman type] followed by the quantity you wish to sell.".

Check selling quantity:
	if the Collector is not visible:
		say "There is no merchant nearby to trade with." instead;
	if the pending sale is nothing:
		say "You need to choose a material to sell first." instead;
	if the number understood <= 0:
		say "You must enter a quantity greater than zero." instead;
	if the number understood > the stack count of the pending sale:
		say "You do not have that many [pending sale]. You currently have [stack count of the pending sale]." instead.
Carry out selling quantity:
	now the sale payment is the number understood * the sell value of the pending sale;
	say "The Collector examines the materials carefully before making an offer.[paragraph break]";
	say "'I can offer you [bold type]Gold * [sale payment][roman type] for [the number understood] [printed name of the pending sale]. Does that sound fair?'[paragraph break]";
	if the player consents:
		decrease the stack count of the pending sale by the number understood;
		increase the player's gold by the sale payment;
		say "[line break]The Collector happily takes the materials and hands you [bold type]Gold * [sale payment][roman type].";
		if the stack count of the pending sale is 0:
			say "You have sold all your [pending sale].";
			now the pending sale is off-stage;
		otherwise:
			say "You have [stack count of the pending sale] [pending sale] remaining.";
	otherwise:
		say "[line break]You decide not to sell the materials. The Collector puts them back on the counter.";
	now the pending sale is nothing.

[NPC2 --- Tavern Keeper]
Tavern Keeper is a character in the Drunken Griffin Tavern.
The description of the Tavern Keeper is "A friendly-looking man stands behind the counter, wiping a wooden tankard with a cloth. His broad smile and welcoming manner make him seem accustomed to serving travelers from all across the kingdom."

The mysterious stew purchased is a truth state variable.
The mysterious stew purchased is false.
The pending purchase is a number variable.

The block buying rule is not listed in the check buying rulebook.
Purchasing is an action applying to one topic.
Understand "buy [text]" and "purchase [text]" as purchasing.
Check purchasing:
	if the location is not the Drunken Griffin Tavern:
		say "There is no shopkeeper nearby to sell you anything." instead;
	if the topic understood matches "malted ale" or the topic understood matches "ale":
		now pending purchase is 1;
	otherwise if the topic understood matches "roasted meat" or the topic understood matches "meat":
		now pending purchase is 2;
	otherwise if the topic understood matches "black bread" or the topic understood matches "bread":
		now pending purchase is 3;
	otherwise if the topic understood matches "mysterious stew" or the topic understood matches "stew":
		if the mysterious stew purchased is true:
			say "The Tavern Keeper shrugs. 'I'm afraid there won't be another serving. I've long forgotten where those peculiar ingredients came from, and there was only enough to prepare that single bowl. A pity, really. It was quite a remarkable recipe.'" instead;
		now pending purchase is 4;
	otherwise:
		say "The Tavern Keeper shakes his head. 'I'm afraid we don't have that on the menu.'" instead;
	if (pending purchase is 1 and player's gold < 500) or (pending purchase is 2 and player's gold < 800) or (pending purchase is 3 and player's gold < 800) or (pending purchase is 4 and player's gold < 4000):
		say "The Tavern Keeper glances at your coin pouch and gives a slight shake of his head. 'I'm afraid you don't have enough gold for that, traveler. Come back when your purse is a little heavier.'" instead.
Carry out purchasing:
	if pending purchase is 1:
		say "The Tavern Keeper fills a wooden tankard with freshly brewed malted ale and slides it across the counter. 'A fine drink to warm your spirits, traveler. Would you like a tankard?'";
	otherwise if pending purchase is 2:
		say "The Tavern Keeper sets a large piece of roasted meat on the counter. Its crispy skin glistens with seasoning, and the savory smell is enough to make your mouth water. 'A hearty meal for a hungry adventurer! Try it?'";
	otherwise if pending purchase is 3:
		say "A dark, freshly baked loaf rests on the counter. Its thick crust gives way to a dense interior, making it look like the kind of simple food favored by travelers and common folk. 'Nothing fancy, but it will keep you going for quite some time. Have a piece?'";
	otherwise if pending purchase is 4:
		say "The Tavern Keeper brings out a carefully prepared bowl of steaming stew. Strange ingredients of unfamiliar shapes and colors float in its rich broth, releasing an aroma you cannot quite identify. 'This recipe is unlike anything else I serve. It may be worth a taste, if you are feeling adventurous. Would you like to purchase it?'";
	if the player consents:
		if pending purchase is 1:
			decrease player's gold by 500;
			increase HP of player by 20;
			say "[line break]You take a long drink from the tankard. The ale has a smooth, slightly bitter taste, with a pleasant warmth lingering in your chest. By the time you set the empty tankard down, the weariness of your journey seems to have faded away. You feel more vigorous than before.[line break][bold type]Your HP increases by 20.[roman type]";
		otherwise if pending purchase is 2:
			decrease player's gold by 800;
			increase ATK of player by 3;
			say "[line break]The first bite reveals tender meat beneath its crisp, flavorful crust. You quickly finish the entire serving, savoring every mouthful. The satisfying meal leaves you feeling remarkably energized, with renewed strength in your arms and legs.[line break][bold type]Your ATK increases by 3.[roman type]";
		otherwise if pending purchase is 3:
			decrease player's gold by 800;
			increase DEF of player by 3;
			say "[line break]You break off a few pieces and chew through the firm bread. Its earthy flavor is simple and somewhat bitter, but it proves surprisingly filling. A sense of steadiness settles over you, as though your body has grown better accustomed to enduring hardship.[line break][bold type]Your DEF increases by 3.[roman type]";
		otherwise if pending purchase is 4:
			decrease player's gold by 4000;
			increase HP of player by 100;
			increase ATK of player by 10;
			increase DEF of player by 10;
			now mysterious stew purchased is true;
			say "[line break]You slowly taste the mysterious stew, but its flavor is impossible to describe. Each spoonful seems to reveal something different, as though the ingredients themselves were constantly changing. Once the bowl is empty, an extraordinary sensation washes over you. A strange energy surges through your veins, spreading from your fingertips to every part of your body. For a fleeting moment, you feel as though you have been reborn, blessed with strength far beyond your former limits.[line break][bold type]Your HP increases by 100.[line break]Your ATK increases by 10.[line break]Your DEF increases by 10.[roman type]";
	otherwise:
		say "[line break]You reconsider the purchase and put your coin pouch away. The Tavern Keeper gives a polite nod before returning the food and drink to the counter. 'No worries, traveler. Let me know if you change your mind.'".

[NPC3 & 4 --- Blacksmith & Armorer]
Blacksmith is a character in Northeastern District.
The description of Blacksmith is "A skilled blacksmith who specializes in forging weapons from raw ores. With years of experience and a deep understanding of metalworking, he can turn ordinary materials into reliable weapons worthy of an adventurer."

Armorer is a character in Armorer's Workshop.
The description of Armorer is "A talented armorer with a keen eye for craftsmanship and detail.  She specializes in crafting armor from a wide range of raw materials, including ores, animal pelts, and other natural resources."

The selected forge item is a forgeable item variable.
The selected workshop is a room variable.
The selected forge price is a number variable.
The materials sufficient is a truth state variable.

Forging is an action applying to one topic.
Understand "forge [text]" and "craft [text]" and "make [text]" and "produce [text]" as forging.
Check forging:
	if the topic understood is not a topic listed in the Table of Forge Recipes:
		say "That item is not among the available recipes. Speak with the craftsman to see what can be forged." instead;
	now the selected forge item is the forged item entry;
	now the selected workshop is the workshop entry;
	now the selected forge price is the forge price entry;
	if the player carries the selected forge item:
		say "You already possess this equipment. There is no need to forge another one." instead;
	if the location is not the selected workshop:
		say "You must bring the required materials to the appropriate workshop before this item can be forged." instead;
	if the player's gold < the selected forge price:
		say "You do not have enough gold to cover the crafting fee. The craftsman will not begin work until the payment is settled." instead;
	now the materials sufficient is true;
	repeat through the Table of Forge Ingredients:
		if the recipe item entry is the selected forge item:
			if the stack count of the ingredient entry < the quantity entry:
				now the materials sufficient is false;
				say "Insufficient materials: [quantity entry] [printed name of ingredient entry] required, but you only have [stack count of ingredient entry].";
	if the materials sufficient is false:
		stop the action.
Carry out forging:
	decrease the player's gold by the selected forge price;
	repeat through the Table of Forge Ingredients:
		if the recipe item entry is the selected forge item:
			decrease the stack count of the ingredient entry by the quantity entry;
			if the stack count of the ingredient entry <= 0:
				now the ingredient entry is off-stage;
	now the selected forge item is carried by the player;
	say "The craftsman gathers the required materials and begins working at the forge. The rhythmic clang of the hammer echoes through the workshop as sparks fly from the anvil. After some time, the work is complete. You receive [bold type][a selected forge item][roman type]!";

[NPC5 --- Northern Guard / Side Quest 1 --- Signal Fire]
The SignalFireQuestStage is a number variable.
The SignalFireQuestStage is 0.

Northern Guard is a character in Northern District.
The description of Northern Guard is "A seasoned soldier assigned to guard the northern district of the kingdom. He wears a sturdy set of armor bearing the kingdom's insignia, with a sword hanging at his side. His watchful eyes frequently scan the distant mountains and the surrounding walls, reflecting years of experience keeping the northern frontier secure."

[NPC6 --- Village Chief / Side Quest 2 --- Fishing Boat]
The FishingBoatQuestStage is a number variable.
The FishingBoatQuestStage is 0.

Village Chief is a character in Coastal Fishing Village.
The description of Village Chief is "An elderly fisherman who has served as the village chief for many years. His weathered face and experienced eyes reflect a lifetime spent at sea. Despite his age, he remains energetic and deeply knowledgeable about the surrounding waters."

[NPC7 --- Hooded Stranger]
The HoodedTradeCompleted is a truth state variable.
The HoodedTradeCompleted is false.

Hooded Stranger is a character in Eastern District.
The description of Hooded Stranger is "A mysterious figure dressed in a long black cloak, which conceals most of his body and the upper half of his face. Only the lower part of his face remains visible beneath the hood, leaving his identity impossible to determine."

[NPC8 --- Arena Receptionist]
The ArenaStage is a number variable.
The ArenaStage is 0.

Arena Receptionist is a character in Northwestern District.
The description of Arena Receptionist is "A lively man holding a rolled-up parchment in one hand, carefully recording the names and details of contestants and spectators. He frequently calls out to passing travelers, inviting them to witness the fierce battles taking place within the arena."

[NPC9 --- Explorer / Side Quest 3 --- Compass]
The DesertExplorerQuestStage is a number variable.
The DesertExplorerQuestStage is 0.

Explorer is a character in Forgotten Road.
The description of Explorer is "A weary-looking explorer dressed in well-worn travel clothes. Sand covers parts of his clothing and backpack, suggesting that he has recently traveled through the desert. He rests against one of the weathered sandstone walls, taking a moment to recover from his journey."

[NPC10 -- Match Girl / Side Quest 4 --- Matches]
The MatchGirlQuestStage is a number variable.
The MatchGirlQuestStage is 0.
MatchGirlRefusedOnce is a truth state variable.
MatchGirlRefusedOnce is false.

Match Girl is a character in Northern Frontier.
The description of Match Girl is "A young girl stands barefoot on the cold ground, wearing a thin and tattered red coat. She holds a small cloth bag tightly against her chest to keep several boxes of matches safe inside. Her body trembles involuntarily from the cold."

The MatchGirlVisitCount is a number variable.
The MatchGirlVisitCount is 0.

Carry out going to Northern Frontier:
	if MatchGirlQuestStage is 0:
		increment MatchGirlVisitCount;
		if MatchGirlVisitCount >= 4:
			now MatchGirlQuestStage is 2;
			now Match Girl is off-stage;
			now Small Gravestone is in Cemetery;
			say "As you step into Northern Frontier once again, the wind feels even colder than before. The small cloth bag and the thin red coat are nowhere to be seen. In the small corner where she used to crouch, only a few burnt out matchsticks lie scattered upon the ground.";

[NPC11 --- Apprentice / Side Quest 5 --- Ore Collection]
The OreCollectionQuestStage is a number variable.
The OreCollectionQuestStage is 0.

Apprentice is a character in Northeastern District.
The description of Apprentice is "A young apprentice working under the local blacksmith. His clothes are stained with soot and dust, and a small leather apron is tied around his waist. He appears to be occupied with sorting through the various materials used for forging."

[NPC12 --- Painter / Side Quest 6 --- Monster Clearance]
The PainterQuestStage is a number variable.
The PainterQuestStage is 0.
WolfKillCount is a number variable.
BoarKillCount is a number variable.

Painter is a character in Blossom Plains.
The description of Painter is "A middle-aged painter dressed in a loose linen shirt and a pair of worn trousers. A leather satchel hangs from his shoulder, carrying brushes, paints, and other supplies. He stands before a wooden easel, carefully capturing the beauty of the blooming flowers across the plains."

[NPC13 --- Travelers / Tavern Background NPC]
Traveler is an undescribed character in Drunken Griffin Tavern.
Understand "Travelers" and "traveler" as Traveler.
The description of Traveler is "A lively crowd of adventurers from all across the kingdom fills the tavern. Some wear shining armor, while others sport feathered hats and travel-worn cloaks. A few raise their mugs in cheerful toasts, sharing tales of their journeys, while others have already had too much to drink and lie asleep on the tables. The room is filled with laughter, conversation, and the occasional loud snore."

Instead of interacting with traveler:
	say "[one of]A scarred mercenary in dented plate leans across the table and speaks in a low, warning voice. 'Word of advice, friend. Stay clear of the northern mountain caves unless you're ready for a fight. Strange rumbling sounds keep echoing out of there, and people swear the ground itself is shaking.'[or]A young bard with a feathered cap smiles softly while swirling his wine. 'Tales say a Fairy Queen dwells somewhere deep in the southern forest. Few ever see her, and even fewer claim to know what draws her favor.'[or]A salt-weathered sailor slams his mug down with wide, startled eyes. 'I swear on the open sea, a storm blew my ship onto a strange eastern island. There were crabs standing as tall as a grown man, and they hit like battering rams.'[or]A dusty scout shrugs with a casual grin as he wipes his blade. 'I spotted an old, broken-down wagon left to rot beside the road the other day. Inside the wreck sat a yellowed bamboo scroll covered in ancient writing I couldn't read at all, so I left it right where it was.'[or]A sunburned caravan guide grips your arm with a tense look. 'Never step into the desert without a compass. I got caught in a massive sandstorm once and lost all sense of direction, and I barely made it out alive.'[at random]".
	
[NPC14 --- Guests / Tavern South Background NPC]
Guest is an undescribed character in TavernSouth.
Understand "Guests" and "guest" as Guest.
The description of Guest is "A crowd of gamblers, thrill-seekers, and chancers packs the entertainment area. Some lean eagerly over card tables or shake wooden dice cups with hopeful eyes, while others crowd around the spinning roulette wheel with flushed cheeks. A few flash heavy coin purses with wide grins, while others slump in their chairs nursing empty mugs and bitter looks."

Instead of interacting with guest:
	say "[one of]A beaming gambler tosses a handful of silver coins into the air and laughs loudly. 'I actually did it. The wheel landed right where I called it, and my luck is blazing tonight.'[or]A pale man buries his face in his hands and groans in misery. 'I bet every coin I had on a single roll of the dice. Why did I get so greedy, I should have walked away while I was ahead.'[or]A grinning merchant slaps the table in pure delight. 'Seven and a high number in a row, the dice gods are smiling on me today. Come on, let us raise a glass before my streak runs out.'[or]A trembling gambler covers his face with both hands and sobs quietly. 'Everything is gone, my savings, my ring, all of it lost on that spin. I swore I would stop after one more try and now I regret it with every breath.'[or]A rosy-cheeked regular rubs his hands together with a triumphant smirk. 'You never know when fortune will swing your way in this corner. Keep your nerve and watch the wheel, you might get lucky too.'[at random]".

[NPC15 --- Merchants / Eastern District Background NPC]
Merchant is an undescribed character in Eastern District.
Understand "Merchants" and "merchant" and "vendors" and "vendor" as Merchant.
The description of Merchant is "[one of]A stallholder tosses a folded bolt of rough linen onto the counter and calls out a price to someone passing by.[or]A vendor leans over a crate of red apples, holding up a copper coin while keeping a sharp eye on the balance scale.[or]A busy merchant wipes sweat from his brow with a dusty sleeve before shouting another deal over the street noise.[or]A shopkeeper taps the lid of a small wooden chest full of odd trinkets and murmurs an asking price to a buyer.[or]A market seller ties the neck of a burlap sack packed with turnips and waves a hand toward the bustling lane.[or]A fruit peddler stacks ripe pears into a tidy pile without ever looking up from his work.[at random]".

Instead of interacting with merchant:
	say "[one of]'Keep moving, friend, my counter is packed today and folks are already waiting on me.'[or]'Hold on a moment, the rush along this row of stalls never really slows down once noon hits.'[or]A busy stallholder gives you a quick nod and a tight smile without breaking the rhythm of his sales pitch.[or]A vendor glances your way for half a second, offers a brief wave, and turns right back to weighing goods.[at random]".


[NPC16 --- Shoppers / Eastern District Background NPC]
Shopper is an undescribed character in Eastern District.
Understand "Shoppers" and "shopper" and "customers" and "customer" and "crowds" and "crowd" as Shopper.
The description of Shopper is "[one of]A hurried passerby slips past you to get around a rattling carriage wheel on the cobblestones.[or]A townsfolk buyer holds a warm loaf of bread close to his chest and squeezes through the crowd without slowing down.[or]A hungry customer takes a quick bite from a meat skewer and weaves between two stalls toward the shade.[or]A shopper points at a bright shawl hanging on a rack and leans in close to a seller.[or]A nimble buyer ducks beneath a canvas awning and steps around a cluster of folks gathered near the horses.[or]A traveler with a worn leather satchel hurries down the lane with an easy grin.[at random]".

Instead of interacting with shopper:
	say "[one of]'Excuse me, just trying to squeeze past before another cart rolls through.'[or]'Watch your step near the horses, the cobbles get slick and crowded around here.'[or]'Catch you later, the road is calling and I still have a few errands left before dusk.'[or]A hurried passerby gives a brief nod in passing and keeps right on walking.[or]Someone in the crowd offers a quick wave and a friendly grin before drifting off toward the stalls.[at random]".

[NPC17 --- Dealer / Mini-Games]
Dealer is a character in TavernSouth.
The description of Dealer is "A plump, balding middle-aged man with a round face and a slightly greasy appearance. His small, watchful eyes suggest a much sharper mind than his harmless-looking features would imply. A sly, inviting smile rests on his face, giving him an oddly persuasive charm."

A game is a kind of thing.
A game has a text called game rules.
Sic Bo is a scenery game in TavernSouth.
Roulette is a scenery game in TavernSouth.
Sic Bo is undescribed.
Roulette is undescribed.

The game rules of Sic Bo is "Welcome to Sic Bo! The game is played with three six-sided dice, with a total possible score ranging from 3 to 18. You can bet on whether the total will be [bold type]Big[roman type] (11 ~ 17) or [bold type]Small[roman type] (4 ~ 10), predict an [bold type]Specific Total[roman type] between 4 and 17, or try your luck with [bold type]Double[roman type] (exactly two dice showing the same number) and [bold type]Triple[roman type] (all three dice showing the same number).[paragraph break][bold type]How to Play:[roman type][line break]1. Choose Your Bet: Select [bold type]Big, Small, Specific Number, Double, or Triple[roman type]. Some bets require you to specify a number to make your prediction.[line break]2. Place Your Bet: Enter the amount of Gold you wish to wager.[line break]3. Roll the Dice: The dealer rolls three dice. If the result matches your prediction, you win and receive your original wager plus the winnings. Otherwise, your wager is lost. May fortune favor your roll![paragraph break][bold type]Bet Types and Payouts:[roman type][line break]Big (11 ~ 17): [bold type]1:1[roman type][line break]Small (4 ~ 10): [bold type]1:1[roman type][line break]Specific Number:[line break]4 or 17: [bold type]60:1[roman type][line break]5 or 16: [bold type]20:1[roman type][line break]6 or 15: [bold type]18:1[roman type][line break]7 or 14: [bold type]12:1[roman type][line break]8 or 13: [bold type]8:1[roman type][line break]9, 10, 11, or 12: [bold type]6:1[roman type][line break]Double (Exactly two matching dice): [bold type]11:1[roman type][line break]Triple (Three matching dice): [bold type]180:1[roman type][paragraph break]".
The game rules of Roulette is "Welcome to Roulette! The wheel contains 37 numbered pockets, ranging from 0 to 36. The 0 pocket is [bold type]green[roman type], odd numbers are [bold type]red[roman type], and even numbers are [bold type]black[roman type].[paragraph break][bold type]How to Play:[roman type][line break]1. Choose Your Color: Select [bold type]green, red, or black[roman type].[line break]2. Place Your Bet: Enter the amount of gold you wish to wager.[line break]3. Spin the Wheel: The dealer spins the wheel and launches a small steel ball onto its surface. If the ball lands on a pocket matching your chosen color, you win and receive your original wager plus the winnings. Otherwise, your wager is lost. May fortune favor you![paragraph break][bold type]Payouts:[roman type][line break]Green (0): [bold type]35:1[roman type][line break]Red (Odd): [bold type]1:1[roman type][line break]Black (Even): [bold type]1:1[roman type]";

Instead of examining a game:
	say "[game rules of the noun]";

Instead of asking Dealer about something:
	if the topic understood matches the text "Sic Bo" or the topic understood matches the text "Sic bo" or the topic understood matches the text "sic bo" or the topic understood matches the text "sic Bo":
		say "[game rules of Sic Bo]";
	otherwise if the topic understood matches the text "Roulette" or the topic understood matches the text "roulette":
		say "[game rules of Roulette]";
	otherwise:
		say "'I'm afraid I can only explain the rules of [bold type]Sic Bo and Roulette[roman type].'";


A person can be occupied or unoccupied.
A person is usually unoccupied.

GameStage is a number variable.
CurrentGame is a game variable.
GameBet is a number variable.

RouletteColor is a text variable.
RouletteResultColor is a text variable.
RouletteNumber is a number variable.

SicBoBetType is a text variable.
SicBoChoice is a number variable.

SicBoDie1 is a number variable.
SicBoDie2 is a number variable.
SicBoDie3 is a number variable.

SicBoTotal is a number variable.
SicBoPayout is a number variable.
SicBoWon is a truth state variable.

[--------------------------------]
[ Starting a Game ]
[--------------------------------]

Playing is an action applying to one visible thing.
Understand "play [something]" and "p [something]" as playing.

Check playing:
	if the player is occupied:
		say "You must finish your current mini-game before starting another one." instead;
	if the player's gold is less than 1:
		say "You don't have enough gold to play. You need at least [bold type]Gold * 1[roman type] to start a mini-game." instead;
	if the noun is not a game:
		say "You cannot play that." instead;
		
Carry out playing:
	now the player is occupied;
	now GameStage is 1;
	now GameBet is 0;
	if the noun is Sic Bo:
		now CurrentGame is Sic Bo;
		now SicBoBetType is "";
		now SicBoChoice is 0;
		now SicBoPayout is 0;
		say "[paragraph break][bold type]SIC BO[roman type][paragraph break]";
		say "You take a seat at the Sic Bo table. The dealer places three dice in front of you.";
		say "'Choose your bet. Will you go for [bold type]big, small, a specific number, a double, or a triple[roman type]?'";
		say "If you choose number, double, or triple, follow your selection with a specific number (e.g. [bold type]number 12, double 4, or triple 6[roman type]).";
	otherwise if the noun is Roulette:
		now CurrentGame is Roulette;
		now RouletteColor is "";
		now RouletteResultColor is "";
		say "[paragraph break][bold type]ROULETTE[roman type][paragraph break]";
		say "The dealer gestures toward the roulette wheel and invites you to take a seat.";
		say "'Place your bet by choosing a color. Will it be [bold type]green, red, or black[roman type]?'";


[--------------------------------]
[ Roulette Color Selection ]
[--------------------------------]

Choosing green is an action applying to nothing.
Understand "green" and "choose green" as choosing green.
Choosing red is an action applying to nothing.
Understand "red" and "choose red" as choosing red.
Choosing black is an action applying to nothing.
Understand "black" and "choose black" as choosing black.

To check Roulette color selection:
	if the player is not occupied:
		say "You are not currently playing a mini-game." instead;
	if CurrentGame is not Roulette:
		say "You cannot choose a color for this game." instead;
	if GameStage is not 1:
		say "You cannot choose a color right now." instead;

To select (chosen-color - text) for Roulette:
	now RouletteColor is chosen-color;
	increase GameStage by 1;
	say "You place your hand on the table and select [bold type][chosen-color][roman type].";
	say "The dealer nods. 'Very well. How much would you like to wager?'";
	say "[line break]Use [bold type]bet[roman type] followed by a positive number to place your wager (e.g. [bold type]bet 10[roman type]).";
	say "Your current gold: [bold type]Gold * [the player's gold][roman type].";

Check choosing green:
	check Roulette color selection;
Check choosing red:
	check Roulette color selection;
Check choosing black:
	check Roulette color selection;
Carry out choosing green:
	select "green" for Roulette;
Carry out choosing red:
	select "red" for Roulette;
Carry out choosing black:
	select "black" for Roulette;


[--------------------------------]
[ Roulette Game Logic ]
[--------------------------------]

To start Roulette:
	now RouletteNumber is a random number between 0 and 36;
	if RouletteNumber is 0:
		now RouletteResultColor is "green";
	otherwise if RouletteNumber is odd:
		now RouletteResultColor is "red";
	otherwise:
		now RouletteResultColor is "black";
	say "[paragraph break]The dealer collects your wager and prepares the roulette wheel. With a swift motion, the dealer sets the wheel spinning and releases a small steel ball onto its surface. The ball races around the wheel, gradually losing speed as it bounces between the numbered pockets. At last, the ball comes to rest.";
	say "[line break]The winning number is [bold type][RouletteNumber][roman type], and the pocket is [bold type][RouletteResultColor][roman type]!";
	if RouletteColor is RouletteResultColor:
		if RouletteColor is "green":
			increase the player's gold by (GameBet * 36);
			say "[line break][bold type]JACKPOT![roman type] The ball lands on green! The dealer announces your incredible win. You receive [bold type]Gold * [GameBet * 35][roman type] in winnings!";
		otherwise:
			increase the player's gold by (GameBet * 2);
			say "[line break][bold type]YOU WIN![roman type] The ball lands on your chosen color! The dealer pays out your winnings of [bold type]Gold * [GameBet][roman type].";
	otherwise:
		say "[line break][bold type]YOU LOSE![roman type] The ball lands on a different color. Your wager is lost.";
	say "[line break]Your current gold: [bold type]Gold * [the player's gold][roman type].";
	now the player is unoccupied;

[--------------------------------]
[ Sic Bo Bet Selection ]
[--------------------------------]

Choosing Big is an action applying to nothing.
Understand "big" as choosing Big.
Choosing Small is an action applying to nothing.
Understand "small" as choosing Small.
Choosing a Sic Bo number is an action applying to one number.
Understand "number [number]" as choosing a Sic Bo number.
Choosing a Double number is an action applying to one number.
Understand "double [number]" as choosing a Double number.
Choosing a Triple number is an action applying to one number.
Understand "triple [number]" as choosing a Triple number.

To check Sic Bo bet selection:
	if the player is not occupied:
		say "You are not currently playing a mini-game." instead;
	if CurrentGame is not Sic Bo:
		say "You cannot make this selection in your current game." instead;
	if GameStage is not 1:
		say "You have already made your selection. Please place your wager." instead;

To prepare Sic Bo bet (bet-type - text) with choice (chosen-number - number):
	now SicBoBetType is bet-type;
	now SicBoChoice is chosen-number;
	increase GameStage by 1;
	say "You select [bold type][bet-type][roman type].";
	say "The dealer nods. 'Very well. How much would you like to wager?'";
	say "[line break]Use [bold type]bet[roman type] followed by a positive number to place your wager (e.g. [bold type]bet 10[roman type]).";
	say "Your current gold: [bold type]Gold * [the player's gold][roman type].";

Check choosing Big:
	check Sic Bo bet selection;
Check choosing Small:
	check Sic Bo bet selection;
Check choosing a Sic Bo number:
	check Sic Bo bet selection;
	if the number understood is less than 4 or the number understood is greater than 17:
		say "You must choose a total between 4 and 17." instead;
Check choosing a Double number:
	check Sic Bo bet selection;
	if the number understood is less than 1 or the number understood is greater than 6:
		say "You must choose a number between 1 and 6 for a Double bet." instead;
Check choosing a Triple number:
	check Sic Bo bet selection;
	if the number understood is less than 1 or the number understood is greater than 6:
		say "You must choose a number between 1 and 6 for a Triple bet." instead;

Carry out choosing Big:
	prepare Sic Bo bet "big" with choice 0;
Carry out choosing Small:
	prepare Sic Bo bet "small" with choice 0;
Carry out choosing a Sic Bo number:
	prepare Sic Bo bet "number" with choice the number understood;
Carry out choosing a Double number:
	prepare Sic Bo bet "double" with choice the number understood;
Carry out choosing a Triple number:
	prepare Sic Bo bet "triple" with choice the number understood;

[--------------------------------]
[ Sic Bo Game Logic ]
[--------------------------------]

To start Sic Bo:
	now SicBoDie1 is a random number between 1 and 6;
	now SicBoDie2 is a random number between 1 and 6;
	now SicBoDie3 is a random number between 1 and 6;
	now SicBoTotal is SicBoDie1 + SicBoDie2 + SicBoDie3;
	now SicBoWon is false;
	if SicBoBetType is "big" or SicBoBetType is "small":
		now SicBoPayout is 1;
	otherwise if SicBoBetType is "number":
		if SicBoChoice is 4 or SicBoChoice is 17:
			now SicBoPayout is 60;
		otherwise if SicBoChoice is 5 or SicBoChoice is 16:
			now SicBoPayout is 20;
		otherwise if SicBoChoice is 6 or SicBoChoice is 15:
			now SicBoPayout is 18;
		otherwise if SicBoChoice is 7 or SicBoChoice is 14:
			now SicBoPayout is 12;
		otherwise if SicBoChoice is 8 or SicBoChoice is 13:
			now SicBoPayout is 8;
		otherwise:
			now SicBoPayout is 6;
	otherwise if SicBoBetType is "double":
		now SicBoPayout is 11;
	otherwise if SicBoBetType is "triple":
		now SicBoPayout is 180;
	say "[paragraph break]The dealer gathers your wager and places the three dice into a small wooden bowl. With a practiced motion, the dealer shakes the bowl and releases the dice onto the table. The dice settle one by one.";
	say "[line break]The results are [bold type][SicBoDie1], [SicBoDie2], and [SicBoDie3][roman type], for a total of [bold type][SicBoTotal][roman type]!";
	if SicBoBetType is "big":
		if SicBoTotal is at least 11:
			now SicBoWon is true;
	otherwise if SicBoBetType is "small":
		if SicBoTotal is at most 10:
			now SicBoWon is true;
	otherwise if SicBoBetType is "number":
		if SicBoTotal is SicBoChoice:
			now SicBoWon is true;
	otherwise if SicBoBetType is "double":
		if (SicBoDie1 is SicBoChoice and SicBoDie2 is SicBoChoice and SicBoDie3 is not SicBoChoice) or (SicBoDie1 is SicBoChoice and SicBoDie3 is SicBoChoice and SicBoDie2 is not SicBoChoice) or (SicBoDie2 is SicBoChoice and SicBoDie3 is SicBoChoice and SicBoDie1 is not SicBoChoice):
			now SicBoWon is true;
	otherwise if SicBoBetType is "triple":
		if SicBoDie1 is SicBoChoice and SicBoDie2 is SicBoChoice and SicBoDie3 is SicBoChoice:
			now SicBoWon is true;
	if SicBoWon is true:
		increase the player's gold by (GameBet * (SicBoPayout + 1));
		say "[line break][bold type]YOU WIN![roman type] Your prediction was correct! The dealer pays out your winnings of [bold type]Gold * [GameBet * SicBoPayout][roman type].";
	otherwise:
		say "[line break][bold type]YOU LOSE![roman type] The dice do not match your prediction. Your wager is lost.";
	say "[line break]Your current gold: [bold type]Gold * [the player's gold][roman type].";
	now the player is unoccupied;

[--------------------------------]
[ General Betting System ]
[--------------------------------]

Betting is an action applying to one number.
Understand "bet [number]" and "wager [number]" as betting.

Check betting:
	if the player is not occupied:
		say "You are not currently playing a mini-game." instead;
	if CurrentGame is Roulette and GameStage is not 2:
		say "You are not being asked to place a bet." instead;
	if CurrentGame is Sic Bo and GameStage is not 2:
		say "You are not being asked to place a bet." instead;
	if the number understood is less than 1:
		say "Your bet must be at least [bold type]Gold * 1[roman type]." instead;
	if the number understood is greater than the player's gold:
		say "You do not have enough gold to place that bet." instead;

Carry out betting:
	now GameBet is the number understood;
	decrease the player's gold by GameBet;
	increase GameStage by 1;
	say "You place [bold type]Gold * [GameBet][roman type] on the table.";
	if CurrentGame is Roulette:
		start Roulette;
	otherwise if CurrentGame is Sic Bo:
		start Sic Bo;

[--------------------------------]
[ Leaving a Game ]
[--------------------------------]

Surrendering is an action applying to nothing.
Understand "leave" as surrendering.
Before exiting when the player is occupied:
	try surrendering instead;
	
Check surrendering:
	if the player is not occupied:
		say "You are not currently playing a mini-game." instead;
		
Carry out surrendering:
	if GameBet is greater than 0:
		say "You step away from the table, forfeiting your wager of [bold type]Gold * [GameBet][roman type].";
	otherwise:
		say "You decide not to play and step away from the table.";
	now the player is unoccupied;

[--------------------------------]
[ Restricting Other Actions ]
[--------------------------------]

Before doing something other than surrendering, choosing green, choosing red, choosing black, choosing Big, choosing Small, choosing a Sic Bo number, choosing a Double number, choosing a Triple number or betting when the player is occupied:
	say "The game is still in progress. If you grow tired of the game, you can type [bold type]leave[roman type] at any time to walk away. However, your wager will not be refunded." instead.

[Main Quest]
MainQuestStage is a number variable.
MainQuestStage is 1.
FragmentCount is a number variable.
FragmentCount is 0.
EndingType is a number variable.
EndingType is 0.
The DemonKingFightDefeated is truth state variable.
The DemonKingFightDefeated is false.

To display the basic commands:
	say "'Of course. Here are the basic commands you will need during your journey.[paragraph break]";
	say "Use [bold type]NORTH (N), SOUTH (S), EAST (E), WEST (W), UP (U), and DOWN (D)[roman type] to travel between locations. At locations with buildings, use [bold type]ENTER[roman type] followed by a building's name to enter, or [bold type]EXIT[roman type] followed by its name to leave. Use [bold type]LOOK (L)[roman type] to read the description of your current location.[paragraph break]";
	say "Use [bold type]EXAMINE (X)[roman type] followed by the name of an item, piece of equipment, character, or monster to learn more about it and view its properties. Use [bold type]EXAMINE MYSELF[roman type] to inspect your own attributes and equipment.[paragraph break]";
	say "Use [bold type]ATTACK (A)[roman type] followed by the name of a visible enemy to engage it in combat.[paragraph break]";
	say "Use [bold type]INVENTORY (I)[roman type] to check the items and materials you are carrying.[paragraph break]";
	say "Use [bold type]TAKE[roman type] followed by the name of an interactable item to pick it up and add it to your inventory.[paragraph break]";
	say "Use [bold type]YES (Y)[roman type] to confirm or [bold type]NO (N)[roman type] to decline whenever you are asked to make a decision.[paragraph break]";
	say "Use [bold type]TALK TO[roman type] followed by a character's name to interact with them. If a character supports questions, use [bold type]ASK 'someone' ABOUT 'topic'[roman type] to ask them about a specific subject. Use [bold type]BUY[roman type] to purchase items and [bold type]SELL[roman type] to sell materials.[paragraph break]";
	say "In the tavern's entertainment area, use [bold type]PLAY (P)[roman type] followed by the name of a game to play the corresponding mini-game.[paragraph break]";
	say "Use [bold type]FORGE[roman type], [bold type]CRAFT[roman type], or [bold type]MAKE[roman type] to create equipment. Use [bold type]EQUIP[roman type] to wear or wield an item, and [bold type]UNEQUIP[roman type] to remove it. To replace equipped gear, use [bold type]CHANGE 'item 1' WITH 'item 2'[roman type].[paragraph break]";
	say "Use [bold type]SAVE[roman type] to save your current game progress. Use [bold type]LOAD[roman type] to restore a previously saved game and continue your journey from where you left off. Use [bold type]QUIT (Q)[roman type] to exit the game, but remember to save your progress first.[paragraph break]";
	say "'If you ever forget how to use these commands, simply type [bold type]HELP (H)[roman type]. I will send the instructions directly into your mind, so you can recall them whenever you need.'";
	
Requesting help is an action applying to nothing.
Understand "help" and "h" as requesting help.
Carry out requesting help:
	display the basic commands.

Aeloria is a character in Central Temple.
Understand "goddess" and "her" as Aeloria.
The description of Aeloria is "A woman of graceful appearance, dressed in flowing white robes adorned with delicate golden ornaments. A warm golden light surrounds her, setting her apart from the ordinary people of this world. She floats gracefully above the ground, her calm expression and gentle gaze reflecting her divine nature."

Asking someone is an action applying to one visible thing.
Understand "ask [someone]" as asking someone.
Carry out asking someone:
	if the noun is Aeloria:
		say "Aeloria seems to notice the questions on your mind. 'Is there something you would like to know? You may [bold type]ask[roman type] me [bold type]about[roman type] [italic type]the world, the heroes of the past, the Demon King, the sacred sword and its fragments, the combat system, or the game commands[roman type].'";
	otherwise if the noun is Dealer:
		say "'Interested in trying your luck? We have [bold type]Sic Bo and Roulette[roman type]. Just tell me which game you'd like to play, or [bold type]ask[roman type] me [bold type]about[roman type] any game if you'd like to learn its rules first.'";
	otherwise:
		say "[The noun] does not seem to have anything particular to say.";

Instead of asking Aeloria about something:
	if the topic understood matches the text "world" or the topic understood matches the text "realms" or the topic understood matches the text "land" or the topic understood matches the text "kingdom":
		say "'This world is known as the Four Realms. From the Central Temple, four great domains lie at the far reaches of the world, one in each cardinal direction. Travel north, south, east, or west to reach the corresponding domain at the edge of the world. Each is home to a powerful guardian.'";
	otherwise if the topic understood matches the text "hero" or the topic understood matches the text "heroes" or the topic understood matches the text "history":
		say "'Throughout history, many heroes have been chosen by fate, just as you have. Each possessed the rare gift of resonating with the sacred sword. They fought bravely to fulfill their destiny, preserving the seal that held the Demon King for hundreds of years. Yet none could destroy him forever.'";
	otherwise if the topic understood matches the text "demon king" or the topic understood matches the text "demon" or the topic understood matches the text "king":
		say "'The Demon King is an evil existence born alongside me at the dawn of this world. His ambition is to transform the mortal realm into a domain of darkness and bring all creation under his rule. For now, he remains sealed within the [bold type]Nether[roman type], imprisoned through the combined efforts of the previous hero and myself. Yet the seal has begun to weaken, and his return draws near.'";
	otherwise if the topic understood matches the text "sword" or the topic understood matches the text "sacred sword" or the topic understood matches the text "fragment" or the topic understood matches the text "fragments":
		say "'The sacred sword was the weapon wielded by the previous hero to seal away the Demon King. After the seal was restored, the sword shattered into four fragments, scattered across the distant reaches of the world. The [bold type]Hilt Fragment[roman type] lies to the north, the [bold type]Divine Core[roman type] to the south, the [bold type]Blade Fragment[roman type] to the east, and the [bold type]Crossguard Fragment[roman type] to the west. Each is guarded by a powerful creature. Only a hero blessed with divine power can resonate with the fragments and awaken their true power. You must defeat their guardians to reclaim them.'";
	otherwise if the topic understood matches the text "combat" or the topic understood matches the text "combat system" or the topic understood matches the text "system" or the topic understood matches the text "battle" or the topic understood matches the text "fight" or the topic understood matches the text "attack" or the topic understood matches the text "attributes" or the topic understood matches the text "stats":
		say "'During combat, you will always strike first. The damage dealt by each attack is determined by subtracting your opponent's DEF from your ATK. However, every attack will deal at least 1 point of damage, even if your ATK is lower than your opponent's DEF. The same rule applies to your opponent's attacks, which will also deal at least 1 point of damage regardless of your DEF. After your attack, your opponent will retaliate if they are still standing. This exchange will continue until either you or your opponent is defeated.'[paragraph break]";
		say "'Your HP represents the maximum amount of damage you can withstand, while ATK determines your offensive power and DEF reduces the damage you receive. At the beginning of every battle, both you and your opponent will start with full HP. HP does not carry over or decrease between battles, and will be fully restored after each encounter. You can examine yourself at any time to review your attributes and equipment. You can also examine your enemies to learn about their combat capabilities.'";
	otherwise if the topic understood matches the text "command" or the topic understood matches the text "game" or the topic understood matches the text "game command" or the topic understood matches the text "commands" or the topic understood matches the text "game commands" or the topic understood matches the text "controls" or the topic understood matches the text "instructions" or the topic understood matches the text "help":
		display the basic commands;
	otherwise:
		say "'I am afraid I do not understand what you wish to know. You may ask me about [bold type]the world, the heroes, the Demon King, the sacred sword, the combat system, or the game commands.[roman type]'";
		

[Intro]
Release along with a website and an interpreter.
Use American dialect and the serial comma.
Include Basic Screen Effects by Emily Short.

After printing the banner text:
	say "[paragraph break][bold type]PROLOGUE[roman type]";
	say "[paragraph break][italic type]You have had a long and vivid dream.";
	say "[paragraph break]In the depths of your slumber, a distant voice calls to you from beyond the veil of dreams. It speaks of a world far beyond your own, where an ancient darkness has stirred from its eternal slumber. The Demon King, whose name has faded into the mists of forgotten ages, has awakened once more. Yet beneath the endless skies, the kingdom remains untouched by his shadow. Its people go about their lives in peace, unaware that the stillness of the world may soon come to an end.";
	say "[paragraph break]The voice speaks of an ancient prophecy, woven into the fate of this world since the dawn of forgotten ages. Whenever the Demon King rises, a chosen hero emerges to stand against the encroaching darkness. Time and again, the sacred blade has been raised, and time and again, the shadow has been driven back into silence. Yet no victory has ever brought an end to the darkness. The Demon King was never truly destroyed, only sealed away until the day his power would awaken once more.";
	say "[paragraph break]The sacred sword, born of divine power and wielded by generations of heroes, has long since been scattered into four fragments across the four realms. Now, as the ancient seal begins to waver, those fragments await the one who shall gather them once more and awaken the Holy Sword of Divine Judgment. And so, across the boundaries of time and space, your soul has been called to answer a fate that has endured for countless generations.";
	say "[paragraph break]Blessed by the Goddess, your soul may resonate with the sacred fragments and awaken the divine power within them. A celestial blessing shall shield you from the mortal dangers of this unfamiliar world, though even the light of the heavens may falter before the Demon King's corrupted power. The path before you is uncertain, and the fate of this world remains unwritten. Yet one promise endures, carried in the very voice that summoned you. Even if the heavens themselves must fall, you shall not be abandoned to this world. A way home shall be found, whatever the cost.";
	say "[paragraph break]When you finally open your eyes, you find yourself within a magnificent temple. Pristine white marble pillars rise toward a vaulted ceiling, adorned with intricate golden carvings. A warm radiance fills the chamber, bathing its every corner in a serene, otherworldly glow. Before you floats a mysterious woman, clad in flowing robes and surrounded by the same golden light that fills the temple.";
	say "[paragraph break]She gazes upon you in silence. Her lips move, and a familiar voice fills the chamber, gentle yet carrying the weight of ages. It is the very same voice that guided you through your dream.";
	say "[paragraph break]'I am Aeloria, Goddess of Divine Light. Beyond the reach of mortal sight, I have witnessed the first stirrings of an ancient darkness. Though the world below still rests in peace, its fate has once again begun to turn.'";
	say "[paragraph break]Her gaze lingers upon you, carrying both hope and an unspoken sorrow. For a brief moment, the golden light surrounding her seems to grow warmer.";
	say "[paragraph break]'Many have walked this path before you, and many have given their strength to preserve this world. Now, the light passes into your hands. May it guide you where others have fallen, and may your heart remain steadfast until the end.'";
	say "[paragraph break][italic type]A new journey begins...[roman type][paragraph break]";
	[say "[bold type](Press any key to continue...)[roman type][paragraph break]";
	wait for any key.]
	