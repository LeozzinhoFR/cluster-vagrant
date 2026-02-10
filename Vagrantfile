machines = {
  "node01" => {"memory" => "512", "cpu" => "1", "ip" => "100", "image" => "generic/ubuntu2004"},
  "node02" => {"memory" => "512", "cpu" => "1", "ip" => "101", "image" => "generic/ubuntu2004"},
  "node03" => {"memory" => "512", "cpu" => "1", "ip" => "102", "image" => "generic/ubuntu2004"},
  "node04" => {"memory" => "512", "cpu" => "1", "ip" => "103", "image" => "generic/ubuntu2004"}
}


Vagrant.configure("2") do |config|

  config.vm.synced_folder ".", "/vagrant", type: "smb"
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

      if "#{name}" == "node01"
        machine.vm.provision "shell", path: "master.sh" #como o node01 vai subir primeiro, ele vai gerar o token e preencher o arquivo worker.sh
      else
        machine.vm.provision "shell", path: "worker.sh"
      end
    end
  end
end
