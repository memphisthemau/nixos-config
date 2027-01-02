# nixos-config

Flake-based NixOS configuration. The user environment is managed by
[Home Manager](https://github.com/nix-community/home-manager), running as a
NixOS module.

## Repository Layout

```text
.
├── flake.lock
├── flake.nix
├── home
│   └── memphis
│       └── default.nix
├── hosts
│   └── nixos
│       ├── default.nix
│       └── hardware-configuration.nix
└── modules
    ├── keyboard.nix
    └── nix.nix
```

Home Manager runs as a NixOS module, `nixos-rebuild` applies every change,
system or user.

## Option and Package References

- NixOS options: <https://search.nixos.org/options> or `man configuration.nix`.
- Home Manager options:
  <https://nix-community.github.io/home-manager/options.xhtml> or `man
  home-configuration.nix`.
- Packages: <https://search.nixos.org/packages> or `nix search nixpkgs <name>`.

## Installation Workflow

- Clone the configuration directory.

```sh
REPO="https://github.com/memphisthemau/nixos-config.git" \
nix-shell -p git && git clone "${REPO}"
```

- Generate the machine-specific hardware configuration.

```sh
nixos-generate-config --dir /tmp
```

- Copy the generated hardware configuration into the repository.

```sh
cp /tmp/hardware-configuration.nix
"${REPO}"/hosts/<hostname>/hardware-configuration.nix
```

- Build the system.

```sh
nixos-rebuild --flake ".#$(hostname -s)" build
```

- Activate and make this the default boot entry.

```sh
nixos-rebuild --flake ".#$(hostname -s)" switch --sudo
```

- Commit the new hardware configuration.

```sh
git add -am "Update hardware configuration for new machine"
```

- Authenticate with Github and push the change.

```sh
git auth login && git push
```

## Development Workflow

Run every command from the repository root.

- Stage new files before Nix can evaluate them. A flake can only see files that
  Git tracks. Nix sees edits to tracked files without staging.

```sh
git add -A
```

- Format every `.nix` file in the tree. Works like `gofmt`.

```sh
nix fmt -- --verbose --verbose --no-cache
```

- Evaluate flake outputs. Finds syntax errors, unknown options, and type
  errors. It does not build anything.

```sh
nix flake check
```

- Build the full system closure into `./result`. This does not activate it.

```sh
nixos-rebuild --flake ".#$(hostname -s)" build
```

- Review what will change: packages added, removed, or upgraded.

```sh
nix store diff-closures /run/current-system ./result
```

- (Optional) Activate now, but do not add to boot entry. A reboot returns to
  the previous generation.

```sh
nixos-rebuild --flake ".#$(hostname -s)" test --sudo
```

- Activate and make this the default boot entry.

```sh
nixos-rebuild --flake ".#$(hostname -s)" switch --sudo
```

- Commit and push.

```sh
git commit -am "..." && git push
```

## Package Update Workflow

NixOS and Home Manager packages are pinned by `flake.lock`. Running
`nixos-rebuild switch` without first updating the lock file will continue to
use the existing pinned package versions.

### Update the Local Repository

```bash
git switch main
git pull --ff-only
git status
```

### Update the Flake Inputs

```bash
nix flake update
```

This updates the `flake.lock` to the latest revisions allowed by `flake.nix`
including `nixpkgs` and Home Manager.

Review the changes.

```bash
git diff -- flake.lock
```

### Validate the Flake

```bash
nix flake check
```

### Build the Configuration without Activation

The hostname must match a `nixConfigurations` entry in `flake.nix`.

```bash
nixos-rebuild --flake ".#$(hostname -s)" build
```

A successful build creates a `result` symlink pointing to the new system
generation.

### Review the Package Changes

```bash
nix store diff-closures /run/current-system ./result
```

### Activate the New Generation

```bash
nixos-rebuild --flake ".#$(hostname -s)" switch --sudo
```

Confirm the active generation.

```bash
nixos-rebuild list-generations
```

### Commit the Updated Lock File

```bash
git add flake.lock
git commit -m "chore: update flake inputs"
git push
```

### Rollback Problematic Update

```bash
nixos-rebuild switch --rollback --sudo
```

To select an older generation manually, reboot and choose it from the
bootloader menu.
