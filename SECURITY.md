# Security Policy

Thank you for taking the time to look after KeyStone. If you think you have found a
security problem, I want to hear about it, and I will take it seriously.

## How to report

Please report privately, not in a public issue, discussion, or pull request.

1. Open this repository's **Security** tab.
2. Choose **Report a vulnerability**.
3. Tell me what you found, how to reproduce it, and what you think the impact is.

That opens a private conversation between you and me on GitHub. Nobody else can
see it until we decide to publish a fix and an advisory together.

## What is in scope

Keystone is a code editor component for SwiftUI. It does no networking and keeps no accounts, so its risk comes from untrusted text and the native code under it:

- crashes, hangs, or memory-safety problems triggered by a crafted document (tree-sitter parsing, the C interop layer, unsafe pointer use)
- regular-expression or highlighting work that can be made to run away on hostile input
- anything in find and replace, undo, or pasteboard handling that could corrupt or expose a user's text
- the package dependencies it pulls in

Problems in your own app, or in Apple's frameworks, belong with you or Apple, but I am happy to help work out which it is.

If you are not sure whether something counts, report it anyway. I would rather
read one report too many than miss one.

## What to expect

- An acknowledgement within a few days.
- A straight answer on whether I can reproduce it and how serious I think it is.
- A fix or a clear plan, and a heads-up before anything is published.
- Credit in the release notes and advisory if you would like it. Just say how you
  want to be named, or that you would rather stay anonymous.

Please give me a reasonable chance to ship a fix before you share details
publicly.

## Supported versions

Security fixes go into the **latest release**. If you are on an older one, the
fix is to update.

Earlier findings and how they were fixed are written up in [SECURITY_AUDIT.md](SECURITY_AUDIT.md). That file is an audit report, not a policy; this page is the policy.

Thank you for helping keep this project and the people who use it safe.
