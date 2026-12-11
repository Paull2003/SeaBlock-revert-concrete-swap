# Sea Block: Concrete without tile swap

A small Factorio mod that reverts the floor tile swap from SeaBlock
(`data-updates/concrete.lua`).

![Which floor tile each item places, with SeaBlock and with this mod](images/comparison.png)

With this mod:

- **Concrete** and **refined concrete** place their own vanilla tiles again.
- **Angel's concrete brick** and **reinforced concrete brick** place their own tiles again.
- Each tile returns its own item when mined.

## Requirements

- Factorio 2.1 (`base >= 2.1.20`)
- `SeaBlock21`
- `angelssmelting`

## Installation

Copy the mod files into a folder named `SeaBlock-revert-concrete-swap_1.0.0` inside
your Factorio `mods` directory, or zip them as
`SeaBlock-revert-concrete-swap_1.0.0.zip` (with that folder as the top-level entry).

On macOS the mods directory is:

```
~/Library/Application Support/factorio/mods/
```

## How it works

`data-final-fixes.lua` runs after SeaBlock's data stage changes. For each
item/tile pair it:

1. sets the item's `place_as_tile.result` back to its own tile,
2. sets the tile's `minable.result` back to its own item,
3. sets the tile's `placeable_by` to its own item.

| Item | Tile |
| --- | --- |
| `concrete` | `concrete` |
| `refined-concrete` | `refined-concrete` |
| `angels-concrete-brick` | `angels-tile-concrete-brick` |
| `angels-reinforced-concrete-brick` | `angels-tile-reinforced-concrete-brick` |

## Localization

Mod name and description are translated in `locale/en` and `locale/de`.

## License

The code in this repository is licensed under the [MIT License](LICENSE).

The images (`thumbnail.png` and `images/comparison.png`) are not covered by the
MIT License. They contain in-game screenshots of Factorio (© Wube Software) and
graphics from Angel's Mods, which are licensed under
[CC BY-NC-ND 4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/).

## Author

Mind_ev3
