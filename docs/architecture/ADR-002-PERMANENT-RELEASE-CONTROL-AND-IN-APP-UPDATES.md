# ADR-002 — Permanent Release-Control & In-App Update Principle

**Project:** Exam Editor Pro  
**Decision date:** 2026-11-24  
**Status:** Approved product and architectural principle; implementation pending Phase 2 work  
**Applies to:** Every distributable Android release, beginning with the first public APK  
**Scope:** Architecture and roadmap decision only. This ADR does not claim that the release-control service or updater has been implemented.

---

## 1. Decision

No version of Exam Editor Pro may be released to users unless it contains a reliable, tested mechanism for the owner to retain remote release control and direct users to a valid update.

This is a permanent release invariant, not a temporary pilot feature. A complete administration dashboard is not a prerequisite for the first release, but the minimum release-control capability is.

The owner must retain operational control through owner-owned service accounts and credentials, independently of whether the full administration dashboard exists or is available.

## 2. Product release strategy

1. Phase 2 delivers the minimum viable Remote Release & Update Gate before the first public APK.
2. Once the gate and applicable release checks pass, the application may be distributed directly as an APK outside Google Play.
3. The initial public pilot is free, with full editing access and no subscription or activation-code requirement.
4. The pilot is planned for approximately 30 days, but this is not a mandatory expiry date. The owner may extend it according to adoption, feedback, stability, and commercial readiness.
5. The full mobile-first Arabic RTL administration dashboard and License Center are built during the free pilot as Phase 3 work.
6. Paid access is activated only after the complete commercial-readiness gate is passed. Dashboard delay must not force an early paid launch.

Public-pilot access is distinct from the later administrator-issued Trial license entitlement. The pilot is not a mass issuance of Trial codes and does not start individual trial clocks.

## 3. Minimum release-control capability required before public APK

The first public APK must include:

- A stable, owner-controlled HTTPS control endpoint whose address is not casually changed between releases.
- A version-policy response containing at least the latest version, minimum supported version, update mode (optional/mandatory), release notes/message, APK download URI, and expected artifact digest.
- A startup/resume check with bounded caching and protection against malformed or stale policy responses.
- A blocking mandatory-update screen when the installed version is below the server's minimum supported version.
- An optional-update path that allows deferral when policy permits.
- An in-app download experience with progress, cancellation/retry where safe, and clear storage/network errors.
- APK integrity verification (at minimum SHA-256 against trusted release metadata) before handing the package to Android.
- Launch of Android's official package installer for final user-authorized installation. Silent installation is not promised on ordinary non-managed Android devices.
- A post-install/relaunch version check and recovery-safe behavior.
- Tests for online, offline, timeout, malformed response, failed download, digest mismatch, insufficient storage, installer cancellation, and version-policy transitions.

The updater must not claim that an update is installed until Android reports/observes the new package version.

## 4. Android package continuity and signing

- Keep the Android applicationId/package name stable across upgrades.
- Preserve the release signing identity and securely back up the signing key and recovery material.
- Increment versionCode for every distributed update; use a correctly managed versionName.
- Verify the downloaded APK's package identity and signing certificate against the expected release identity before installation, in addition to checking its digest.
- Never place signing private keys, Cloudflare administrative credentials, Supabase service-role keys, or other server secrets inside the APK or public repository.
- Treat loss of the Android signing key as a release-continuity incident: without the original signing identity, ordinary in-place upgrades may no longer be possible.

## 5. Target service boundary

Initial target, subject to implementation-time validation:

| Concern | Target |
|---|---|
| Version policy API | Cloudflare Workers |
| Policy/configuration storage | Supabase PostgreSQL |
| APK artifact hosting | Cloudflare R2 or a project-controlled GitHub Release |
| Temporary owner operation | Authenticated provider console / restricted administrative API |
| Future owner interface | Integrated mobile-first Arabic RTL administration dashboard |
| Android client | Existing Flutter application and Android package installer |

The service endpoint and artifact host must be owner-controlled. This is a target architecture, not a claim that accounts, resources, endpoints, or deployments already exist. Verify current free-tier limits and avoid enabling billing or paid upgrades without explicit owner approval.

The temporary operating path must not require exposing a database service-role key in a browser or APK. Restrict writes to the release policy to the owner; log every policy change. The future dashboard must use server-validated authentication and role-based authorization.

## 6. Failure, offline, and recovery policy

- A device that is offline cannot receive a new remote block/update command in real time. This limitation must be explicit.
- Cache the last valid policy and define a bounded freshness/grace rule. Do not treat an arbitrary network failure as proof that the installed app is obsolete.
- When the service is unavailable, preserve access under the last trusted policy within the defined grace window, unless a previously received mandatory policy already requires an update.
- A mandatory update may be enforced only after the client has obtained and validated a policy that marks the installed version unsupported.
- Never delete, overwrite, or make local exam data inaccessible merely because the update service is unavailable or an update fails.
- Keep user exam data independent of release-control and licensing state.
- Use atomic download/verification/install handoff; retain the old installed app and local data if installation is cancelled or fails.
- Provide an owner recovery path through provider accounts and documented backup credentials even before the dashboard exists.

## 7. Security and operational controls

- HTTPS/TLS for policy and artifact delivery.
- Validate response schema, version values, URLs, and digest format.
- Prefer signed release metadata or an equivalent authenticated integrity mechanism in addition to TLS and artifact digest verification.
- Rate-limit and monitor the policy endpoint without allowing public clients to write policy.
- Protect owner accounts with strong unique credentials and multi-factor authentication where available.
- Back up configuration, deployment instructions, signing material, and recovery codes securely.
- Maintain a release log: version, versionCode, artifact digest, release date, minimum supported version, mandatory/optional mode, and policy changes.
- Provide a rollback procedure that lowers the minimum supported version only when the older version is known safe; never roll back versionCode or reuse a signing identity.

## 8. Placement in the current four-phase project model

### Phase 1 — Requirements
Closed. This decision does not reopen Phase 1.

### Phase 2 — Seven engines and shared systems
Add the minimum Remote Release & Update Gate as an early shared-system workstream and a hard prerequisite for public APK distribution. Complete its contracts, client integration, owner-operated control path, and release tests. Do not build the full License Center or activate subscriptions in Phase 2.

### Phase 3 — Functional implementation, legacy parity, teacher acceptance, and commercialization
During the free pilot, build the complete administration dashboard and License Center, finish the required legacy feature parity and teacher-workflow acceptance, and validate operational security. Integrate release management into the dashboard so the owner can manage releases from one place. Paid launch remains blocked until commercial readiness is accepted.

### Phase 4 — Integration and operationalization
The broader integration and operationalization of the seven engines remains assigned to Phase 4; this ADR does not alter that phase's scope.

Phase 2.5 is abolished, and no standalone Monetization-Ready Architecture checkpoint is required to open Phase 3. The minimum Remote Release & Update Gate remains a Phase 2 hard prerequisite before the first public APK. Paid launch remains separately blocked until commercial readiness is accepted and the Project Owner explicitly authorizes paid activation.

## 9. Release gates

### Public free-pilot gate
- [ ] Minimum release-control service is deployed and owner-controlled.
- [ ] Mandatory and optional version-policy paths are tested.
- [ ] APK download, digest/signature/package validation, and Android installer handoff are tested on supported devices.
- [ ] Offline, timeout, server outage, cancellation, and failed-install recovery are tested.
- [ ] Stable package name and signing-key backup are verified.
- [ ] Local exam data survives upgrade and failed/cancelled update scenarios.
- [ ] First public APK passes the project's applicable build, regression, and handset acceptance checks.
- [ ] No subscription or activation-code requirement is enabled during the pilot.

### Paid-launch gate
- [ ] Full administration dashboard and License Center are operational.
- [ ] Base, Pro, administrator-issued Trial, device management, and audit controls are tested.
- [ ] Release management is integrated into the dashboard.
- [ ] Legacy parity, teacher workflow, migration, backup/recovery, privacy, and security acceptance are complete.
- [ ] Owner explicitly authorizes commercial activation.

## 10. Non-goals and constraints

- Google Play is not required for distribution or update control.
- Telegram is not the update channel.
- The design does not promise silent APK installation or bypass Android user consent.
- The first public pilot does not require the complete dashboard.
- No fixed 10-day dashboard deadline remains.
- A roughly 30-day free pilot is a planning target, not an automatic shutdown timer.
- This ADR authorizes documentation and architecture planning only; it does not authorize implementation, deployment, billing, or changes to application code by itself.

**Decision summary:** Every Exam Editor Pro release must retain a tested remote control and update path. Build the minimum release gate in Phase 2, distribute the first public APK free only after that gate passes, and build the complete dashboard and License Center during an extendable approximately 30-day free pilot. Do not activate paid access until the commercial-readiness gate passes.
