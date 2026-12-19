# SSO Login 401 Error — Troubleshooting Lab

Ez a labor egy valós vállalati bejelentkezési (SSO / OIDC Authorization Code Flow) incidens anonimizált szimulációja. A cél annak bemutatása, hogyan különíti el egy L1/L2 Application Operations vagy Help Desk technikus a kliensoldali, hálózati és identitásszolgáltatói (IdP) hibákat egy `401 Unauthorized` válasz esetén.

![Anonymized 401 Error Screenshot](assets/401-callback-demo.jpg)

## Incidens leírása (szimulált jegy)
* **Érintett alkalmazás:** `portal.example-corp.local`
* **Tünet:** A felhasználó sikeresen bejelentkezik az SSO felületen, majd a visszairányítás (`/login/callback?authType=ias&code=...&iss=...&state=...`) után **HTTP 401 Unauthorized** hibát kap.
* **Súlyosság:** P2 (több felhasználó nem tud belépni a belső portálra).

## L1/L2 Hibakeresési folyamat (Triage Checklist)
1. **Gyors kliensoldali kizárás (L1):**
   * Teszt inkognitó ablakban (lejárt vagy sérült session cookie kizárása).
   * Rendszeridő (NTP / clock skew) ellenőrzése a kliensen — pár perces eltérés már érvényteleníti a tokent.
   * Ellenőrzés: más felhasználónál vagy másik böngészőben is jelentkezik a hiba?
2. **URL és callback paraméterek vizsgálata (L1/L2):**
   * `code`: Egyszer használatos és rövid élettartamú.
   * `state`: A CSRF-védelem miatt egyeznie kell a böngésző sessionjében tárolt értékkel.
   * `iss` (issuer): Pontosan meg kell egyeznie a backend konfigurációjával.
3. **Alapvető hálózati és HTTP ellenőrzés (L2):**
   * `scripts/check-oidc-callback.sh` futtatása a válaszfejlécek és a HTTP státuszkód ellenőrzésére.
4. **Eszkaláció (ha továbbra is fennáll):**
   * **Ne** csatolj éles `code` vagy token értéket a hibajegyhez!

## Minta parancs (szintetikus)
```bash
bash scripts/check-oidc-callback.sh portal.example-corp.local
