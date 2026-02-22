"use strict";
// functions/src/middleware/ownership.ts
//
// Check that the caller owns the requested device.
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
Object.defineProperty(exports, "__esModule", { value: true });
exports.verifyOwnership = verifyOwnership;
const admin = __importStar(require("firebase-admin"));
async function verifyOwnership(req, res, next) {
    var _a, _b;
    const uid = req.uid;
    const deviceId = ((_a = req.body) === null || _a === void 0 ? void 0 : _a.deviceId) || ((_b = req.query) === null || _b === void 0 ? void 0 : _b.deviceId);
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
            .doc(deviceId)
            .get();
        if (!doc.exists) {
            res.status(403).json({ error: "Device not owned by user" });
            return;
        }
        next();
    }
    catch (err) {
        res.status(500).json({ error: "Ownership check failed" });
    }
}
//# sourceMappingURL=ownership.js.map