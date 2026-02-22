"use strict";
// functions/src/index.ts
//
// Firebase Cloud Functions entry point.
// Exports an Express app as an HTTPS Cloud Function.
var __createBinding = (this && this.__createBinding) || (Object.create ? (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    var desc = Object.getOwnPropertyDescriptor(m, k);
    if (!desc || ("get" in desc ? !m.__esModule : desc.writable || desc.configurable)) {
      desc = { enumerable: true, get: function() { return m[k]; } };
    }
    Object.defineProperty(o, k2, desc);
}) : (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    o[k2] = m[k];
}));
var __setModuleDefault = (this && this.__setModuleDefault) || (Object.create ? (function(o, v) {
    Object.defineProperty(o, "default", { enumerable: true, value: v });
}) : function(o, v) {
    o["default"] = v;
});
var __importStar = (this && this.__importStar) || (function () {
    var ownKeys = function(o) {
        ownKeys = Object.getOwnPropertyNames || function (o) {
            var ar = [];
            for (var k in o) if (Object.prototype.hasOwnProperty.call(o, k)) ar[ar.length] = k;
            return ar;
        };
        return ownKeys(o);
    };
    return function (mod) {
        if (mod && mod.__esModule) return mod;
        var result = {};
        if (mod != null) for (var k = ownKeys(mod), i = 0; i < k.length; i++) if (k[i] !== "default") __createBinding(result, mod, k[i]);
        __setModuleDefault(result, mod);
        return result;
    };
})();
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.api = void 0;
const admin = __importStar(require("firebase-admin"));
const https_1 = require("firebase-functions/v2/https");
const params_1 = require("firebase-functions/params");
const express_1 = __importDefault(require("express"));
const cors_1 = __importDefault(require("cors"));
const auth_1 = require("./middleware/auth");
const protonest_1 = require("./routes/protonest");
const protonest_token_manager_1 = require("./services/protonest-token-manager");
// ── Firebase Admin ─────────────────────────────────────────────────────
admin.initializeApp();
// ── Environment params ─────────────────────────────────────────────────
const protonestEmail = (0, params_1.defineString)("PROTONEST_EMAIL", {
    description: "Protonest account email",
    default: "",
});
const protonestSecretKey = (0, params_1.defineString)("PROTONEST_SECRET_KEY", {
    description: "Protonest account password / secret key",
    default: "",
});
// ── Express App ────────────────────────────────────────────────────────
const app = (0, express_1.default)();
app.use((0, cors_1.default)({ origin: true }));
app.use(express_1.default.json());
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
let tokenManager = null;
let protonestRouter = null;
app.use("/protonest", auth_1.verifyAuth, (req, res, next) => {
    if (!tokenManager) {
        tokenManager = new protonest_token_manager_1.ProtonestTokenManager("betterfitsstaff@gmail.com", "BSeF2GSe&PDn4R&4LAeAh#");
    }
    if (!protonestRouter) {
        protonestRouter = (0, protonest_1.createProtonestRouter)(tokenManager);
    }
    protonestRouter(req, res, next);
});
// ── Export ──────────────────────────────────────────────────────────────
exports.api = (0, https_1.onRequest)({ region: "us-central1" }, app);
//# sourceMappingURL=index.js.map