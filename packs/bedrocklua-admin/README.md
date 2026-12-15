# BedrockLua Admin Tools

A starter Lua behavior pack for the BedrockLua runtime.

## Install

1. Build the repository with GitHub Actions.
2. Download `bedrocklua-admin.mcpack` from the workflow artifact.
3. Import the pack into Minecraft Bedrock and activate it in a test world.
4. The native `.levipack` runtime must also be installed through Levi Launchroid.

## Chat commands

The prefix is `!lua`.

| Command | Purpose | Current implementation status |
| --- | --- | --- |
| `!lua help` | List commands | Lua-side |
| `!lua status` | Runtime status | Lua-side |
| `!lua god on/off` | Resistance effect toggle | Requires verified command bridge |
| `!lua gamemode <mode>` | Change game mode | Requires verified command bridge |
| `!lua jump [level]` | Jump Boost | Requires verified command bridge |
| `!lua nofall on/off` | Slow Falling toggle | Requires verified command bridge |
| `!lua fly on/off` | Creative-mode fallback | Requires verified command bridge; not a separate flight ability |
| `!lua give <item> [amount]` | Give an item | Requires verified command bridge |
| `!lua weather <clear\|rain\|thunder>` | Change weather | Requires verified command bridge |
| `!lua time <day\|night\|number>` | Change world time | Requires verified command bridge |
| `!lua enchant <id> [level]` | Enchant held item | Requires verified command bridge |
| `!lua enchantall` | Enchant every inventory item | Not implemented: inventory slot API is absent |
| `!lua duplicate` | Duplicate selected item | Not implemented: inventory read/write API is absent |
| `!lua cmd <command>` | Run a game command | Requires verified command bridge |

## Important runtime limitation

The upstream BedrockLua source currently documents `world.getDimension(...):runCommand()`,
player/entity accessors, and inventory accessors as unresolved against the target
Minecraft binary. The Lua script wraps command calls in `pcall` and reports the
failure instead of claiming the operation succeeded.

Also, upstream `world.sendMessage()` currently writes to logcat rather than
broadcasting to the in-game chat. Therefore this pack is a command/parser scaffold,
not a claim that all gameplay features are already operational.

The native signatures and player/inventory bindings must be implemented and
verified against the exact Minecraft 1.26 Android ARM64 build before those
features can be marked working.
