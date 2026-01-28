Vagrant.configure("2") do |config|

    #-------------HOST VM (BASTION) CONFIGURATION-------------#
    config.vm.define "host-vm" do |host|
        host.vm.box = "ubuntu/bionic64"
        host.vm.hostname = "host-vm"
        
    #----------------private network----------------#
        host.vm.network "private_network", ip: "192.168.56.21"
        
   #----------------provisioning----------------#
        host.vm.provision "shell", path: "scripts/host_provision.sh"
    end     

    #-------------NODE VM SETUP-------------#
    config.vm.define "node-vm" do |node|
        node.vm.box = "ubuntu/bionic64"
        node.vm.hostname = "node-vm"
        
    #----------------private network----------------#
        node.vm.network "private_network", ip: "192.168.56.22"

    #----------------provisioning----------------#

        node.vm.provision "shell", path: "scripts/node_provision.sh"
    end


end