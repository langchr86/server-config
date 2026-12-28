Rootless Podman
===============

`podman` installs Podman and its rootless prerequisites for an existing service
account. It configures subordinate IDs, lingering, the user Quadlet directory,
and the optional shared auto-update timer.

Required variables:

* `podman_user`: existing account running the containers.

Optional variables:

* `podman_subuid_start`: subordinate UID start. Defaults to `100000`.
* `podman_subuid_count`: subordinate UID and GID range size. Defaults to
  `65536`.
* `podman_auto_update`: installs the shared rootless Podman auto-update timer.
  Defaults to `false`.
