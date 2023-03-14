## Freestyle Job

1. A Freestyle Job is a type of job in Jenkins that allows users to configure the job using  
   a graphical user interface (GUI).  
2. It is the most basic type of job in Jenkins and is useful for simple tasks that don't   
   require complex configuration or scripting.

## To create a new Freestyle Job in Jenkins, follow these steps:

- Click on the "New Item" link in the Jenkins dashboard.  

- Enter a name for the job and select "Freestyle project" as the job type.  
  Click on the "OK" button to create the job.  
  Configuring a Freestyle Job

- Once you have created a new Freestyle Job, you can configure it by following these steps:

  1. Click on the job name in the Jenkins dashboard to open the job configuration page.

  2. Configure the job by selecting options from the various sections of the configuration page. 

-------
### Some of the most commonly used options include:   
-------
### 1) Source Code Management:  
    
    This section allows you to configure where the job should retrieve its source code from.   
    You can choose from a variety of options, such as Git or SVN.

### 2) [Build Triggers](#2-build-triggers):   


    This section allows you to configure what should trigger the job to build. You can choose from options such as polling for changes, or triggering the build when changes are pushed to a specific branch.

### 3) Build Environment:   


    This section allows you to configure the environment in which the job should be run. You can set environment variables, choose a specific JDK version, and more.

### 4) Build:   


    This section allows you to configure the build steps for the job. You can add build steps such as running shell scripts, or running specific commands.

### 5) Post-build Actions:   


    This section allows you to configure what should happen after the build is complete. You can choose from options such as sending an email notification or archiving build artifacts.

- Once you have configured the job to your satisfaction, click on the "Save" button to save your changes.


----

## Build Triggers: 

- Build triggers are mechanisms that initiate a build process automatically whenever specific events occur.  

- These triggers can help automate software development workflows and reduce manual effort  

1. Remote Trigger:

   ```bash
   API_TOKEN="XXXXX"
   JENKINS_URL="http://13.234.29.193:8080/job/test1/"
   $ curl -X POST -u techadmin:$API_TOKEN $JENKINS_URL/job/test1/build?token=mytoken
   
   $ curl -X POST -u techadmin:$API_TOKEN $JENKINS_URL/job/test1/buildWithParameters?token=mytoken&?VAR1=10&DB_USER=omkar
   ```

1. Manual triggers: 

    - Manual triggers require a user to manually start the build process.  
    - This trigger type is useful for situations where the developer wants complete control over the build process.

1. Time-based triggers: 

    - Time-based triggers initiate the build process at specific intervals, such as daily or weekly  
    - This trigger type is useful for ensuring that code is built regularly and up-to-date.

       ``` * * * * *  ``` Trigger job after every one minute

1. Source code triggers: 

   - Source code triggers initiate the build process whenever changes are made to the source  
    code repository.   
   - This trigger type is useful for ensuring that code is automatically built and tested whenever new changes are  
     made to the codebase.

1. Dependency triggers: 

   - Dependency triggers initiate the build process whenever changes are made to the dependencies  
    of the project.   
    This trigger type is useful for ensuring that code is built and tested whenever dependencies are updated.

1. Pull request triggers: 

   - Pull request triggers initiate the build process whenever a pull request is made to the  
     code repository.   
   - This trigger type is useful for ensuring that changes to the codebase are thoroughly tested before being merged 
     into the main branch.

1. Manual approval triggers: 

   - Manual approval triggers require a user to approve the build process before it is initiated  
      This trigger type is useful for ensuring that critical builds are not initiated without proper authorization.

-----

## Running a Freestyle Job

1. To run a Freestyle Job, follow these steps:

2. Navigate to the job in the Jenkins dashboard.
3. Click on the "Build Now" button to start a build.
4. Monitor the progress of the build using the build console output.

------- 

## Advantages of a Freestyle Job

1. Easy to configure: The graphical user interface makes it easy to configure a job, even for users with limited technical knowledge.  

2. Wide range of options: There are many options available for configuring a job, which makes it possible to customize the job to your specific needs.  

3. No scripting required: Since a Freestyle Job does not require any scripting, it is a good option for simple tasks that do not require complex automation.  

--------

## Limitations of a Freestyle Job


1. Limited scalability: 
    
    Freestyle Jobs can become cumbersome to manage as the number of jobs grows. This can make it difficult to maintain consistency across multiple jobs.  

2. Limited automation:   

    Since Freestyle Jobs do not support scripting, they are not suitable for complex automation tasks. This can limit the flexibility of the job and make it difficult to manage.  


3. Limited reusability:   
    
    Since each Freestyle Job is configured individually, it can be difficult to reuse common configuration across multiple jobs.



