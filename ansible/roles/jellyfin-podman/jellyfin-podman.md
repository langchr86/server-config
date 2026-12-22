Jellyfin with rootless Podman
=============================

This prototype runs Jellyfin as `podman_user` using rootless Podman Quadlets.
It uses the official Jellyfin image and runs its process as the mapped
`podman_user`, avoiding image startup scripts that require host-level ownership
changes. The role supplies its container and private network Quadlet templates
to `podman-quadlet`. The `podman` Vagrant VM disables the optional `/dev/dri`
device mapping because the VM has no passed-through GPU.

The service account needs access to `/dev/dri` when hardware acceleration is
enabled. The role adds that account to the `render` and `video` groups when
device mappings are configured.
