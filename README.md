> [!WARNING]
> **Kora Framework is in alpha and actively being developed.**
>
> This resource is a work in progress. Features may be incomplete or unstable,
> and APIs, configuration, and behavior may change. It is not ready for production use.
>
> **Help shape Kora:** try it out, share feedback, report bugs through this
> repository’s Issues, and contribute improvements through pull requests.

# kora_clothing

Clothing, appearance and outfit wardrobe for the Kora framework, with shops, barbers, tattoo studios and character creation in one fitting-room menu.

## Features

- Fitting-room sessions in a private routing bucket for clothing shops, barbers, tattoo studios, the wardrobe, character creation and an admin session.
- Server-side pricing per changed category and per added tattoo.
- Outfit wardrobe (`Config.wardrobe.maxOutfits`), face/heritage/hair/overlay/tattoo editing and a mandatory first-character fitting after `kora_multichar` spawns the character.
- `/c <part>` quick toggles, optional clothing-as-items (`kora_clothing_outfit`).

## Requirements

- `kora_theme`
- `kora_lib`
- `kora_sql`
- `kora_core`
- `kora_target`

## Installation

1. Install with the [Kora installer](https://github.com/KoraFiveM/kora-installer) or the [txAdmin recipe](https://github.com/KoraFiveM/txAdminRecipe) (the normal path), or copy this folder into your `resources` directory.
2. Start the requirements first, then `kora_clothing` (after `kora_multichar` if you use it).
3. Add `ensure kora_clothing` to your `server.cfg` if you are not using the installer.

## Configuration

Settings live in `config.lua` (`Config.services`, `Config.wardrobe`, `Config.bucket`, shops and tattoos). Debug output is off by default.

Full documentation: [docs/](.workspace/docs/index.md).

## Compatibility

`kora_clothing` `provide`s `qb-clothing` and has adapters for `qb-multicharacter` and `qb-radialmenu` callers. See [docs/compatibility.md](.workspace/docs/compatibility.md).

## Licence

GPL-3.0, see [LICENSE](LICENSE).
