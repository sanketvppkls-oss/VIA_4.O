# VIA PC implementation order

This order follows the supplied PC playbook's dependencies while keeping the Lovable UI and dashboard outside the repository. Status labels distinguish implemented code from planned work.

## File order

1. `.gitignore` — excludes caches, local environments and build output.
2. `README.md` — PC-only scope and run instructions.
3. `IMPLEMENTATION_ORDER.md` — this ordered map and playbook status.
4. `via_pc/__init__.py` — package version.
5. `via_pc/config.py` — local defaults, settings validation and app-data paths.
6. `via_pc/types.py` — shared API result type.
7. `via_pc/security/__init__.py` — security package boundary.
8. `via_pc/security/permissions.py` — one-time approval records.
9. `via_pc/security/secrets.py` — Windows user-scoped DPAPI protected storage.
10. `via_pc/security/audit.py` — structured events with sensitive-field redaction.
11. `via_pc/providers/__init__.py`, `base.py`, `http.py` — provider contract and transport.
12. `via_pc/providers/ollama.py`, `openai_compatible.py` — local Ollama and remote HTTPS adapters.
13. `via_pc/providers/manager.py` — provider profiles, multiple keys, enable/disable, rotation and deletion.
14. `via_pc/models/__init__.py`, `router.py` — local-first routing and one-time cloud consent.
15. `via_pc/hardware.py` — CPU, RAM, NVIDIA GPU when measurable, and workspace disk.
16. `via_pc/storage/__init__.py`, `workspace.py` — local Saved Files and path boundaries.
17. `via_pc/storage/archives.py` — ZIP inspection and approval-gated extraction.
18. `via_pc/storage/conversations.py`, `memory.py` — encrypted opt-in chat retention and explicitly saved memory.
19. `via_pc/services.py` — backend service health registry.
20. `via_pc/api.py` — loopback-only JSON API, with no UI routes.
21. `via_pc/__main__.py`, `start-via.bat` — application startup.
22. `API.md` — endpoint contract for the future local UI.
23. `tests/test_backend_safety.py` — approval, routing, credential, path and ZIP checks.

## Playbook coverage

| Playbook area | Status in this codebase |
| --- | --- |
| 00–02 Governance, scope, architecture | Backend boundary and file order are established. The folder started empty; there was no existing UI to audit. |
| 03–05 Local runtimes, providers, localhost APIs | Ollama and one OpenAI-compatible remote adapter exist. Provider profiles support multiple protected keys and default disabled. LM Studio, llama.cpp and provider-specific protocols remain. |
| 06–09 Hardware, model library, large models, routing | Basic host measurements exist. Storage budgets, model library/downloads and resource scheduling are not implemented. Routing has no silent cloud fallback. Large-model work remains experimental research. |
| 10–14 Orchestration, agents, personality, chat and voice | Text chat API exists. Specialist agents, task execution, personality configuration and voice are not implemented. |
| 15–22 Avatar, 3D world, memory, research, files, media | Explicit memory, local workspace and ZIP safeguards exist. UI/avatar/3D, research browsing and media generation are not implemented. |
| 23–26 Webcam, games, Code Mode and local project tools | Not implemented. No camera capture, game control or code execution is exposed. |
| 27–31 Security, integrations, lifecycle, monitoring, recovery | Approval broker, DPAPI storage, redacted audit, loopback API and basic status exist. Scanning, account/social integrations, process supervision, backup and recovery are not implemented. |
| 32–42 QA and PC release | Not release-ready. Installer, full regression suite, setup guide and Windows acceptance remain. |
| 43 Android | Excluded from current PC work as requested. |

## Safety and completion rules

- External providers remain disabled until configured; each external chat needs a one-time approval bound to that exact provider and model.
- Local model failures return an error. VIA does not switch to a remote provider automatically.
- Conversation retention is off by default. When enabled, conversation text and explicitly saved memory use Windows user-scoped DPAPI storage.
- ZIP extraction is constrained to the configured local workspace and requires an approval record.
- Desktop actions, code execution, camera capture, social posting, browsing and media generation have no active adapters in this milestone.
- Mark a module complete only after implementation and Windows acceptance checks pass.
