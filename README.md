# openchamber-tools

Thin image layer on top of the official OpenChamber container image. It keeps
the official OpenChamber and OpenCode version and only adds common development
tools.

- Base: `ghcr.io/openchamber/openchamber:latest`
- Published image: `ghcr.io/broda24/openchamber-tools:latest`
- Registry updates are built by GitHub Actions; Arcane only pulls and displays
  them.

## What is added

`curl`, `ripgrep`, `jq`, `gh`, Python venv/pip/dev, build tools, `pkg-config`,
`procps`, `unzip`, `zip`, and the OpenCode CLI at `/usr/local/bin/opencode`.

The CLI version is taken from the OpenCode server bundled in the base image.
If the version cannot be detected, `OPENCODE_CLI_FALLBACK_VERSION` is used.

Go is optional and commented out in the Dockerfile. Add packages there and let
the workflow build a new image.

## Build behavior

The workflow runs:

- every 6 hours and checks whether the official base digest changed,
- on changes to the Dockerfile or workflow,
- manually via `workflow_dispatch`,
- and at least weekly to pick up Debian package updates.

It only pushes a new image when needed. After a build it records the base digest
and build time in this repository. That commit also keeps GitHub's scheduled
workflows from being paused after 60 days of repository inactivity.

## Adding tools

Edit `Dockerfile`, commit, push. The workflow builds a new image. Arcane shows
one image update for the whole container, not one per package.

If a new component is a long-running service rather than a CLI/library, run it
as its own container instead of adding it here.

## Arcane

Use `ghcr.io/broda24/openchamber-tools:latest` as the `image:` in the Compose
project. The image is private by default; the existing GHCR registry credential
in Arcane can read it.

Do not use Docker `build:` in Arcane here, otherwise Arcane treats the project as
local and does not show registry updates.
