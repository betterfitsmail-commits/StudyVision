"use strict";
// functions/src/routes/protonest.ts
//
// Express routes that proxy to the Protonest REST API.
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.createProtonestRouter = createProtonestRouter;
const express_1 = require("express");
const axios_1 = __importDefault(require("axios"));
const ownership_1 = require("../middleware/ownership");
const BASE_URL = "https://api.protonestconnect.co/api/v1/user";
function createProtonestRouter(tokenManager) {
    const router = (0, express_1.Router)();
    // All routes require device ownership
    router.use(ownership_1.verifyOwnership);
    /** Helper: make a Protonest API call with automatic token retry. */
    async function protonestCall(method, path, body, extraHeaders) {
        let token = await tokenManager.getToken();
        const doRequest = async (jwt) => {
            return (0, axios_1.default)({
                method,
                url: `${BASE_URL}${path}`,
                data: body,
                headers: {
                    "Content-Type": "application/json",
                    "Authorization": `Bearer ${jwt}`,
                    ...extraHeaders,
                },
                validateStatus: () => true, // don't throw on non-2xx
            });
        };
        let res = await doRequest(token);
        // Retry once on 401/403 with a fresh token
        if (res.status === 401 || res.status === 403) {
            token = await tokenManager.forceRefresh();
            res = await doRequest(token);
        }
        return res;
    }
    // ── POST /stateDevice ────────────────────────────────────────────────
    router.post("/stateDevice", async (req, res) => {
        try {
            const { deviceId } = req.body;
            const pRes = await protonestCall("post", "/get-state-details/device", {
                deviceId,
            });
            res.status(pRes.status).json(pRes.data);
        }
        catch (err) {
            res.status(500).json({ error: err.message });
        }
    });
    // ── POST /stateTopic ─────────────────────────────────────────────────
    router.post("/stateTopic", async (req, res) => {
        try {
            const { deviceId, topic } = req.body;
            const pRes = await protonestCall("post", "/get-state-details/device/topic", { deviceId, topic });
            res.status(pRes.status).json(pRes.data);
        }
        catch (err) {
            res.status(500).json({ error: err.message });
        }
    });
    // ── POST /streamTopic ────────────────────────────────────────────────
    router.post("/streamTopic", async (req, res) => {
        try {
            const { deviceId, topic, startTime, endTime, pagination, pageSize } = req.body;
            const pRes = await protonestCall("post", "/get-stream-data/device/topic", { deviceId, topic, startTime, endTime, pagination, pageSize });
            res.status(pRes.status).json(pRes.data);
        }
        catch (err) {
            res.status(500).json({ error: err.message });
        }
    });
    // ── POST /updateState ────────────────────────────────────────────────
    router.post("/updateState", async (req, res) => {
        try {
            const { deviceId, topic, payload } = req.body;
            const pRes = await protonestCall("post", "/update-state-details", {
                deviceId,
                topic,
                payload,
            });
            res.status(pRes.status).json(pRes.data);
        }
        catch (err) {
            res.status(500).json({ error: err.message });
        }
    });
    // ── GET /wsToken ─────────────────────────────────────────────────────
    // Returns a short-lived Protonest JWT for WebSocket connections.
    // The client uses this to connect directly to wss://api.protonestconnect.co/ws
    router.get("/wsToken", async (req, res) => {
        try {
            const token = await tokenManager.getToken();
            res.json({ wsToken: token });
        }
        catch (err) {
            res.status(500).json({ error: err.message });
        }
    });
    return router;
}
//# sourceMappingURL=protonest.js.map