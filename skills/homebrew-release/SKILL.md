---
name: homebrew-release
description: "Create a Homebrew tap, package a project as a formula or cask, publish or update a version, or automate verified updates after releases. Use for maintainer tasks, not routine installation of third-party packages."
metadata:
  version: "1.0"
  knowledge-reviewed: "2026-12-31"
  tags: ["homebrew", "tap", "formula", "cask", "release"]
---

# Publish a project with Homebrew

Identify the requested outcome first. A local draft, an initial publication, a version update and release automation have different side effects. Preserve the requested scope. Do not infer permission to create public repositories, publish upstream releases, change credentials or bypass review from a packaging request.

## Inspect before changing anything

- Check the project and tap remotes, default branches, local changes, existing packages, release jobs and maintainer policy. Reuse an existing tap or release tool when it fits. Check for an existing Homebrew package and naming conflicts.
- Establish the intended audience, a concrete release tag and version, supported OS and CPU combinations, install layout, license evidence and a harmless test. Verify published assets against the build matrix. A target name alone does not establish compatibility.
- For a command-line tool or library, consider a source formula. For a graphical app or upstream binary distribution, consider a cask. Respect an existing third-party binary formula. Do not describe upstream archives as Homebrew bottles. If the user targets Homebrew/core or Homebrew/cask, follow that repository's current submission rules instead of publishing a personal tap.

## Choose the work

- **New package or new platform** — Read [Package and publish](references/package.md) for tap naming, source, binary and cask layouts, and consumer tests.
- **New version or failed release** — Compare the installed formula or cask with the requested upstream release. Read [Verify and update](references/update.md) for integrity checks, version ordering, retries and recovery.
- **Automatic updates** — Apply the same verification on every run. Read [Release automation](references/automation.md) for event order, authorization and concurrent runs. Use [Verify and update](references/update.md) when implementing the update step.

## Finish with evidence

Inspect the final diff. Run the package test on each available target. Exercise the exact documented install or upgrade from a clean consumer environment when possible. Check the installed executable by its Homebrew path or verify the installed app version. A successful build, workflow or syntax check alone cannot establish that installation works.

Before any external write, check the target, authority and branch rules. If a necessary permission or artifact is missing, keep the verified local work and identify the specific blocker. Report the package name, version, supported platforms, exact consumer command, what changed locally and remotely, and untested paths. Distinguish a manual rehearsal from the next automatic release.
