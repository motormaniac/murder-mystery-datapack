# Murder Mystery Datapack

Minecraft 26.3 datapack and resource pack, deployed with [Git Pack Manager](https://git-pack-manager.docs.cursedmods.com/guides/setup/). The datapack namespace is `myst`.

## Structure
- `datapacks/murder-mystery/`: the datapack. Functions go in `data/myst/function/`.
- `datapacks/freezetag/`: a separate freeze tag game, with the namespace `freeze`. Start it with `/function freeze:start` and end it with `/function freeze:stop`. To choose the seekers, run `/team join freeze.seeker <player>` first. Otherwise one is picked at random.
- `resourcepacks/0-base/`: the base resource pack. Every resource pack folder needs a number prefix (`10-name`); lower numbers override higher ones.
- `geyser/`: the [Bedrock pack](#bedrock-pack) and item mappings for Geyser. It's outside `resourcepacks/` because Git Pack Manager only handles Java packs.

Test that it loaded with `/function myst:hello_world`.

## Server setup
These steps were tested on UltraServers.

### Install and configure
1. Install Git Pack Manager and MESH Lib, then start the server once to generate the configs.
2. In `config/mesh-lib/main.json`, set `httpPort` to the same port as `server-port` in `server.properties` (UltraServers sets `server-port` for you). MESH Lib is disabled until `httpPort` is set.
3. In `config/git-pack-manager/main.json`, change these values and leave the rest as generated:
    - `serverInfo.publicIp`: the server's IP address
    - `repositoryInfo.url`: `https://github.com/motormaniac/murder-mystery-datapack`
    - `repositoryInfo.branch`: `main` (the default is `master`)
    - `enabled`: `true` for both the resource pack and data pack providers
4. Restart the server and run `/git-pack-manager trigger-update` to pull the packs.
5. Run `/datapack enable` and press Tab to pick murder-mystery. This is only needed once per world. `/datapack list` shows whether it is enabled.

### Update automatically on push
1. In the UltraServers **Network** tab, create a new port and enable "unfiltered" to allow HTTP traffic.
2. In the GitHub repo, go to **Settings > Webhooks > Add webhook** and set:
    - **Payload URL**: `http://{ip_address}:{port}/git-pack-manager`, using the new port from step 1. A slash at the end is optional.
    - **Content type**: either option works, because Git Pack Manager doesn't read the payload.
    - **SSL verification**: leave it enabled (not tested with it disabled).
3. Push a commit to test it. GitHub shows the server's response under **Recent Deliveries** in the webhook's settings.

## Bedrock pack
Geyser doesn't convert Java packs, and Git Pack Manager doesn't install this one, so copy it to the server by hand.

### Install
1. Run `build-bedrock.bat` to make `geyser/build/murder-mystery.mcpack`.
2. Copy it to the `packs` folder in Geyser's config folder.
3. Copy both files in `geyser/custom_mappings/` to the `custom_mappings` folder in the same place. `murder-mystery.json` is for items, and `heads.json` lists the player heads.
4. In Geyser's config, set `enable-custom-content` to `true`.
5. Restart the server.

After changing the pack, raise both `version` numbers in `geyser/pack/manifest.json`, or phones may keep using their old copy.

### Add a hidden item
Copy one of the test items in each of these places:
1. `resourcepacks/0-base/assets/myst/items/`: the Java model. Its path is the item's `item_model`.
2. `geyser/custom_mappings/murder-mystery.json`: connects that model to a Bedrock item and icon.
3. `geyser/pack/textures/item_texture.json`: the image for the icon.
4. `geyser/pack/attachables/`: hides the Bedrock item in the hand.

## Single player testing
Create a world in the Murder Mystery Modrinth profile, then run `link.bat "World Name"` from this folder. It links the packs into the game, so edits here only need `/reload` (datapack) or F3+T (resource pack). The links must not already exist.
