# -*- mode: ruby -*-
# vi: set ft=ruby :

Vagrant.configure("2") do |config|

  config.vm.box = "bento/ubuntu-26.04"
  config.vm.box_version = "202606.01.0"

  config.ssh.forward_agent = true
  config.ssh.forward_x11 = true

  config.vm.provider "virtualbox" do |vb|
    vb.memory = "4096"
    vb.cpus = 4
    vb.customize ["modifyvm", :id, "--vram", "128"]
    vb.customize ["modifyvm", :id, "--spec-ctrl", "on"]
  end


    # TODO(clang): remove the forwarded ports. THey are not relevant when using 192.168.10.x

  config.vm.define "main" do |main|
    main.vm.hostname = "vm-main"
    main.vm.network "private_network", ip: "192.168.10.6"
    main.vm.network "forwarded_port", guest: 53,   host: 53,   protocol: "tcp"  # AdGuard DNS
    main.vm.network "forwarded_port", guest: 53,   host: 53,   protocol: "udp"  # AdGuard DNS
    main.vm.network "forwarded_port", guest: 3000, host: 3000                   # AdGuard WebUI
    main.vm.network "forwarded_port", guest: 3483, host: 3483, protocol: "tcp"  # Lyrion: slimProto
    main.vm.network "forwarded_port", guest: 3483, host: 3483, protocol: "udp"  # Lyrion: slimProto
    main.vm.network "forwarded_port", guest: 443,  host: 443                    # Caddy HTTPS
    main.vm.network "forwarded_port", guest: 8123, host: 8123                   # Home Assistant WebUI
    main.vm.network "forwarded_port", guest: 8096, host: 8096                   # Jellyfin
    main.vm.network "forwarded_port", guest: 9000, host: 9000                   # Lyrion: JSON RPC CLI/API/WebUI
    main.vm.network "forwarded_port", guest: 9090, host: 9090                   # Lyrion: classic squeezebox CLI
    main.vm.disk :disk, size: "32GB", name: "share_1"
    main.vm.disk :disk, size: "32GB", name: "share_2"
    main.vm.disk :disk, size: "32GB", name: "share_3"
    main.vm.disk :disk, size: "32GB", name: "share_4"

    main.vm.provision "shell",
        inline: "/vagrant/vagrant-ansible.sh playbook_main.yml",
        privileged: false
  end

  config.vm.define "backup" do |backup|
    backup.vm.hostname = "vm-backup"
    backup.vm.network "private_network", ip: "192.168.10.5"
    backup.vm.disk :disk, size: "6GB", name: "share_1"
    backup.vm.disk :disk, size: "6GB", name: "share_2"

    backup.vm.provision "shell",
        inline: "/vagrant/vagrant-ansible.sh playbook_backup.yml",
        privileged: false
  end

  config.vm.define "podman" do |podman|
    podman.vm.hostname = "vm-podman"
    podman.vm.network "private_network", ip: "192.168.10.7"
    podman.vm.network "forwarded_port", guest: 443,  host: 443      # Caddy HTTPS
    podman.vm.network "forwarded_port", guest: 80,   host: 80       # Caddy HTTP
    podman.vm.network "forwarded_port", guest: 8096, host: 8096     # Jellyfin

    podman.vm.provision "shell",
        inline: "/vagrant/vagrant-ansible.sh playbook_podman.yml",
        privileged: false
  end
end
