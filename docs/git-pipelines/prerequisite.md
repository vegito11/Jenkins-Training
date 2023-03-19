# Docker Image Build Pipeline :

### 1. Install sshagent plugin  


![Adding Public Key to github](../../images/git-pipeline/ssh-agent-plugin.png?raw=true)


---

### 2. Configure Github SSH Key (you can run this on any machine).  

1. Create SSh Key

```bash

# 1) Install if not already available
$ sudo apt-get install openssh-server -y

# 2) Create new SSH Key - by default it will create at ~/.ssh/id_rsa 
$ ssh-keygen -t rsa -b 4096 -C "myworker_gitkey"
  > Generating public/private rsa key pair.
  > Enter file in which to save the key (/home/ubuntu/.ssh/id_rsa): /home/ubuntu/.ssh/id_git
 ....
 ....
```



2. Go to Gihub > Settings > SSH and GPG Keys > New SSH Keys

    ![Adding Public Key to github](../../images/git-pipeline/0.1_git_public_key.png?raw=true)

```bash
# 3) Copy the public key in the Github 
$ cat /home/ubuntu/.ssh/id_git.pub

# 4) Check if Github connection is working
$ ssh -i ~/.ssh/id_git -T git@github.com

```

3. Now Create new Credentials in Jenkins  
    1) Manage Jenkins > Manage Credentials > Global > Add New Credentils 
    2) Select SSH with Username and Password
    3) Copy your private Key  


    ![Store Private SSH Key in Jenkins Cred](../../images/git-pipeline/0.2_jenkins_secret.png?raw=true)

	```bash
	## !! Make sure you did not share/store/post it on any public form
	$ cat /home/ubuntu/.ssh/id_git
	```
-------------

### 3. Install and Configure Docker


```bash
sudo apt-get remove docker docker-engine docker.io containerd runc -y

sudo apt-get update
sudo apt-get install ca-certificates curl gnupg lsb-release -y
sudo mkdir -m 0755 -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt-get update -y

sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y

```

