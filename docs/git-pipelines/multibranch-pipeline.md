## Multibranch Pipeline

- A Multibranch Pipeline is a Jenkins job type that automatically discovers, manages, and builds branches of a project in source control repository.  

- It allows developers to define their pipeline as code and Jenkins will automatically build, test and deploy each branch in their repository.  

- With a Multibranch Pipeline, developers can work on different features, bugs, or hotfixes in their own branches, and Jenkins will  
  automatically build, test, and deploy those branches.   

- This approach helps to ensure that code changes do not break the build or cause other problems in production.

- Multibranch Pipelines are created using a Jenkinsfile, which defines the pipeline steps and logic for each branch.  

- The Jenkinsfile is committed to the source control repository, and Jenkins automatically discovers and builds the branches  
   based on the configuration defined in the Jenkinsfile.

- The Multibranch Pipeline job type is particularly useful for projects with multiple branches and frequent changes, as it helps  
  automate the testing and deployment process and allows developers to focus on writing code rather than managing build jobs.

---------

### Steps

1. Install the plugin `Multibranch Scan Webhook Trigger` on Jenkins

2. Go to github and create Fine-grained personal access tokens with following permisssion.  

    `Settings > Developer settings >  Personal access tokens`
    
    ```
    Metadata      : Access: Read-only
    Pull requests : Access: Read and write
    Webhooks      : Access: Read and write
    ```
    ![Github Access Token](../../images/git-pipeline/20_access_token.png?raw=true)

3. Create Jenkins Credentials of type Username and Password, where username is github Username and password in access token created in above step.

    ![Jenkins Cred with UserToken](../../images/git-pipeline/21_jenkins_creds.png?raw=true)

4. Create a new Multibranch Pipeline Job with below configuration.  

    1. Branch Sources : Github

       ![Jenkins Cread with UserToken](../../images/git-pipeline/22_github_source.png?raw=true)

    2. Branch Behaviour
       
       ![Branch Behaviour](../../images/git-pipeline/23_branch_behaviour.png?raw=true)
    
    3. Now filter branches with Name Pattern

       ![Filter Branch](../../images/git-pipeline/24_filter_branch.png?raw=true)
    
    4. Select Scan By Webhook option 

       ![Scan by Webhook   ](../../images/git-pipeline/25_webhook_token.png?raw=true)

5. Add a webhook in Github Repo
    
   ```bash
   JENKINS_URL/multibranch-webhook-trigger/invoke?token=[Trigger token]   

   http://65.0.131.78:8080/multibranch-webhook-trigger/invoke?token=mytoken123
    ```

    ![Add Webhook to Git Repo](../../images/git-pipeline/26_webhook.png?raw=true)