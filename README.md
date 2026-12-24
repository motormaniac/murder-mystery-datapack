# Murder Mystery Datapack

Minecraft 26.3 datapack and resource pack, deployed with [Git Pack Manager](https://git-pack-manager.docs.cursedmods.com/guides/setup/). The datapack namespace is `myst`.

## Structure
- `datapacks/murder-mystery/`: the datapack. Functions go in `data/myst/function/`.
- `resourcepacks/0-base/`: the base resource pack. Every resource pack folder needs a number prefix (`10-name`); lower numbers override higher ones.

Test that it loaded with `/function myst:hello_world`.

## Server setup
1. Install Git Pack Manager and MESH Lib, then start the server once to generate the configs.
2. In `config/mesh-lib/main.json`, set the http port to the server's Minecraft port. Only set the export port if a reverse proxy or published port differs from it; otherwise leave it null.
3. In `config/git-pack-manager/main.json`, change these values and leave the rest as generated:
    - `serverInfo.publicIp`: the address players connect to
    - `repositoryInfo.url`: `https://github.com/motormaniac/murder-mystery-datapack`
    - `repositoryInfo.branch`: `main` (the default is `master`)
    - `dataPackProvider.enabled`: `true` (the default is `false`)
4. Restart the server and run `/git-pack-manager trigger-update`.
5. To update on every push, add a GitHub webhook with the payload URL `http://{publicIp}:{port}/git-pack-manager/`.

## Single player testing
Create a world in the Murder Mystery Modrinth profile, then run `link.bat "World Name"` from this folder. It links the packs into the game, so edits here only need `/reload` (datapack) or F3+T (resource pack). The links must not already exist.
