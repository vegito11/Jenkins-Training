## Input

- The stage will pause after any options have been applied and before entering the stages  
  agent or evaulating its when condition .  

- If the Input is approved, The stage will then continue.  

- Any paramaters provided as part of the input submission will be available in the environment   
  for the rest of the stage.

   ```groovy
    pipeline 
    {
        agent any
        stages 
        {
            stage('Build Image') 
            {
                steps {
                    echo "Building image for production"
                }
            }

            stage('Deploy Production') 
            {
                input 
                {
                    id "app1_id"
                    message "Should we go ahead with prod deployment"
                    ok "Yes, we should."
                    submitter "techadmin,bob" // do not leave space , bob
                }
                steps {
                    echo "Deploying on production"
                }
            }

            stage('Send Notification to users') 
            {
                steps {
                    echo "App1 has been deployed on production"
                }
            }
        }
    }

   ```

   - ![Stopping at input](../../images/approve-examples//01_approve.png?raw=true)
   - ![Click on Approve](../../images/approve-examples//02_approve.png?raw=true)
   - ![Job Running](../../images/approve-examples//03_pipeline.png?raw=true)

----

- We an add the timer if we want user to give input within time else job will be abort automatically.


   ```groovy
    pipeline 
    {
        agent any
        stages 
        {
            stage('Build Image') 
            {
                steps {
                    echo "Building image for production"
                }
            }

            stage('Deploy Production') 
            {
                options{
                    timeout(time: 10, unit: "SECONDS")
                }
                input 
                {
                    id "app1_id"
                    message "Should we go ahead with prod deployment"
                    ok "Yes, we should."
                    submitter "techadmin,bob" // do not leave space , bob
                }
                steps {
                    echo "Deploying on production"
                }
            }

            stage('Send Notification to users') 
            {
                steps {
                    echo "App1 has been deployed on production"
                }
            }
        }
    }

   ```  
   
   - ![Abort](../../images/approve-examples//05_abort.png?raw=true)
   

   - With input paramaters : We can give input values 

   ```groovy
   pipeline 
    {
        agent any
        stages 
        {
            stage('Build Image') 
            {
                steps {
                    echo "Building image for production"
                }
            }

            stage('Deploy Production') 
            {
                input 
                {
                    id "app1_id"
                    message "Should we go ahead with prod deployment"
                    ok "Yes, we should."
                    submitter "techadmin,bob" // do not leave space , bob
                    parameters 
                   {
                    string(name: 'env', defaultValue: 'Prod', description: 'Env to Build')
                    booleanParam(name: "gender", defaultValue: true, description: '')
                    choice(choices: 'EAST-1\nWEST-1', description: "", name: "Region")
                    text(name: "mytext", description: '', defaultValue: 'MyText')
                    //password(name: "mypass" , description: '', defaultValue: '@123')
                    //file(name: "myFile" , description: '')
                    //credentials(name: "mycred" , description: 'aws_cred', required: true)

                   }
                }
                steps {
                    echo "Deploying on production in region $Region  - $mytext"
                }
            }

            stage('Send Notification to users') 
            {
                steps {
                    echo "We cannot access input paramater in this stage"
                    echo "App1 has been deployed on production"
                }
            }
        }
    }
   ```

