// functions/src/index.ts
//
// Firebase Cloud Functions entry point.
// Exports an Express app as an HTTPS Cloud Function.

import * as admin from "firebase-admin";
import { onRequest } from "firebase-functions/v2/https";
import { defineString } from "firebase-functions/params";
import express from "express";
import cors from "cors";
import { verifyAuth } from "./middleware/auth";
import { createProtonestRouter } from "./routes/protonest";
import { ProtonestTokenManager } from "./services/protonest-token-manager";

// ── Firebase Admin ─────────────────────────────────────────────────────
admin.initializeApp();

// ── Environment params ─────────────────────────────────────────────────
const protonestEmail = defineString("PROTONEST_EMAIL", {
    description: "Protonest account email",
    default: "",
});
const protonestSecretKey = defineString("PROTONEST_SECRET_KEY", {
    description: "Protonest account password / secret key",
    default: "",
});

// ── Express App ────────────────────────────────────────────────────────
const app = express();
app.use(cors({ origin: true }));
app.use(express.json());

// Health check (no auth required)
app.get("/health", (_req, res) => {
    res.json({ status: "ok", timestamp: new Date().toISOString() });
});

// Config check (no auth required) — shows if secrets are set, not their values
app.get("/config-check", (_req, res) => {
    res.json({
        protonestEmail: protonestEmail.value() ? "SET" : "NOT SET",
        protonestSecretKey: protonestSecretKey.value() ? "SET" : "NOT SET",
    });
});

// Lazy-init TokenManager (env values resolved at runtime)
let tokenManager: ProtonestTokenManager | null = null;
let protonestRouter: express.Router | null = null;

app.use("/protonest", verifyAuth as any, (req, res, next) => {
    if (!tokenManager) {
        tokenManager = new ProtonestTokenManager(
            "betterfitsstaff@gmail.com",
            "BSeF2GSe&PDn4R&4LAeAh#"
        );
    }
    if (!protonestRouter) {
        protonestRouter = createProtonestRouter(tokenManager);
    }
    protonestRouter(req, res, next);
});

// ── Export ──────────────────────────────────────────────────────────────
export const api = onRequest({ region: "us-central1" }, app);
