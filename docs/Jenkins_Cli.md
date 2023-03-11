## Jenkins CLI

1. Jenkins CLI is a command-line tool that allows you to interact with Jenkins from a terminal or  
   command prompt.   

2. It can be used to automate tasks or perform operations that are not available through the Jenkins UI.

------------------

## Here are the basic steps to use Jenkins CLI:

1. Download the Jenkins CLI jar file from the Jenkins server.   
   You can find the download link by visiting the /cli URL of your Jenkins server. For example, http://<jenkins_url>/cli/.

2. Open a terminal or command prompt and navigate to the directory where you saved the Jenkins CLI jar file.

3. To test the connection, run the following command: 

   ```bash
   $ java -jar jenkins-cli.jar -s http://<jenkins_url>/ version
   ```

> To run a CLI command, use the following syntax: 

```bash
$ java -jar jenkins-cli.jar -s http://<jenkins_url>/ <command> <options>
```

-------------

## Now, let's take a look at some commonly used CLI scripts:

### 1. Job Management


- list-jobs: This command can be used to list all the jobs configured in Jenkins.

   ```bash
    $ java -jar jenkins-cli.jar -s http://$JENKINS_URL/ list-jobs
   ```

- get-job: This command can be used to retrieve the configuration XML for a Jenkins job.   

   ```bash
    $ java -jar jenkins-cli.jar -s http://$JENKINS_URL/ get-job <job_name>
   ```

- create-job: This command can be used to create a new Jenkins job using a configuration file.

   ```xml #
   # config.xml
      <?xml version='1.1' encoding='UTF-8'?>
      <flow-definition plugin="workflow-job@2.40">
      <actions/>
      <description></description>
      <keepDependencies>false</keepDependencies>
      <properties>
         <org.jenkinsci.plugins.pipeline.modeldefinition.config.ModelDefinitionBuildDiscarderProperty>
            <strategy class="hudson.tasks.LogRotator">
            <daysToKeep>3</daysToKeep>
            <numToKeep>7</numToKeep>
            <artifactDaysToKeep>-1</artifactDaysToKeep>
            <artifactNumToKeep>-1</artifactNumToKeep>
            </strategy>
         </org.jenkinsci.plugins.pipeline.modeldefinition.config.ModelDefinitionBuildDiscarderProperty>
         <org.jenkinsci.plugins.workflow.job.properties.PipelineTriggersJobProperty>
            <triggers>
            <com.cloudbees.hudson.plugins.folder.computed.PeriodicFolderTrigger>
               <spec>* * * * *</spec>
               <interval>300000</interval>
               <quietPeriod>0</quietPeriod>
            </com.cloudbees.hudson.plugins.folder.computed.PeriodicFolderTrigger>
            </triggers>
         </org.jenkinsci.plugins.workflow.job.properties.PipelineTriggersJobProperty>
      </properties>
      <definition class="org.jenkinsci.plugins.workflow.cps.CpsFlowDefinition" plugin="workflow-cps@2.82">
         <script>pipeline {
      agent any
      environment {
         name1 = &quot;vegito&quot;
         name2 = &quot;Hunt&quot;
      }
      stages {
         stage(&quot;Build&quot;) {
            steps {
            echo &quot;name 1 ${name1}&quot;
            echo &quot;name 2 ${name2}&quot;
            }
         }
         stage(&quot;test&quot;) {      
            steps {
            echo &quot;name 1 ${name1}&quot;
            echo &quot;name 2 ${name2}&quot;
            }
         }
      }
      }</script>
         <sandbox>false</sandbox>
      </definition>
      <triggers/>
      </flow-definition>

   ```

   ```bash
    $ java -jar jenkins-cli.jar -s http://$JENKINS_URL/ create-job <job_name> <config.xml
   ```

- build: This command can be used to trigger a Jenkins build from the command line. 
   
    ```bash
     $ export JENKINS_URL=192.168.1.100:8080
     $ java -jar jenkins-cli.jar -s http://$JENKINS_URL/ build <job_name>
    ```


- delete-job: This command can be used to delete a Jenkins job.

   ```bash
    $ java -jar jenkins-cli.jar -s http://$JENKINS_URL/ delete-job <job_name>
   ```

----

### 2. Node Management

- List all nodes:   

   ``` java -jar jenkins-cli.jar -s http://localhost:8080/ list-nodes ```

- Create a new node:   

   ``` java -jar jenkins-cli.jar -s http://localhost:8080/ create-node my-new-node < config.xml ```

- Update a node:   

   ``` java -jar jenkins-cli.jar -s http://localhost:8080/ update-node my-node < config.xml ```

- Delete a node:   

   ``` java -jar jenkins-cli.jar -s http://localhost:8080/ delete-node my-node ```

----

### 3. Plugin Management  

- List all installed plugins:   

   ``` java -jar jenkins-cli.jar -s http://localhost:8080/ list-plugins ```
- Install a plugin from the update center:   

   ``` java -jar jenkins-cli.jar -s http://localhost:8080/ install-plugin my-plugin ```
- Uninstall a plugin:   

   ``` java -jar jenkins-cli.jar -s http://localhost:8080/ uninstall-plugin my-plugin ```
- Check for plugin updates:   

   ``` java -jar jenkins-cli.jar -s http://localhost:8080/ list-changes -t plugin-update ```

----

### 4. User Management  

- List all users:   

   ``` java -jar jenkins-cli.jar -s http://localhost:8080/ list-users ```

- Create a new user:   

   
   ```xml
   # config.xml
   <user>
      <fullName>John Doe</fullName>
      <email>john.doe@example.com</email>
      <password>my-password</password>
   </user>

   ```

   ``` java -jar jenkins-cli.jar -s http://localhost:8080/ create-user my-username < config.xml ```

- Update a user:   

   ``` java -jar jenkins-cli.jar -s http://localhost:8080/ update-user my-username < config.xml ```

- Delete a user:   

   ``` java -jar jenkins-cli.jar -s http://localhost:8080/ delete-user my-username ```

----

### 5. View Management  

- List all views:   

   ``` java -jar jenkins-cli.jar -s http://localhost:8080/ list-views ```

- Create a new view:   

   ``` java -jar jenkins-cli.jar -s http://localhost:8080/ create-view my-view < config.xml ```

- Update a view:   

   ``` java -jar jenkins-cli.jar -s http://localhost:8080/ update-view my-view < config.xml ```

- Delete a view:   

   ``` java -jar jenkins-cli.jar -s http://localhost:8080/ delete-view my-view ```
  
    

----  


### Build Queue Management


1. List all builds waiting in the build queue:  

    ``` $ java -jar jenkins-cli.jar -s http://localhost:8080/ list-queue ```  

2. Cancel a specific build waiting in the build queue, specified by the queue number:  

    ``` $ java -jar jenkins-cli.jar -s http://localhost:8080/ cancel-queue <queue-number> ```  

3. Clear the entire build queue in Jenkins, canceling all pending builds:
    
    ``` $ java -jar jenkins-cli.jar -s http://localhost:8080/ clear-queue ```   


4. Set a parameter value for a build waiting in the queue, specified by the queue number:  
   
   ``` 
   $ java -jar jenkins-cli.jar -s http://localhost:8080/ queue-item <queue-number> <parameter-name> <parameter-value>
    ```
 
5. Start a new build of the specified job immediately, bypassing the build queue:  
    
    ``` $ java -jar jenkins-cli.jar -s http://localhost:8080/ build <job-name> ```  

6. Start a new build of the specified job with the specified build parameters immediately, bypassing   
   the build queue:

   ```bash 
   $ java -jar jenkins-cli.jar -s http://localhost:8080/ build <job-name> -p   <parameter-name>=<parameter-value>
    ```

--- 

### Other


- safe-restart: This command can be used to safely restart Jenkins.

   ```bash
    $ java -jar jenkins-cli.jar -s http://$JENKINS_URL/ safe-restart
   ```

-  safe-shutdown: This command can be used to safely shutdown Jenkins.

   ```bash
    $ java -jar jenkins-cli.jar -s http://$JENKINS_URL/ safe-shutdown
   ```

----

>  You can view the full list of CLI commands by running the following command:  
   ``` java -jar jenkins-cli.jar -s http://$JENKINS_URL/ help. ```

