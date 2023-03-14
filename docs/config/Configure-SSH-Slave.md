### 1) Create SSH Key to connect to Worker (Jenkins Master/ any machine) 


1. On the Jenkins master, generate an SSH key pair using the ssh-keygen command.  

2. This will create a public key and a private key.   
   The public key will be used to authenticate the Jenkins master with the Jenkins slave.  
   ```bash
   $ ssh-keygen -t rsa -b 4096 -C "slave_key"
   ```

3. Copy the public key to the **slave** [node](#4-on-slave-node-terminal).  

   - Copy the public key generated in step 2 to the slave node using the ssh-copy-id command.  
   - Or copy it to */home/slave1/.ssh/authorized_keys* file  .  

----

### 2) Store SSH credentials in Jenkins (Jenkins UI)  

1. Manage Jenkins > Manage Credentials > Global > Add New Credentials.  


2. Select SSH with Username and Password.  

   ![Create SSh with username and password ](../../images/slave/20_creds.png?raw=true)  

3. Copy your private Key.  

   ![Adding Private Key to Credentials](../../images/slave/21_creds.png?raw=true)  

----


### 3) Networking 

1. **Workers** 22 port should be accessible from **Jenkins Master**

-----  

### 4) On Slave Node Terminal  

     
1. Install the OpenSSH server on the slave node.  

2. Create a user for the Jenkins slave:   

   - You can create a dedicated user on the slave node for running the Jenkins slave.     

   -  This user should have permission to run the necessary commands and access the required resources.
     

-----

### 5) Configure the SSH Agent (Jenkins UI)

1. On the Jenkins master, go to "Manage Jenkins" > "Manage Nodes and Clouds" > "New Node".  

2. Enter a name for the new node and select "Permanent Agent". Click "OK".  

3. Enter the node configuration details, such as the remote root directory, number of executors, labels, and other options.  

4. For the launch method, select "Launch agent via SSH ".  

     ![Select the SSH key creds ](../../images/slave/22_creds.png?raw=true)  

-----  
