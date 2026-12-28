Rootless Podman Quadlets
========================

`podman-quadlet` templates the Quadlet files supplied by a service role, reloads
the user's systemd manager, and starts the requested user services. The host
must use the `podman` role first to install and configure rootless Podman.

Required variables:

* `podman_user`: existing account running the containers.
* `podman_quadlet_templates`: list of `src` template paths and destination
  Quadlet filenames.
* `podman_quadlet_services`: generated systemd service names to start.

Optional lifecycle variables `auto_restart_if_failing`, `auto_update`, and
`periodic_restart` default to false. When `auto_update` is true, the service's
Quadlet must include `AutoUpdate=registry`. The shared Podman auto-update timer
is configured by the `podman` role.


# TODO explain more about security
