# Murder Mystery Datapack

Minecraft 26.3 datapack and resource pack, deployed with [Git Pack Manager](https://git-pack-manager.docs.cursedmods.com/guides/setup/). The datapack namespace is `myst`.

## Structure
- `datapacks/murder-mystery/`: the datapack. Functions go in `data/myst/function/`.
- `datapacks/buckshot/`: a separate datapack with [Buckshot Roulette](docs/BUCKSHOT.md) for 2–4 players. It works with or without the murder mystery datapack. Its namespace is `buckshot`.
- `resourcepacks/0-base/`: the base resource pack. Every resource pack folder needs a number prefix (`10-name`); lower numbers override higher ones.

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
5. Run `/datapack enable` and press Tab to pick murder-mystery, buckshot, or both. This is only needed once per world. `/datapack list` shows whether it is enabled.

### Update automatically on push
1. In the UltraServers **Network** tab, create a new port and enable "unfiltered" to allow HTTP traffic.
2. In the GitHub repo, go to **Settings > Webhooks > Add webhook** and set:
    - **Payload URL**: `http://{ip_address}:{port}/git-pack-manager`, using the new port from step 1. A slash at the end is optional.
    - **Content type**: either option works, because Git Pack Manager doesn't read the payload.
    - **SSL verification**: leave it enabled (not tested with it disabled).
3. Push a commit to test it. GitHub shows the server's response under **Recent Deliveries** in the webhook's settings.

## Single player testing
Create a world in the Murder Mystery Modrinth profile, then run `link.bat "World Name"` from this folder. It links the packs into the game, so edits here only need `/reload` (datapack) or F3+T (resource pack). The links must not already exist.
