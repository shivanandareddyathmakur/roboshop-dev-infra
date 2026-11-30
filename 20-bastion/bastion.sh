#!/bin/bash

#growing the /home volume for terraform

sudo dnf install -y cloud-utils-growpart
#sudo growpart /dev/nvme0n1 4
sudo pvresize /dev/nvme0n1p4
sudo lvextend -L +30G -r /dev/mapper/RootVG-homeVol


sudo yum install -y yum-utils
sudo yum-config-manager --add-repo https://rpm.releases.hashicorp.com/RHEL/hashicorp.repo
sudo yum -y install terraform

#without running databases seperately we are giving in bastion user data to configure all the databases

cd /home/ec2-user
git clone https://github.com/shivanandareddyathmakur/roboshop-dev-infra.git
chown ec2-user:ec2-user -R roboshop-dev-infra
cd roboshop-dev-infra/40-databases
terraform init
terraform apply -auto-approve

