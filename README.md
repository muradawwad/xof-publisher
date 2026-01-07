# XoF Publisher Scripts (mavenLocal)

This folder contains helper scripts to publish each XoF module project to your local Maven repository (`mavenLocal()`).

## Folder layout

Unzip these projects side-by-side into the same parent folder:

- `xof-engine-spec/`
- `xof-engine-runtime/`
- `xof-engine-navigation/`
- `xof-engine-analytics/`
- `xof-engine-data/`
- `xof-engine-core/`
- `xof-renderer-compose/`
- `xof-demo-app/` (optional)

Then run the publish script from the parent folder.

## Publish (macOS / Linux)

```bash
bash publish_all.sh
```

## Publish (Windows PowerShell)

```powershell
powershell -ExecutionPolicy Bypass -File .\publish_all.ps1
```

After publishing, open `xof-demo-app` and build/run.
