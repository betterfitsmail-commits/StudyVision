// functions/src/middleware/auth.ts
//
// Verify Firebase ID token from Authorization header.

import { Request, Response, NextFunction } from "express";
import * as admin from "firebase-admin";

export interface AuthRequest extends Request {
    uid?: string;
}

export async function verifyAuth(
    req: AuthRequest,
    res: Response,
    next: NextFunction
): Promise<void> {
    const header = req.headers.authorization;
    if (!header || !header.startsWith("Bearer ")) {
        res.status(401).json({ error: "Missing or invalid Authorization header" });
        return;
    }

    const idToken = header.split("Bearer ")[1];
    try {
        const decoded = await admin.auth().verifyIdToken(idToken);
        req.uid = decoded.uid;
        next();
    } catch (err) {
        res.status(401).json({ error: "Invalid or expired ID token" });
    }
}
