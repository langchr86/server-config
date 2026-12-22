Copilot Instructions
====================


## Source of truth

* Start with [README.md](../README.md) for the infrastructure overview, deployment entry points and services.
* Follow [docs/development-principles.md](../docs/development-principles.md) for development conventions.
* Use the docs in [docs](../docs) for host, network, service,
  and operational context before changing the corresponding Ansible or container configuration.
* Read the Markdown file in a role directory when it exists. It documents role-specific behavior and assumptions.

Useful documentation by topic:

* Development and deployment: `docs/vagrant-development.md`, `docs/vagrant-troubleshooting.md`, and `docs/deployment-ubuntu.md`.
* Server hosts: `docs/lang-main.md`, `docs/lang-backup.md`.
* Infrastructure: `docs/hardware.md`, `docs/network.md`, `docs/router.md`, `docs/samba.md`, and `docs/performance.md`.
* Keep architecture diagrams and other diagrams under `docs/images/`.

## Repository structure

* `ansible/playbook_*.yml` are host entry points.
* `ansible/roles/<role>/` contains role defaults, tasks, handlers, templates, and role documentation.
* `ansible/group_vars/all` and `ansible/passwords.yml` contain shared configuration and encrypted or sensitive values.
* `Vagrantfile` and `docs/vagrant-development.md` define the disposable development environment.
* `linting/lint.sh` runs the repository's Ansible lint Docker workflow locally.
* GitHub Actions in `.github/workflows/`.

## Implementation rules

* Preserve existing Ansible patterns and use dedicated roles or the established shared roles instead of duplicating setup logic.
* Make changes idempotent. Prefer declarative modules, existing helpers, and stable rendered files over imperative shell work.
* Follow `docs/development-principles.md` for file and directory permissions:
  * Use general roles for default permission management.
  * Use a role's existing conventions for service-specific permissions.
* Keep one logical change focused on one purpose. Update directly related documentation and role Markdown when behavior or usage changes.
* Ask for further steps if you find additional things to change or fix.
* Preserve vault usage and encrypted values.
  Never place real passwords, private keys, tokens, connection secrets, or other sensitive infrastructure details in new code or documentation.
* Do not replace encrypted configuration with defaults that expose secrets or weaken a host's access controls.
* Be conservative around storage, networking, firewalls, SSH, backups, and public exposure.
  Document operational effects and avoid changes that are destructive or not safely reversible.
* Always keep changes minimal without breaking other things.
* Always keep documentation in code as minimal or none at all.
* Always place documentation in markdown files. They should be to the point and written to be read by human.

## Validation

* Validate YAML and Ansible changes with `linting/lint.sh` when Docker is available.
* For behavior changes, use the Vagrant environment described in `docs/vagrant-development.md`
  and target the relevant VM with `vagrant provision <main|backup>`.
* Before deployment, verify only the intended playbook or role is affected
  and distinguish local test values from real vault values.
