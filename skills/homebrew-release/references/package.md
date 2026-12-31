# Package and publish

## Locate the tap

For GitHub, repository `owner/homebrew-tools` maps to tap `owner/tools` and package `owner/tools/widget`. A repository named `homebrew-tap` maps to `owner/tap`. For another host, document `brew tap owner/tools <git-url>` before installation. Keep access requirements explicit. Private tap access does not automatically grant access to downloads.

Check existing taps and upstream release tooling before creating a repository. For a new writable local tap, `brew tap-new owner/tools` generates a Git repository and workflows. Inspect the generated publication jobs for conflicts with the project's pipeline. For a standalone Git checkout, create only the needed directories. If Homebrew belongs to another account, use a disposable runner or isolated prefix. Never change ownership of a shared installation.

## Choose the artifact

Inspect the archive listing, executable name, CPU, minimum OS, shared libraries and runtime dependencies. Verify downloaded bytes against the publisher’s evidence before installation. For detailed checks, see [Verify and update](update.md). Use a fixed version URL. Obtain the license from the project. Omit an unverified license. Preserve package naming conventions and check the Ruby class with Homebrew.

**Source formula.** Put the definition in `Formula/widget.rb`. Include a verified description, homepage and release URL. Use the source archive checksum, build-only dependencies and the project's reproducible installation command. For example, adapt this fragment to a Go project with a root main package.

```ruby
depends_on "go" => :build

def install
  system "go", "build", *std_go_args, "."
end

test do
  assert_match version.to_s, shell_output("#{bin}/widget --version")
end
```

Check version injection if the build reads Git tags. Source archives may lack Git metadata. Include required resources for offline dependency resolution where applicable.

**Third-party binary formula.** Use explicit OS and architecture constraints and separate URL and SHA-256 values for each supported target. For a single raw executable, use a stanza like this inside the formula class. Supply the actual checksum and stable URL. For archives, omit `using: :nounzip` and install the extracted path.

```ruby
url "https://example.org/releases/v2.0.0/widget-arm64", using: :nounzip
version "2.0.0"
sha256 "<verified digest>"
depends_on arch: :arm64
depends_on :macos

def install
  bin.install "widget-arm64" => "widget"
end
```

**Cask.** Use `Casks/widget.rb`, a matching token, version, SHA-256, URL, name, description, homepage and the appropriate artifact such as `app "Widget.app"` or `binary "widget"`. For separate downloads, map architecture labels with `arch` and supply matching `sha256 arm: ..., intel: ...`. Verify bundle layout, signature and supported systems. Keep Gatekeeper enabled. Review uninstall behavior before testing installer packages. Avoid destructive cleanup of user data.

## Test and deliver

1. Check Ruby syntax and run `brew style` and `brew audit` on the tapped package. Use the appropriate formula or cask option. Validate any livecheck rule separately with `brew livecheck owner/tools/widget`.
2. On a disposable host, use `brew tap owner/tools /absolute/path/to/checkout` for a committed local candidate. Confirm the tap revision. For a source formula, test with `brew install --build-from-source owner/tools/widget`. Use `brew test owner/tools/widget` for a formula with a meaningful test. For a cask, use `brew install --cask owner/tools/widget` and verify the installed artifact. Avoid tests that need real user data, accounts or credentials.
3. For authorized publication, commit the reviewed files and use the repository's normal push or pull request path. Check the remote default branch and package contents. Do not create a second release just to host the same upstream assets.
4. Verify `brew install owner/tools/widget` on a clean machine for a public GitHub formula. Explicitly tap first if the Homebrew version or trust policy requires it. Confirm the origin before granting trust. For a formula, run `"$(brew --prefix owner/tools/widget)/bin/widget" --version` to avoid a different installation on PATH. Where supported, test an upgrade from the previous release.
5. Document install, supported platforms, executable or app name, upgrade and removal. Untap only when no other installed package depends on the tap. Remove only disposable resources created for the test.

Consult the [tap guide](https://docs.brew.sh/How-to-Create-and-Maintain-a-Tap), [Formula Cookbook](https://docs.brew.sh/Formula-Cookbook), [Cask Cookbook](https://docs.brew.sh/Cask-Cookbook) and [Homebrew manual](https://docs.brew.sh/Manpage) for current syntax.
