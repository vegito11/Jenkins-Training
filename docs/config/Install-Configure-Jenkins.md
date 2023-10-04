## Jenkins Installtion: [Jenkins Doc Link](https://www.jenkins.io/doc/book/installing/)
	
1. Create two servers one for jenkins master and one for jenkins worker
   
   Make sure you have update the CIDR block, IPs, SSH Key pair according to your need [terraform.auto.tfvars](../../infra-code/terraform.auto.tfvars) .


   ```bash
   cd infra-code
   terraform init
   terraform plan
   terraform apply
   ```
   ```bash
   ssh -i ~/Downloads/testing.pem ubuntu@JENKINS_IP
   ```

1. Install Java	

     ```bash
     sudo apt update -y
     sudo apt install openjdk-11-jre -y
     java -version
     ```

--------------

2. Install Jenkins

   ```bash
   # Add Jenkins repository key
   curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key | sudo tee \
   /usr/share/keyrings/jenkins-keyring.asc > /dev/null

   # Add Jenkins repository to sources list
   echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] \
   https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
   /etc/apt/sources.list.d/jenkins.list > /dev/null

   # Update package index again to include Jenkins repository
   sudo apt update
   sudo apt install -y jenkins

   # Start and Enable Jenkins service
   sudo systemctl start jenkins
   sudo systemctl enable jenkins

   # Print Jenkins initial admin password (you'll need this to set up Jenkins)
   echo "Jenkins initial admin password:"
   echo "sudo cat /var/lib/jenkins/secrets/initialAdminPassword"
   ```

-------------

3. Configure Github SSH Key (you can run this on any machine).  

   1. Create SSh Key

      ```bash
      
      # 1) Install if not already available
      sudo apt-get install openssh-server -y
      
      # 2) Create new SSH Key - by default it will create at ~/.ssh/id_rsa 
      ssh-keygen -t rsa -b 4096 -C "myworker_gitkey"
        > Generating public/private rsa key pair.
        > Enter file in which to save the key (/home/ubuntu/.ssh/id_rsa): /home/      ubuntu/.ssh/id_git
       ....
       ....
      ```



    2. Go to Gihub > Settings > SSH and GPG Keys > New SSH Keys

       ![Adding Public Key to github](../../images/git-pipeline/0.1_git_public_key.png?raw=true)

       ```bash
       # 3) Copy the public key in the Github 
       cat /home/ubuntu/.ssh/id_git.pub
       
       # 4) Check if Github connection is working
       ssh -i ~/.ssh/id_git -T git@github.com
       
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

4. UnInstall Jenkins 

     ```bash
     sudo apt-get remove jenkins -y
     # $ sudo apt-get purge --auto-remove jenkins -y
     sudo apt-get purge jenkins -y
     
     ## !!! Remove with caution
     rm -rf /var/lib/jenkins
     ```

