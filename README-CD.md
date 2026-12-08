# Project 6 and 7 continued

## Continuous deployment project overview

## Goal of this project is automating the deployment of Docker images to an EC2 production without ssh intervention

### tools and roles of such tools
Github actions to push and build docker images and push them
github webhooks, sends a HTTP POST to the ec2 instance when deployment occurs
dockerhub, hosts and secures the built images
EC2 to run and show the instance
webhook will listen to webhook requests and accept them
bash for use of scripting

### Diagram

will be attached in screnshots
### part 1 ec2 instance & container setup

AMI: Ubuntu Server 24.04 LTS (64-bit x86)

Instance Type: t2.medium (2 vCPUs, 4 GB RAM)

Storage: 30 GB gp3 EBS root volume

Network: Static Elastic IP attached so the webhook target address remains constant across instance restarts.

ssh tcp port 22 130.108.0.0./16 restricts to only wsu

http tcp 80 0.0.0.0/0 allows public web to reach the containerized web app

custom tcp tcp  9000 github ip ranges & home ip, this will allow github to deliver webhook payloads

### docker setup on EC2

install prereqs and check updates
sudo apt-get update
sudo apt-get install -y ca-certificates curl

add dockers key and official repo
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL [https://download.docker.com/linux/ubuntu/gpg](https://download.docker.com/linux/ubuntu/gpg) -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] [https://download.docker.com/linux/ubuntu](https://download.docker.com/linux/ubuntu) \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

install docker engine

sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io

add ubuntu user

sudo usermod -aG docker ubuntu
newgrp docker

### testing container execution

docker pull ncncope123/proj7:latest
docker run -d --name ceg3120-app -p 80:80 ncncope123/proj7:latest

-it vs -d flags -it has a terminal to the containers output -d runs persistently in the background
 running docker ps confirmed it was active

### scripting container app refresh
script is located in deployment/refresh.sh

in testing it will rpelace the running container with a new container id

this script automates stopping the running container, removing it, pulling the latest from dockerhub, and launching a new detached container

### Webhook listener and  systemd service 

#### configuring the web hook listener

sudo apt-get update
sudo apt-get install -y webhook
webhook -version

hook definition file is deployment/hooks.json
this loads without any syntax errors and creates a new container

#### to configure the webhook service

sudo cp deployment/webhook.service /etc/systemd/system/webhook.service
sudo systemctl daemon-reload
sudo systemctl enable webhook
sudo systemctl start webhook
 
this will run under the ubuntu user after network.target and docker.service initialize, and will load hooks.json with logging enabled

### webhook integration and comparison

configuring the webhook

github repo settings settings, webhooks, add webhook

set the payload url to http://elasticIP:9000/hooks/redeploy-app.

content type to application/json.

shared secret matching hooks.json.

Selected individual events chose workflow runs rather than push
push fires immediately before githubs actions finish, so thats why it wasnt chosen

delivery is verified when green 200 response is seen

curl -X post is rejected, showing successful security

Trigger Event & Timing , this via github is trigger by repo / workflow events, and via dockerhub is trigger by dockerhub immediately when a new image tag finishes uploading

payload verification through github carries a sha256 signature generated with a shared secret, and through dockerhub sends a standard json post payload with callback url

choice for this deployment github was selected to allow the sha256 verification

## screenshots

![Screenshot 1](<images/Screenshot 2026-12-03 223356.png>)
![Screenshot 2](<images/Screenshot 2026-12-03 223408.png>)
![Screenshot 3](<images/Screenshot 2026-12-03 224059.png>)
![Screenshot 4](<images/Screenshot 2026-12-04 110510.png>)

