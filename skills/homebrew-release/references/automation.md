# Release automation

Trace who creates the release, when every artifact becomes available and which repository can write the tap. Use one publisher. Check native packaging support in the existing release tool first.

## Event order

- If the release pipeline creates or uploads assets, place the update after every required upload and checksum job succeeds. If the pipeline itself creates the release, call the updater directly after publication. A release created with GitHub Actions' default token usually cannot trigger another release workflow.
- For releases published outside the pipeline with artifacts already available, a GitHub `release` trigger with `types: [published]` and a stable-channel guard can suffice. A tag push alone does not establish asset readiness. For other providers, use the equivalent completion event.
- For a separate tap, use a narrowly authenticated handoff to a trusted workflow or a dedicated writer for that tap. Keep a manual retry that uses the same verification and accepts an expected tag. Remove obsolete cron jobs only when replacing them. Homebrew livecheck discovers versions but never commits an update.

Example for an existing GitHub release workflow that uploads assets after publication. Adapt job names and the command. The command must implement verification and the authorized delivery path.

```yaml
update_tap:
  needs: [upload_archives, upload_checksums]
  if: github.event_name == 'release' && !github.event.release.prerelease
  permissions:
    contents: read
  concurrency:
    group: publish-tools-tap
    queue: max
  runs-on: ubuntu-latest
  steps:
    - uses: actions/checkout@<reviewed-full-commit-sha>
      with:
        persist-credentials: false
    - run: ./scripts/update-tap "$RELEASE_TAG"
      env:
        RELEASE_TAG: ${{ github.event.release.tag_name }}
        GH_TOKEN: ${{ github.token }}
```

This example supplies read access only. Bind the tap writer separately to the trusted publication step. Confirm the runner and provider support the queue settings. Default GitHub concurrency can replace a pending run. A queue does not guarantee version order or serialize writers in different repositories.

## Trust boundaries

- Execute only reviewed code on trusted release refs. Never expose a writer to pull request code or untrusted package tests. Pin external actions to reviewed commits. Validate inputs and pass release data through quoted environment variables.
- Prefer short-lived credentials scoped to the tap. A dedicated write deploy key can serve a single repository when permitted. A source repository token alone cannot normally write a separate tap. Honor protected branches and required reviews. Check that the selected identity triggers required checks.
- Use authenticated metadata requests for rate limits when needed. Never forward metadata credentials to arbitrary downloads or redirects. Use separate, scoped authentication for private assets. Keep credentials out of definitions, logs, command arguments and Git history.
- Serialize publication, verify the expected tag again and use a normal fast-forward push or reviewed pull request. Limit retries to transient errors. Stop on digest mismatch, unexpected layout, permanent access failure or a newer release.

## Rehearse

Run a candidate update from an older package in an isolated checkout. Repeat on the same release. Simulate a missing target, bad hash, changed same-version asset, stale event and concurrent push. Assert that failures cannot write or publish anything. Test manual dispatch without changing a live version if authorized. Confirm the next real publication separately.

See [GitHub token behavior](https://docs.github.com/en/actions/concepts/security/github_token), [events](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows) and [workflow syntax](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax).
