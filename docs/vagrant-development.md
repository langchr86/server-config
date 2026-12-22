Development by using Vagrant
============================

The whole setup can be emulated by using virtual machines managed by [Vagrant](https://www.vagrantup.com/).
This allows easy testing and development in fully disposable VMs.
The setup is optimized for the usage with [VirtualBox](https://www.virtualbox.org/).

Some of the usual commands are as follows:

~~~~~~
vagrant up              # create all VMs
vagrant up main         # create only the `main` VM specified in the `Vagrantfile`
vagrant provision main
vagrant up podman       # create the isolated rootless Podman prototype VM
vagrant provision podman
~~~~~~

See the [Vagrantfile](/Vagrantfile) for more information.

To access the web services use: [dashboard.localhost](https://dashboard.localhost/).
You need to accept the security risk because of the self-signed certificate.

The Podman prototype runs Jellyfin at [http://localhost:8097](http://localhost:8097).
