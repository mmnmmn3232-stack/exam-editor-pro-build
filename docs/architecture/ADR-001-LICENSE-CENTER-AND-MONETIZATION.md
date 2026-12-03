# ADR-001 — License Center, Entitlements & Monetization-Ready Architecture

**Project:** Exam Editor Pro  
**Decision date:** 2026-11-23  
**Status:** User-approved product decisions; architecture baseline approved for planning. Formal pre-Phase-3 gate sign-off remains required.  
**Applies to:** Phase 2.5 exit / mandatory pre-Phase-3 checkpoint; implementation work package in Phase 3  
**Scope:** Documentation and architecture only. No application, backend, dashboard, payment, or licensing code is authorized by this ADR.

---

## 1. Context and goals

Exam Editor Pro will not be distributed as a permanently free application. The commercial model combines a one-time permanent base-use license with an optional Pro subscription. A limited trial is available only through an administrator-issued code.

The solution must be manageable from the owner's Samsung S21 FE through a mobile-friendly Arabic RTL web dashboard. No separate Android administration app is required. The initial operating target is zero-cost hosting and tooling, with no paid plan, card, custom domain, or automatic billing enabled.

## 2. Approved product decisions

### 2.1 Trial access
- Trial access is not automatic.
- An administrator issues a unique, one-time Trial code.
- The administrator sets the trial duration and device limit at issuance.
- The trial clock starts on successful redemption, using server time.
- A redeemed code cannot be reused.
- A new trial is not automatically granted after expiry; any exception requires administrator approval.
- When the trial expires, the app enters **read-only mode**: existing exams remain openable and readable, editing/writing is disabled, and export/recovery access is retained according to the approved data-protection policy.
- The app displays a clear trial-expired message and a route to enter a purchased Base activation code.

### 2.2 Base-use license
- The customer pays once.
- The customer receives a unique activation code that can be redeemed once.
- Successful redemption creates a **permanent, non-expiring Base license**.
- Base does not require monthly or annual renewal.
- The administrator sets the price, maximum active devices, and transfer policy.
- Permanent means no time-based expiry; it does not prevent controlled suspension/revocation for fraud, refund, abuse, or an explicit administrative decision. Any such action must be audited and must not destroy user data.
- Prices and commercial terms are server-managed, never hard-coded in the APK.

### 2.3 Pro access
- Pro is optional and is added on top of an active Base license.
- Initial terms: monthly and annual.
- Pro expiry removes Pro-only entitlements and returns the customer to Base.
- Pro expiry does not cancel or remove the permanent Base license.
- A future Pro Lifetime offer may be considered separately; it is not part of the initial release decision.

### 2.4 Device limits and transfer
- The maximum number of active devices is configurable per license by the administrator; there is no single global fixed limit.
- Device transfer is supported under administrator-defined rules.
- Transfer/replacement must revoke the old device binding and issue a fresh device-bound license certificate for the new installation.
- Transfer attempts, approvals, revocations, and device changes are audit logged.
- IMEI or Android ID alone must not be treated as proof of device identity.

### 2.5 Distribution and payment
- Initial distribution channel: direct APK from a project-controlled source.
- Initial payment workflow: local/manual payment → administrator confirms receipt → administrator issues activation code or grants/extends Pro.
- Payment processing is separate from entitlement enforcement. A future payment provider can be added without rewriting the license core.
- No Stripe/Paddle/other payment processor is required for the initial release.
- Store-specific distribution/payment rules must be reviewed separately if a store distribution channel is introduced later.

## 3. Entitlement model

A central Entitlements service is the single authority for feature access. The seven engines and shared systems consume entitlement decisions; they do not implement payment, code redemption, or subscription rules independently.

Initial entitlement states:
- Trial Active
- Trial Expired (read-only)
- Base Active
- Pro Active
- Pro Expired (Base remains active)
- Suspended / Revoked (controlled policy and recovery path)

The entitlement model must support feature flags/permissions without hard-coding product prices or plan names into each engine.

## 4. Architecture and initial low-cost implementation target

The initial implementation target is a small, separable License Center:

| Concern | Initial target |
|---|---|
| Source control | Existing private GitHub repository |
| Admin UI | Cloudflare Pages, mobile-first Arabic RTL |
| License API | Cloudflare Workers |
| Relational data | Supabase PostgreSQL |
| Admin authentication | Supabase Auth or an equivalent server-validated admin identity |
| Signing | Ed25519 |
| Device key | Android Keystore |
| Client | Existing Flutter app |

This is a **target architecture**, not a guarantee that free-tier quotas or availability will remain unlimited. The first deployment must use free tiers only, must not attach a billing method or enable automatic paid upgrades, and must stop before any action that could incur charges. Supabase/Cloudflare free-tier limits, inactivity behavior, quotas, and current availability must be checked at implementation time. A zero-cost pilot is the target; permanent zero-cost production availability is not guaranteed.

The admin UI and license API are separate deployment surfaces, but they are one License Center product. No second Android app is to be built.

## 5. Security requirements

- Generate activation codes with a cryptographically secure random generator and at least 128 bits of entropy.
- Store only a secure hash/HMAC of redeemable codes, not plaintext codes.
- Apply rate limits and abuse controls to redemption attempts.
- Redeem codes atomically so concurrent requests cannot consume the same code twice.
- Keep the Ed25519 private signing key only in server-side secret storage; embed only public verification keys in the Flutter application.
- Include a key identifier in signed license certificates to support signing-key rotation.
- Generate a per-installation device key using Android Keystore; the private key must not leave the device.
- Bind the license certificate to the registered device public-key identity where the device policy requires it.
- Use HTTPS/TLS for all client/API communication.
- Never expose Supabase service-role credentials or signing secrets in the browser, APK, or Git repository.
- Maintain an immutable/auditable record of code issuance/redemption, payment confirmation, device transfer, Pro activation/expiry, suspension, and revocation.
- Device binding raises the cost of casual sharing; it is not absolute protection on compromised/rooted devices.

## 6. Offline and data-protection policy

- First activation and code redemption require connectivity.
- After activation, the client verifies the signed license certificate locally.
- The app may continue offline under a bounded grace policy; **30 days is a proposed initial value, not yet a final operational setting**.
- Revocation cannot be delivered instantly to a device that remains offline; the limitation must be explicit.
- Time checks use the last trusted server time and rollback indicators; perfect protection against device-clock manipulation is not claimed.
- User exam data is stored independently of license state.
- Trial expiry changes the app to read-only; it must not delete or corrupt exams.
- Pro expiry returns the user to Base.
- License or service failure must not destroy local data. Recovery/export access must remain available under the defined read-only policy.

## 7. Admin dashboard requirements

The owner operates the dashboard from a phone or desktop browser. It must be responsive and Arabic RTL-first.

Minimum capabilities:
1. Issue Trial codes and set duration/device limit.
2. Issue Base one-time activation codes after manual payment confirmation.
3. Set and update Base price.
4. Grant, renew, and expire monthly/annual Pro.
5. Set maximum devices per license.
6. View registered devices and transfer/revoke bindings.
7. View customer/license state and redemption history.
8. Suspend/revoke/replace codes and licenses with reason and audit record.
9. Manage admin roles and permissions.
10. View operational and sales summaries.

## 8. Delivery placement in the three project phases

- **Phase 1 — Requirements:** closed; no reopening.
- **Phase 2 — Seven engines and shared systems:** continue current work. Add the minimum viable Remote Release & Update Gate as an early shared-system workstream, before any public APK release. This includes a stable control endpoint, remotely managed version policy, mandatory/optional update decision, in-app APK download handoff to Android's installer, integrity checks, and safe offline behavior. This is not the full License Center and does not activate subscriptions. The full admin dashboard, licensing, and commercial operations remain deferred to Phase 3.
- **Phase 2.5 — Application Feature Consolidation & Scope Review:** after Phase 2 closure, complete the scope/exit gate and incorporate this ADR into the consolidated roadmap.
- **Mandatory Monetization-Ready Architecture checkpoint:** immediately before Phase 3, after Phase 2 and Phase 2.5 gates are complete. Review this ADR against all seven engines, identity/permissions, storage, backup/restore, migration, offline operation, ads boundary, and data protection. Phase 3 cannot open until this checkpoint is signed off.
- **Phase 3 — Functional Implementation, Legacy Parity & Teacher Workflow Acceptance:** build the complete mobile-first administration dashboard and License Center alongside the free pilot period, after the minimum release-control gate is operational. Complete licensing, user/device administration, Base/Pro/trial entitlements, audit, and operational reporting before paid public launch. This work package must not displace legacy parity and teacher-workflow acceptance.

### Delivery timing and free-pilot operating model
- The former 7–10-working-day target is withdrawn. It is not a deadline or launch condition.
- The first public APK may be released as a free pilot only after the minimum Remote Release & Update Gate and the applicable app-release acceptance checks are implemented and verified.
- The free pilot is planned for approximately 30 days, with no fixed expiry date; the owner may extend it based on adoption, feedback, stability, and dashboard readiness.
- During the free pilot, editing remains available without subscription or activation-code requirements. This public-pilot access is distinct from the later administrator-issued Trial entitlement described in Section 2.1.
- The full administration dashboard and License Center are developed during the pilot. Paid access is not enabled until the complete commercial-readiness gate is passed.
- The schedule is readiness-driven, not calendar-driven. A delayed dashboard does not force premature commercialization, and a pilot extension does not require a new APK solely to remain free.

## 9. Explicitly deferred

Until separately authorized and scheduled:
- Payment gateway/automatic card processing.
- In-app checkout.
- Ad SDK or ad network; only a provider-independent boundary is part of architecture review.
- Separate Android admin application.
- Pro Lifetime commercial launch.
- Paid hosting, custom domain, paid database, or automatic plan upgrades.
- Full school/organization billing and seat-management workflows.
- Any production licensing implementation during Phase 2 or Phase 2.5.

## 10. Gate acceptance checklist

- [ ] Confirm this ADR against all seven engines and shared systems.
- [ ] Define versioned entitlement and license-certificate schemas.
- [ ] Define API contracts and atomic code-redemption semantics.
- [ ] Approve device transfer, revocation, and offline-grace policies.
- [ ] Confirm data remains readable/exportable after trial expiry and Base remains permanent after Pro expiry.
- [ ] Review secrets, signing-key rotation, admin RBAC, audit, backups, and privacy.
- [ ] Verify no payment or ad dependency is introduced into core editing/saving.
- [ ] Confirm free-tier constraints and zero-billing guardrails before provisioning.
- [ ] Update Phase 3 roadmap and project handoff.
- [ ] Record formal checkpoint sign-off before opening Phase 3.

**Decision summary:** Exam Editor Pro sells a permanent Base license once, offers admin-issued limited trials, and sells optional monthly/annual Pro. The License Center is a mobile-first web dashboard plus a server API, not a second Android app. Before any public APK release, Phase 2 must deliver the minimum remote release/update control so the owner can manage versions without the dashboard. The app may then run a free, approximately 30-day pilot (extendable at the owner's discretion) while the full dashboard and License Center are built in Phase 3. No subscriptions or activation-code gate apply during the public pilot. The 7–10-working-day dashboard target is withdrawn; paid launch is governed by readiness gates, not a fixed date.
