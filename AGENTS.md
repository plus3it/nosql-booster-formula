# Agent Instructions

Before starting any task in this repository:

1. Run `make agents/sync`. It writes the shared Plus3 IT instructions for this repository's tardigrade-ci version to `.agents/plus3it/AGENTS.md`.
2. Read `.agents/plus3it/AGENTS.md` and follow it together with this file. If the sync fails, tell the user, and don't guess the conventions.

These rules always apply, even without the shared instructions:

- Don't push, open pull requests, publish releases, or apply infrastructure changes unless the user asks. List those steps for a person in your final report.
- Don't edit files under `.agents/plus3it/`; they are generated and overwritten by the sync.

@.agents/plus3it/AGENTS.md


## Repository-specific

### Purpose

This formula installs the NoSQLBooster for MongoDB IDE on RedHat-family Linux and on Windows. The main states are `nosql-booster` (runs `nosql-booster.package` and `nosql-booster.config`), `nosql-booster.package`, `nosql-booster.config`, and the matching `.clean` states (`nosql-booster.clean`, `nosql-booster.package.clean`, `nosql-booster.config.clean`). Each state includes a `lin_*` or `win_*` file chosen by `grains.kernel`. It downloads an archive (Linux) or installer EXE (Windows) from the pillar key `nosql-booster:lookup:pkg:download_uri`, and without that key the state fails. Other keys are `pkg:download_sig`, `pkg:reg_guid` (required on Windows), `config:install_root`, and `config:license_string`. `test.yml` tests the `nosql-booster` state on AlmaLinux 8 and 9, and on `windows-2019`, `windows-2022`, and `windows-2025`.

### Formula-specific files

- `nosql-booster/files/default/nosqlbooster.desktop.jinja`: the Linux desktop entry. `config/lin_file.sls` installs it as `/usr/share/applications/nosqlbooster.desktop`.
- `tests/pillar/nosql-booster/main.sls`: sets `download_uri` per `grains.os_family`, and sets `download_sig` and `reg_guid` for Windows. It is the only test pillar.
