"use strict";
// functions/src/services/protonest-token-manager.ts
//
// Manages Protonest JWT lifecycle: login, cache, refresh, retry.
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.ProtonestTokenManager = void 0;
const axios_1 = __importDefault(require("axios"));
const BASE_URL = "https://api.protonestconnect.co/api/v1/user";
class ProtonestTokenManager {
    constructor(email, password) {
        this.email = email;
        this.password = password;
        this.tokenPair = null;
        this.loginPromise = null;
    }
    /** Get a valid JWT, refreshing or re-logging-in as needed. */
    async getToken() {
        var _a;
        if (this.tokenPair && Date.now() < this.tokenPair.expiresAt - 30000) {
            return this.tokenPair.jwt;
        }
        // Try refresh if we have a refresh token
        if ((_a = this.tokenPair) === null || _a === void 0 ? void 0 : _a.refresh) {
            try {
                const newJwt = await this.refresh(this.tokenPair.refresh);
                this.tokenPair = {
                    jwt: newJwt,
                    refresh: this.tokenPair.refresh,
                    expiresAt: Date.now() + 55 * 60 * 1000, // assume ~1h
                };
                return this.tokenPair.jwt;
            }
            catch (_b) {
                // refresh failed, fall through to login
                this.tokenPair = null;
            }
        }
        return (await this.login()).jwt;
    }
    /** Force re-login (e.g. after 401). */
    async forceRefresh() {
        this.tokenPair = null;
        return (await this.login()).jwt;
    }
    async login() {
        // Deduplicate concurrent login attempts
        if (this.loginPromise)
            return this.loginPromise;
        this.loginPromise = (async () => {
            var _a, _b, _c, _d, _e, _f, _g, _h, _j;
            console.log(`[ProtonestTokenManager] Logging in as: ${this.email} (password length: ${this.password.length})`);
            if (!this.email || !this.password) {
                throw new Error("Protonest credentials not configured. Set PROTONEST_EMAIL and PROTONEST_SECRET_KEY secrets.");
            }
            try {
                const res = await axios_1.default.post(`${BASE_URL}/get-token`, {
                    email: this.email,
                    password: this.password,
                }, {
                    headers: { "Content-Type": "application/json" },
                });
                console.log(`[ProtonestTokenManager] Login response status: ${res.status}`);
                console.log(`[ProtonestTokenManager] Login response keys: ${Object.keys(res.data)}`);
                const data = res.data;
                // Handle nested response: { status: "Success", data: { jwtToken, refreshToken } }
                const tokenData = (_a = data.data) !== null && _a !== void 0 ? _a : data;
                const pair = {
                    jwt: (_d = (_c = (_b = tokenData.jwtToken) !== null && _b !== void 0 ? _b : tokenData.token) !== null && _c !== void 0 ? _c : tokenData.jwt) !== null && _d !== void 0 ? _d : "",
                    refresh: (_f = (_e = tokenData.refreshToken) !== null && _e !== void 0 ? _e : tokenData.refresh) !== null && _f !== void 0 ? _f : "",
                    expiresAt: Date.now() + 23 * 60 * 60 * 1000, // ~24h per docs
                };
                if (!pair.jwt) {
                    console.error(`[ProtonestTokenManager] Could not extract JWT from response: ${JSON.stringify(data)}`);
                    throw new Error("Failed to extract JWT from Protonest login response");
                }
                console.log(`[ProtonestTokenManager] Login successful, JWT length: ${pair.jwt.length}`);
                this.tokenPair = pair;
                this.loginPromise = null;
                return pair;
            }
            catch (err) {
                this.loginPromise = null;
                console.error(`[ProtonestTokenManager] Login failed: ${(_g = err.response) === null || _g === void 0 ? void 0 : _g.status} ${(_j = JSON.stringify((_h = err.response) === null || _h === void 0 ? void 0 : _h.data)) !== null && _j !== void 0 ? _j : err.message}`);
                throw err;
            }
        })();
        return this.loginPromise;
    }
    async refresh(refreshToken) {
        var _a, _b;
        const res = await axios_1.default.get(`${BASE_URL}/get-new-token`, {
            headers: {
                "Content-Type": "application/json",
                "X-Refresh-Token": refreshToken,
            },
        });
        return (_b = (_a = res.data.jwtToken) !== null && _a !== void 0 ? _a : res.data.token) !== null && _b !== void 0 ? _b : res.data.jwt;
    }
}
exports.ProtonestTokenManager = ProtonestTokenManager;
//# sourceMappingURL=protonest-token-manager.js.map