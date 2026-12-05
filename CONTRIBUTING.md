# Contributing to KeyStone

Thanks for being here. KeyStone is a cross-platform code editor component for SwiftUI on iOS and macOS, with syntax highlighting, line numbers, bracket matching and find and replace. It started from ideas in the Runestone editor and has grown its own macOS support.

Small fixes, bug reports, and good questions are all welcome. You do not need to
ask permission to fix a typo or a clear bug.

## Before you start

- For anything bigger than a small fix (a new feature, a behavior change, a big
  refactor), please **open an issue first** so we can agree on the shape before
  you spend your time.
- Look through existing issues and pull requests in case someone is already on it.
- Be kind. This project follows the [Code of Conduct](CODE_OF_CONDUCT.md).
- Found a security problem? Please do not open a public issue. Follow
  [SECURITY.md](SECURITY.md) instead.

## Building and testing

```bash
swift build
swift test
```

You need a Mac with a recent Xcode. The package depends on tree-sitter and a set of language parsers, which Swift Package Manager fetches for you the first time. CI also builds with `xcodebuild`; if you change platform-specific code, check both iOS and macOS still build.

## Code style

Follow the style of the file you are in. CI rejects trailing whitespace in `Sources/` and `Tests/`, so make sure your editor trims it. Add or update tests in `Tests/KeystoneTests` for behavior you change, and add a line to `CHANGELOG.md` for anything users would notice.

## Sending a pull request

1. Fork the repository and make a branch from `main`.
2. Keep the change focused. One idea per pull request is much easier to review.
3. Run the checks above and say in the description what you ran.
4. Describe what changed and why, and link the issue if there is one.

I read every pull request. I may ask for changes, and I may sometimes say no to
something that is good but does not fit; I will always tell you why.

## License of your contributions

KeyStone is released under the terms in [LICENSE](LICENSE). By opening a pull request you
agree that your contribution is licensed under those same terms. There is no CLA
and no sign-off requirement.

## Reporting bugs

Open an issue and include:

- what you expected, and what happened instead
- the smallest steps that reproduce it
- version or commit, and your OS
- the language and a small piece of text that triggers it, if it is editor-content related

Thank you for helping make KeyStone better.
