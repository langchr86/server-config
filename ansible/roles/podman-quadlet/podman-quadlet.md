Rootless Podman Quadlets
========================

`podman-quadlet` installs Podman and its rootless prerequisites for an existing
service account, configures subordinate IDs and lingering, templates the
Quadlet files supplied by a service role, then reloads and starts the requested
user services.

Required variables:

* `podman_user`: existing account running the containers.
* `podman_quadlet_templates`: list of `src` template paths and destination
  Quadlet filenames.
* `podman_quadlet_services`: generated systemd service names to start.

Optional lifecycle variables `auto_restart_if_failing`, `auto_update`, and
`periodic_restart` default to false. When `auto_update` is true, the service's
Quadlet must include `AutoUpdate=registry`; this opts only that container into
the shared rootless Podman auto-update timer.


# TODO explain more about security
