## To build a Jenkins job with a webhook, you need to do the following steps:

1. In your Jenkins job, navigate to "Configure" and scroll down to the "Build Triggers" section.  

     ![Build Trigger](../../images/git-pipeline/02_trigger.png)

2. Next, create a webhook in your source control management (SCM) system (e.g., GitHub) that points to the URL of  
   your Jenkins job.

   ```bash
   http://JENKINS_URL/github-webhook/
   http://65.0.131.78:8080/github-webhook/
   ```

3. Whenever the webhook is triggered (e.g., when a push event occurs in the repository), the webhook will send a   
   POST request to the Jenkins job URL with the token as a query parameter.    

     ![Webhook](../../images/git-pipeline/03_webhook.png)

------

- In your Jenkins job, you can use the `Generic Webhook Trigger` plugin to parse the webhook payload and extract   
   information such as the branch name or commit ID.

```groovy
def payload = readJSON text: "${params.webhookPayload}"
def branchName = payload.ref.split('/').last()
```