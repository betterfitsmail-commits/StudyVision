// functions/src/routes/protonest.ts
//
// Express routes that proxy to the Protonest REST API.

import { Router } from "express";
import axios from "axios";
import { AuthRequest } from "../middleware/auth";
import { verifyOwnership } from "../middleware/ownership";
import { ProtonestTokenManager } from "../services/protonest-token-manager";

const BASE_URL = "https://api.protonestconnect.co/api/v1/user";

export function createProtonestRouter(tokenManager: ProtonestTokenManager): Router {
    const router = Router();

    // All routes require device ownership
    router.use(verifyOwnership as any);

    /** Helper: make a Protonest API call with automatic token retry. */
    async function protonestCall(
        method: "get" | "post",
        path: string,
        body?: any,
        extraHeaders?: Record<string, string>
    ): Promise<any> {
        let token = await tokenManager.getToken();

        const doRequest = async (jwt: string) => {
            return axios({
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
    router.post("/stateDevice", async (req: AuthRequest, res) => {
        try {
            const { deviceId } = req.body;
            const pRes = await protonestCall("post", "/get-state-details/device", {
                deviceId,
            });
            res.status(pRes.status).json(pRes.data);
        } catch (err: any) {
            res.status(500).json({ error: err.message });
        }
    });

    // ── POST /stateTopic ─────────────────────────────────────────────────
    router.post("/stateTopic", async (req: AuthRequest, res) => {
        try {
            const { deviceId, topic } = req.body;
            const pRes = await protonestCall(
                "post",
                "/get-state-details/device/topic",
                { deviceId, topic }
            );
            res.status(pRes.status).json(pRes.data);
        } catch (err: any) {
            res.status(500).json({ error: err.message });
        }
    });

    // ── POST /streamTopic ────────────────────────────────────────────────
    router.post("/streamTopic", async (req: AuthRequest, res) => {
        try {
            const { deviceId, topic, startTime, endTime, pagination, pageSize } =
                req.body;
            const pRes = await protonestCall(
                "post",
                "/get-stream-data/device/topic",
                { deviceId, topic, startTime, endTime, pagination, pageSize }
            );
            res.status(pRes.status).json(pRes.data);
        } catch (err: any) {
            res.status(500).json({ error: err.message });
        }
    });

    // ── POST /updateState ────────────────────────────────────────────────
    router.post("/updateState", async (req: AuthRequest, res) => {
        try {
            const { deviceId, topic, payload } = req.body;
            const pRes = await protonestCall("post", "/update-state-details", {
                deviceId,
                topic,
                payload,
            });
            res.status(pRes.status).json(pRes.data);
        } catch (err: any) {
            res.status(500).json({ error: err.message });
        }
    });

    // ── GET /wsToken ─────────────────────────────────────────────────────
    // Returns a short-lived Protonest JWT for WebSocket connections.
    // The client uses this to connect directly to wss://api.protonestconnect.co/ws
    router.get("/wsToken", async (req: AuthRequest, res) => {
        try {
            const token = await tokenManager.getToken();
            res.json({ wsToken: token });
        } catch (err: any) {
            res.status(500).json({ error: err.message });
        }
    });

    return router;
}
