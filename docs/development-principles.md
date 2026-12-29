Development Principles
======================


General
-------

* Try to do only one thing at once. This should also be reflected in single logical changes per commit.
* Prefer simple, readable solutions over unnecessary abstraction.
* Keep credentials and other sensitive values out of source files and documentation.
  Use the existing Ansible Vault workflow for secrets.


Style
-----

* All files should use Linux line endings.


Git
---

* Use a short, descriptive commit subject that explains the change. Keep each commit focused on one logical purpose.


Ansible
-------

* The highest goal when adding Ansible functionality is to achieve idempotency.
* File and directory permissions should only be added in general roles (e.g. backup).
  This can be implemented by using: `mode: "u+rw,g+r"`.
  Specific roles (e.g. a docker service) are allowed to enforce specific permissions: `mode: "750"`.
  This helps to achieve idempotency.
* Handlers should always be named as `snake_case`.
