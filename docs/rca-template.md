# Root Cause Analysis (RCA) — SSO / OIDC 401 Unauthorized

- **Incidentszám / Jegy:** SIM-401-001
- **Érintett szolgáltatás:** `portal.example-corp.local`
- **Súlyosság:** P2
- **Időablak (UTC / CET):** YYYY-MM-DD HH:MM – HH:MM

## 1. Összefoglaló
A felhasználók sikeres IdP-bejelentkezés után a `/login/callback` végponton `HTTP 401 Unauthorized` választ kaptak.

## 2. Hatás
- Érintett felhasználók / munkamenetek száma:
- Kiesés vagy degradáció jellege:

## 3. Kiváltó ok (Root Cause)
- [ ] Kliensoldali / cookie / inkognitó probléma
- [ ] Clock skew / NTP eltérés
- [ ] Hibás `redirect_uri` / `state` / `nonce` / `iss`
- [ ] IdP / backend token-validációs hiba

## 4. Idővonal
- **HH:MM** – Hiba észlelése
- **HH:MM** – `bash scripts/check-oidc-callback.sh portal.example-corp.local` futtatása
- **HH:MM** – Ideiglenes enyhítés (workaround)
- **HH:MM** – Végleges javítás és lezárás

## 5. Utólagos intézkedések (Action Items)
- [ ] Riasztás / logolás pontosítása
- [ ] Runbook frissítése
