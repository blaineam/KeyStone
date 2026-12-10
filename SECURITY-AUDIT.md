# Security Audit

- **Last audit:** 2026-12-09 (AI-assisted, Claude, iterative loop)
- **Audited commit:** f6de8fcbb4283400e45e080b0dd85175878e4057
- **Result:** clean with accepted risks after 2 passes (static review: the host Mac was at load ~275, so no `swift build` or `swift test`; the change is syntax-checked and CI builds and tests it)
- **Method:** see AUDIT-PROMPT.md template (checklist + fix-until-clean loop). Builds on the 2026-04-06 report in SECURITY_AUDIT.md, whose fixes were re-verified in code (C1 to C4, H1 to H6, M1 to M4 all still hold; every workflow action is SHA-pinned).

## Findings fixed
| # | Severity | Area | Summary | Fix commit |
|---|----------|------|---------|------------|
| 2 | Low | Input validation | Persisted settings (font size, line height, indent width, large-file threshold) loaded from UserDefaults without range checks; now clamped. | (this branch) |
| 1 | Low | Memory / DoS | `TreeSitterParser.parse(_ string:)` answered each tree-sitter read with a fresh copy of the whole rest of the document, all kept until the parse ended (quadratic memory on a large file). It now hands back 4 KiB chunks, like the text views' own provider. | f6de8fc |

## Accepted risks (do not re-raise)
- Regular-expression find/replace on a user-typed pattern: capped at 1000 characters, 10,000 matches and (since 2026-12-10) a 2 s time budget enforced via `.reportProgress`, so a pathological pattern is cut off (tests: RegexDeadlineTests).
- JavaScriptFormatter runs js-beautify and terser in an isolated JavaScriptCore context (no bridged objects, no network). Input is capped at 2 MiB; formatting on the calling thread can still be slow on adversarial input.
- TailFollowManager re-reads the whole followed file on each poll: a cost for the host app to choose its interval for, not a vulnerability.
- Remaining `fatalError`s guard programmer invariants (UIKit contract types, tree state), not document content.

## Owner action required
- None. (Branch protection is a GitHub repository setting, left unset on this solo repo.)

## History
| Date | Commit | Passes | Result |
|------|--------|--------|--------|
| 2026-04-06 | (see SECURITY_AUDIT.md) | 1 | all findings fixed |
| 2026-12-09 | f6de8fc | 2 | clean with accepted risks |
| 2026-12-09 | (this branch) | 2 (second independent pass) | clean: no crypto, Keychain, network, or secrets in library; osv-scanner found no lockfile to scan (SwiftPM deps tree-sitter and TreeSitterLanguages are version-ranged, no Package.resolved committed); workflows SHA-pinned |
