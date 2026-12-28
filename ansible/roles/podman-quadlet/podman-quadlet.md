Rootless Podman Quadlets
========================

`podman-quadlet` depends on the `podman` role, which installs and configures
rootless Podman before Quadlet files are templated. It then reloads the user's
systemd manager and starts the requested user services.

Required variables:

* `podman_user`: existing account running the containers.
* `podman_quadlet_templates`: list of `src` template paths and destination
  Quadlet filenames.
* `podman_quadlet_services`: generated systemd service names to start.

Optional lifecycle variables `auto_restart_if_failing`, `auto_update`, and
`periodic_restart` default to false. When `auto_update` is true, the service's
Quadlet must include `AutoUpdate=registry`. The shared Podman auto-update timer
is installed by the `podman` role.


# TODO explain more about security
