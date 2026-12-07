# Hex-Sigils
Requires FiveM with OneSync enabled for server-side position and routing bucket checks. No framework dependencies.
Install folder in resources and add `ensure hex-sigils` to server.cfg.
`/sigil [design 1-50] [color 1-9]` defaults to design 1, purple.
`/clearsigils` removes your own sigils.
Designs: pentagram, hexagram, double diamond, seven-point star, hexagonal seal, eight-point star.
Colors: red, orange, yellow, green, blue, purple, pink, black, white.
Config.lua controls radius, thickness (meters), opacity, lifetime, limits and rendering distance.
Uses native DrawPoly geometry, not particles or actual emissive lights. Best on flat outdoor surfaces; slopes and interiors may clip or fail ground detection. Not live-tested in FiveM. Dense scenes may increase client rendering cost.

## Full design list
1. Pentagram
2. Hexagram
3. Double Diamond
4. Seven-Point Star
5. Hexagonal Seal
6. Eight-Point Star
7. Triquetra
8. Triskelion
9. Eye of the Hex
10. Crescent Seal
11. Solar Seal
12. Lunar Seal
13. Alchemical Triangle
14. Inverted Triangle
15. Square Seal
16. Crossed Arcs
17. Infinity Seal
18. Ouroboros Star
19. Binding Seal
20. Compass Star
21. Flower of Six
22. Flower of Life
23. Knot Seal
24. Spiral Seal
25. Triple Moon Star
26. Elemental Seal
27. Celestial Triad
28. Void Seal
29. Crown Star
30. Realms Gate

UI: /sigils or /sigil opens the menu. /sigil DESIGN COLOR still works. Backspace or Escape closes the menu. Size and opacity remain server configuration settings; duration is player-selectable.

## V4 additions
50 designs, 450 color combinations. Existing IDs unchanged.
- 31: World Tree
- 32: Serpent
- 33: Hourglass
- 34: Lightning
- 35: Flame
- 36: Water Droplet
- 37: Feather
- 38: Key
- 39: Lock
- 40: Labyrinth
- 41: Mountain
- 42: Wave
- 43: Spiderweb
- 44: Ankh
- 45: Chalice
- 46: Scales
- 47: Wings
- 48: Arrowhead
- 49: Eclipse
- 50: Crystal Cluster

V5: Choose duration in the menu, 1–21600 seconds by default. Optional direct command: /sigil 16 6 21600. Server validates integer duration against Config.MinDuration and Config.MaxDuration. Sigils are still removed on owner disconnect or resource restart.

V6: Default duration is 300 seconds (5 minutes). Maximum remains 21600 seconds (6 hours).

## V7 placement
Select size (1–250%) and duration in the menu, then Preview Placement. Aim at a nearby flat floor, press E to confirm or Backspace to cancel. Direct numerical commands retain immediate placement at default size. Server checks size and placement distance. Preview is local only.

## V11
All sigils are temporary. Persistence has been removed; old persistent_sigils.json files are ignored and can be deleted. /adminsigilremove clears all active sigils. Grant access with add_ace group.admin command.adminsigilremove allow in server.cfg.

V13: The Clear Nearest Sigil UI button removes only the closest active sigil owned by the player in their current routing bucket, measured from their character to the sigil center. No maximum removal distance. The /clearsigils command still removes all owned sigils; /adminsigilremove is unchanged.

## Preview rotation and height (V14)
Hold Left/Right to rotate and Up/Down to adjust vertical offset. E confirms; Backspace cancels. Default rotation speed is 90 degrees/sec and height speed is 0.5 m/sec, with offsets limited to -1 to +3 meters in config.lua. Negative offsets may clip below the floor. Direct commands retain default orientation and height.
