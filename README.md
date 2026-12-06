# VIA PC

VIA is a PC-first local assistant with the supplied Lovable desktop UI and a Python loopback backend. The UI source is in `src/`; the local API and security/storage services are in `via_pc/`. Android is out of scope for this build.

## Start VIA on Windows

1. Install Node.js (npm included) and Python 3.
2. In this folder, run `npm install --legacy-peer-deps` once.
3. Double-click `start-via.bat`.
4. Open [http://127.0.0.1:8080](http://127.0.0.1:8080). Close the launcher with Ctrl+C to stop both local services.
5. For AI replies, install and start Ollama separately, then download a model in Ollama. VIA lists only models that the local Ollama service reports. VIA does not silently send prompts to a cloud model.

The backend listens only on `127.0.0.1:8765`; the Vite development UI uses `127.0.0.1:8080`. Configuration, provider/secret handling, API endpoints and data retention are documented in [docs/pc/README.md](docs/pc/README.md) and [docs/pc/API.md](docs/pc/API.md).

The original Lovable source was imported at commit `8b358ce349f7728fb7d0f8ce820370875d5c7b66`. The Lovable file connector could not transfer its binary asset bytes. `src/assets/bg-grassland.svg` and `src/assets/via-avatar.svg` are local illustrative placeholders; replace them with the original background and avatar when available. The favicon is also a local placeholder. See [docs/IMPORT_MANIFEST.md](docs/IMPORT_MANIFEST.md).

## Checks

- `npm run build` — passed.
- `npm run test` — 4 frontend test files, 14 tests passed.
- `python -B -m unittest discover -s tests -v` — 8 backend safety tests passed.
- Detailed playbook coverage: [docs/PLAYBOOK_STATUS.md](docs/PLAYBOOK_STATUS.md).

The build has a large Three.js chunk warning. The PC playbook is not fully implemented; the status table separates implemented foundations from prototypes and missing systems.
