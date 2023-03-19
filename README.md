<details>
<summary> CICD Theory  </summary>  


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

</details>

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
   - [Docker Slave](./docs/config/docker-agent.md)  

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
   - [Post ](./docs/declarative-examples/post.md)  
   - [Options ](./docs/declarative-examples/options.md)  
   - <details>
      <summary><a href="./docs/declarative-examples/parameters.md">Parameters</a></summary>  

      - [string](./docs/declarative-examples/parameters.md#string)  
      - [text](./docs/declarative-examples/parameters.md#text)
      - [boolean](./docs/declarative-examples/parameters.md#boolean)
      - [choice](./docs/declarative-examples/parameters.md#choice)
      - [password](./docs/declarative-examples/parameters.md#password)
      - [file](./docs/declarative-examples/parameters.md#file)
      - [run](./docs/declarative-examples/parameters.md#run)
      - [stringArray](./docs/declarative-examples/parameters.md#stringArray)
      - [passwordArray](./docs/declarative-examples/parameters.md#passwordArray)
      - [booleanArray](./docs/declarative-examples/parameters.md#booleanArray)
      - [choiceArray ](./docs/declarative-examples/parameters.md#choiceArray)
   </details>  

   - [Triggers ](./docs/declarative-examples/triggers.md)  

7. [Scripted Pipeline Examples](.docs/scripted-examples)  

   - [node](./docs/scripted-examples/node.md)  
   - [environment](./docs/scripted-examples/environment.md)  
   - [failfast Trick ](./docs/scripted-examples/failfast.md)  
   - [parallel](./docs/scripted-examples/parallel.md)  
   - [retry](./docs/scripted-examples/retry.md)  
   - [tools](./docs/scripted-examples/tools.md)  
   - [input , approve](./docs/scripted-examples/input.md)  
   - [Post ](./docs/scripted-examples/post.md)  
   - [Properties ](./docs/scripted-examples/properties.md)  
   - <details>
      <summary><a href="./docs/scripted-examples/parameters.md">Parameters </a> </summary>  

      - [string](./docs/scripted-examples/parameters.md#string)
      - [text](./docs/scripted-examples/parameters.md#text)
      - [boolean](./docs/scripted-examples/parameters.md#boolean)
      - [choice](./docs/scripted-examples/parameters.md#choice)
      - [password](./docs/scripted-examples/parameters.md#password)
      - [file](./docs/scripted-examples/parameters.md#file)
      - [run](./docs/scripted-examples/parameters.md#run)
      - [stringArray](./docs/scripted-examples/parameters.md#stringArray)
      - [passwordArray](./docs/scripted-examples/parameters.md#passwordArray)
      - [booleanArray](./docs/scripted-examples/parameters.md#booleanArray)
      - [choiceArray ](./docs/scripted-examples/parameters.md#choiceArray)
   </details>

   - [Triggers ](./docs/declarative-examples/triggers.md)  

8. [Credentials](./docs//credentials/)
   
   - [withCredentials](./docs//credentials/withCredentials.md)
   - [AwsCredentials](./docs//credentials/AwsCredentials.md)

9. [Git Pipelines/ Multibranch Pipelines](./docs/git-pipelines/)

   - [Docker Image Build Pipelines](./docs/git-pipelines/image-build.md)
   - [Jenkinsfile SCM](./docs/git-pipelines/scm-pipeline.md)
   - [Webhook Trigger](./docs/git-pipelines/webhook-trigger.md)
   - [MultiBranch Pipeline](./docs/git-pipelines/multibranch-pipeline.md)

10. [Jenkins CLI](./docs/script-cli/Jenkins_Cli.md)  

11. [Jenkins Script Console](./docs/script-cli/Script_Console.md)  

12. Additional Plugin


### References :

1. [Steps](https://jenkins.io/doc/pipeline/steps/workflow-basic-steps)
2. [Syntax](https://www.jenkins.io/doc/book/pipeline/syntax/)
