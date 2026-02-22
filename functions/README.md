# StudyVision Cloud Functions

Firebase Cloud Functions that act as a BFF (Backend For Frontend) proxy
between the Flutter app and the Protonest Connect API.

## Setup

### 1. Install dependencies

```bash
cd functions
npm install
```

### 2. Set environment variables

Create a `.env` file in the `functions/` directory:

```
PROTONEST_EMAIL=your-protonest-email@example.com
PROTONEST_SECRET_KEY=your-protonest-password
```

Or set them via Firebase:

```bash
firebase functions:secrets:set PROTONEST_EMAIL
firebase functions:secrets:set PROTONEST_SECRET_KEY
```

### 3. Build

```bash
npm run build
```

### 4. Deploy

```bash
firebase deploy --only functions
```

### 5. Local development (emulators)

```bash
firebase emulators:start --only functions,auth,firestore
```

The API will be available at:
`http://localhost:5001/<project-id>/us-central1/api`

## Endpoints

All `/protonest/*` endpoints require:
- `Authorization: Bearer <Firebase ID Token>` header
- Valid device ownership in Firestore

| Method | Path                       | Body                                                         |
|--------|----------------------------|--------------------------------------------------------------|
| GET    | `/health`                  | —                                                            |
| POST   | `/protonest/stateDevice`   | `{ deviceId }`                                               |
| POST   | `/protonest/stateTopic`    | `{ deviceId, topic }`                                        |
| POST   | `/protonest/streamTopic`   | `{ deviceId, topic, startTime, endTime, pagination, pageSize }` |
| POST   | `/protonest/updateState`   | `{ deviceId, topic, payload }`                               |
| GET    | `/protonest/wsToken?deviceId=...` | —                                                     |

## Security

- Protonest credentials are stored as Cloud Functions secrets, **never** in the client.
- Every request verifies the Firebase ID token.
- Device ownership is checked against Firestore `users/{uid}/devices/{deviceId}`.
- The `wsToken` endpoint returns a short-lived Protonest JWT for WebSocket use only.
