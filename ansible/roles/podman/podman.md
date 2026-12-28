Rootless Podman
===============

`podman` installs Podman and its rootless prerequisites for an existing service
account. It verifies subordinate IDs, configures lingering and the user Quadlet
directory, and installs the shared auto-update timer.

Required variables:

* `podman_user`: existing account running the containers.

The role verifies that the account already has subordinate UID and GID mappings
in `/etc/subuid` and `/etc/subgid`; it does not create or change those mappings.

The shared rootless Podman auto-update timer is always enabled. Containers opt
into updates individually through their Quadlet configuration.
