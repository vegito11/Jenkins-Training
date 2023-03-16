## CICD

Continuous Integration (CI) and Continuous Delivery (CD) are two essential practices in software   
development that help teams to deliver high-quality software applications more quickly and efficiently.

---------------------------------

## CI

1. Continuous Integration (CI) is the practice of automating the process of building and testing   
   code changes every time developers commit changes to a shared repository.   

2. The purpose of CI is to catch errors and issues as early as possible in the development cycle,   
   so that they can be fixed quickly and easily. 

3. CI ensures that the latest code changes are integrated and tested continuously, reducing the risk   
   of conflicts and problems later in the development cycle.

---------------------------------
## CD

1. Continuous Delivery (CD) is the practice of automating the deployment of code changes to   
   production environments, with minimal manual intervention.  

2. CD ensures that the code changes are built, tested, and deployed automatically,  
   reducing the time and effort required to release new software versions.   

3. CD helps teams to deliver new features and  updates to their users quickly and regularly,  
   without sacrificing quality or stability.

---------------------------------

## Jenkins

1. Jenkins is an open-source automation tool that provides a platform for continuous integration (CI) and 
   continuous delivery (CD) of software projects.  

2. It is widely used in the software development industry to automate the building, testing,  
   and deployment of software applications.

3. Jenkins allows developers to automate the repetitive tasks involved in the software development process,   
   such as building and testing code, running unit tests, deploying applications, and generating reports.   

4. It supports a wide range of programming languages, tools, and frameworks, making it a popular choice   
   for organizations that use multiple technologies.

---------------------------------


### Content

1. [Intro to Jenkins](./docs/config/Install-Configure-Jenkins.md)  

2. [Configure Master Setting](./docs/config/Configure-Master.md)  

3. [Job types](./docs/jobs/Job-Type.md)  
    
    - [FreeStyle Job](./docs/jobs/FreeStyle-Jobs.md)  

4. [Pipelines Types](./docs/jobs/Pipelines.md)  
   
   - [Declarative Pipeline](./docs/jobs/Pipelines.md#1-declarative-pipeline)
   - [Scripted Pipeline](./docs/jobs/Pipelines.md#2-scripted-pipeline)  

5. [Jenkins Slave Types](./docs/config/Jenkins-Slave.md)  

   - [Add slave using Jnlp](./docs/config/Configure-Jnlp.md)  
   - [Add slave using SSH](./docs/config/Configure-SSH-Slave.md)  

6. [Declarative Examples](.docs/declarative-examples)  

   - [agent](./docs/declarative-examples/agent.md)  
   - [environment](./docs/declarative-examples/environment.md)  
   - [failfast](./docs/declarative-examples/failfast.md)  
   - [parallel](./docs/declarative-examples/parallel.md)  
   - [retry](./docs/declarative-examples/retry.md)  
   - [script](./docs/declarative-examples/script.md)  
   - [tools](./docs/declarative-examples/tools.md)  
   - [when](./docs/declarative-examples/when.md)  
   - [input , approve](./docs/declarative-examples/input.md)  

9. [Jenkins CLI](./docs/script-cli/Jenkins_Cli.md)  

10. [Jenkins Script Console](./docs/script-cli/Script_Console.md)  


### References :

1. [Steps](https://jenkins.io/doc/pipeline/steps/workflow-basic-steps)
2. [Syntax](https://www.jenkins.io/doc/book/pipeline/syntax/)
