// functions/src/middleware/ownership.ts
//
// Check that the caller owns the requested device.

import { Response, NextFunction } from "express";
import * as admin from "firebase-admin";
import { AuthRequest } from "./auth";

export async function verifyOwnership(
    req: AuthRequest,
    res: Response,
    next: NextFunction
): Promise<void> {
    const uid = req.uid;
    const deviceId = req.body?.deviceId || req.query?.deviceId;

    if (!uid) {
        res.status(401).json({ error: "Not authenticated" });
        return;
    }

    if (!deviceId) {
        res.status(400).json({ error: "deviceId is required" });
        return;
    }

    try {
        const doc = await admin
            .firestore()
            .collection("users")
            .doc(uid)
            .collection("devices")
            .doc(deviceId as string)
            .get();

        if (!doc.exists) {
            res.status(403).json({ error: "Device not owned by user" });
            return;
        }

        next();
    } catch (err) {
        res.status(500).json({ error: "Ownership check failed" });
    }
}
