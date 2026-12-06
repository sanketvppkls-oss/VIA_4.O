# VIA PC local API

The backend listens only on loopback and returns JSON. It does not serve a web app or dashboard. Browser requests from another origin are rejected. The future desktop UI must be served from the configured VIA origin or use a reviewed local pairing mechanism.

Base URL: `http://127.0.0.1:8765/api/v1`

## Read endpoints

| Method and path | Purpose |
| --- | --- |
| `GET /health` | Backend process health. |
| `GET /status` | Service states, measured hardware, workspace and retention state. |
| `GET /settings` | Non-secret runtime settings. |
| `GET /models/local` | Models reported by the configured local Ollama service. |
| `GET /providers` | Provider profile metadata and masked key labels; never key values or secret references. |
| `GET /workspace?path=...` | List a folder inside the configured Saved Files root. |
| `GET /conversations` | Conversation identifiers/counts only; empty when retention is disabled. |
| `GET /conversations/{id}` | Locally retained messages when retention is enabled. |
| `GET /memories` | User-approved memory items. |
| `GET /approvals` | Pending user approval records. |

## Write endpoints

All writes require `Content-Type: application/json`. Requests are size-limited and throttled.

| Method and path | Purpose |
| --- | --- |
| `POST /settings` | Update the Ollama URL, Saved Files root or chat-retention preference. |
| `POST /chat` | Run a selected local model, or a selected external model with a matching one-time approval. |
| `POST /providers` | Add a disabled OpenAI-compatible external provider profile and its first key. |
| `POST /providers/{id}/keys` | Add another protected credential to that provider. |
| `POST /providers/{id}/enabled` | Enable/disable the external provider. |
| `POST /providers/{id}/keys/{key_id}/enabled` | Enable/disable a credential. |
| `POST /providers/{id}/keys/{key_id}/rotate` | Replace a credential. |
| `DELETE /providers/{id}` | Remove a provider and its credentials. |
| `DELETE /providers/{id}/keys/{key_id}` | Remove one credential. |
| `POST /approvals` | Request a supported permission, including explicit cloud chat. |
| `POST /approvals/{id}/decision` | Approve or deny a pending request. |
| `POST /memories` / `DELETE /memories/{id}` | Add or remove an explicit memory item. |
| `POST /workspace/folders` | Create a folder inside Saved Files. |
| `POST /archives/inspect` | Inspect a ZIP within Saved Files without extracting. |
| `POST /archives/approvals` | Request approval to extract a validated ZIP. |
| `POST /archives/{approval_id}/extract` | Extract once after that exact request is approved. |

Responses include a `request_id` and `X-Request-ID`. API keys are accepted only in the key-management request body, stored using Windows user-scoped DPAPI, excluded from logs, and never returned by read endpoints. Remote provider calls use HTTPS and require both an enabled provider and an approval bound to the selected provider/model. Exact provider billing cannot be inferred by VIA, so the approval message warns that charges may apply.

These endpoints are an internal first version. The API has not yet been connected to the Lovable UI and has not yet undergone Windows release acceptance.
