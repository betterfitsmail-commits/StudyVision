// functions/src/services/protonest-token-manager.ts
//
// Manages Protonest JWT lifecycle: login, cache, refresh, retry.

import axios from "axios";

const BASE_URL = "https://api.protonestconnect.co/api/v1/user";

interface TokenPair {
    jwt: string;
    refresh: string;
    expiresAt: number; // unix ms
}

export class ProtonestTokenManager {
    private tokenPair: TokenPair | null = null;
    private loginPromise: Promise<TokenPair> | null = null;

    constructor(
        private readonly email: string,
        private readonly password: string
    ) { }

    /** Get a valid JWT, refreshing or re-logging-in as needed. */
    async getToken(): Promise<string> {
        if (this.tokenPair && Date.now() < this.tokenPair.expiresAt - 30_000) {
            return this.tokenPair.jwt;
        }

        // Try refresh if we have a refresh token
        if (this.tokenPair?.refresh) {
            try {
                const newJwt = await this.refresh(this.tokenPair.refresh);
                this.tokenPair = {
                    jwt: newJwt,
                    refresh: this.tokenPair.refresh,
                    expiresAt: Date.now() + 55 * 60 * 1000, // assume ~1h
                };
                return this.tokenPair.jwt;
            } catch {
                // refresh failed, fall through to login
                this.tokenPair = null;
            }
        }

        return (await this.login()).jwt;
    }

    /** Force re-login (e.g. after 401). */
    async forceRefresh(): Promise<string> {
        this.tokenPair = null;
        return (await this.login()).jwt;
    }

    private async login(): Promise<TokenPair> {
        // Deduplicate concurrent login attempts
        if (this.loginPromise) return this.loginPromise;

        this.loginPromise = (async () => {
            console.log(`[ProtonestTokenManager] Logging in as: ${this.email} (password length: ${this.password.length})`);
            if (!this.email || !this.password) {
                throw new Error("Protonest credentials not configured. Set PROTONEST_EMAIL and PROTONEST_SECRET_KEY secrets.");
            }
            try {
                const res = await axios.post(`${BASE_URL}/get-token`, {
                    email: this.email,
                    password: this.password,
                }, {
                    headers: { "Content-Type": "application/json" },
                });

                console.log(`[ProtonestTokenManager] Login response status: ${res.status}`);
                console.log(`[ProtonestTokenManager] Login response keys: ${Object.keys(res.data)}`);

                const data = res.data;
                // Handle nested response: { status: "Success", data: { jwtToken, refreshToken } }
                const tokenData = data.data ?? data;
                const pair: TokenPair = {
                    jwt: tokenData.jwtToken ?? tokenData.token ?? tokenData.jwt ?? "",
                    refresh: tokenData.refreshToken ?? tokenData.refresh ?? "",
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
            } catch (err: any) {
                this.loginPromise = null;
                console.error(`[ProtonestTokenManager] Login failed: ${err.response?.status} ${JSON.stringify(err.response?.data) ?? err.message}`);
                throw err;
            }
        })();

        return this.loginPromise;
    }

    private async refresh(refreshToken: string): Promise<string> {
        const res = await axios.get(`${BASE_URL}/get-new-token`, {
            headers: {
                "Content-Type": "application/json",
                "X-Refresh-Token": refreshToken,
            },
        });
        return res.data.jwtToken ?? res.data.token ?? res.data.jwt;
    }
}
