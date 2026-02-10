machines = {
  "node01" => {"memory" => "512", "cpu" => "1", "image" => "generic/ubuntu2004"},
  "node02" => {"memory" => "512", "cpu" => "1", "image" => "generic/ubuntu2004"},
  "node03" => {"memory" => "512", "cpu" => "1", "image" => "generic/ubuntu2004"},
  "node04" => {"memory" => "512", "cpu" => "1", "image" => "generic/ubuntu2004"}
}


Vagrant.configure("2") do |config|

  machines.each do |name, conf|
    config.vm.define "#{name}" do |machine|
      machine.vm.box = "#{conf["image"]}"
      machine.vm.hostname = "#{name}"
      machine.vm.network "public_network", bridge: "Default Switch"
      machine.vm.provider "hyperv" do |hv|
        hv.vmname = "#{name}"
        hv.memory = conf["memory"]
        hv.cpus = conf["cpu"]
      end
      machine.vm.provision "shell", path: "instalar-docker.sh"
    end
  end
end
