# Vagrantfile
Vagrant.configure("2") do |config|
  # --- Configuration Variables ---
  vm_name = "AdGuardHome-Ubuntu24"

  # --- Box Configuration ---
  config.vm.box = "bento/ubuntu-24.04"
  config.vm.hostname = vm_name

  # --- Network Configuration ---
  # Eth0: NAT (Default)
  # Eth1: Host-Only (Static IP)
  config.vm.network "private_network", ip: "192.168.26.254"

  # --- Provider Configuration ---
  config.vm.provider "virtualbox" do |vb|
    vb.memory = "1024"
    vb.cpus = 1
    vb.name = vm_name
  end

  # --- Provisioning (Installs AdGuard) ---
  config.vm.provision "shell", path: "bootstrap.sh"

  # --- Trigger: Update SSH Config (Windows Host) ---
  # This runs your PowerShell script automatically after 'vagrant up' or 'vagrant reload'
  config.trigger.after [:up, :reload] do |trigger|
    trigger.name = "Update SSH Config"
    trigger.info = "Updating Host SSH config for VS Code/Terminal access..."
    trigger.run = { inline: "powershell.exe -ExecutionPolicy Bypass -File ./update_ssh_config.ps1" }
  end
end