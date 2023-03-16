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
            stage('Example') 
            {
                input 
                {
                    message "Please specify environment"
                    ok "Yes, we should."
                    submitter "techadmin,bob" // do not leave space , bob
                    parameters 
                }
                steps {
                    echo "Hello, ${HOME}, nice to meet you."
                }
            }
        }
    }

   ```
----

