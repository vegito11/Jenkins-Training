## When 

* At least one of the following condition must be specified .  

* If there is more than one condition , all condition must return true for the stage 
    to be executed.  

------------------------

1. Environment

   ```groovy
    pipeline {
            agent any 
            environment {
                name1 = "vegito"
                age = "30"
            }
            stages
            {
                stage("Build")
                {
                    when{
                        environment name: "name1", value: "vegito"
                    }
                    steps {
                        echo "This is running"
                        
                    }
                }
            }
    }
   ```

2. equals , not :

   ```groovy
    stages
    {
        stage("Build")
        {
            when{
                equals expected: "vegito", actual: name1
            }
            steps {
                echo "This is running"
            }
        }
    }

    // This is running
   ```
   ```groovy
    stage("Build")
    {
        when // Run When name1 is not equal to vegito
        {
            not 
            {
                equals expected: "vegito", actual: name1
            }
        }
        steps {
            echo "This is running"
        }
    }
    // Stage "Build" skipped due to when condition
    // Finished: Success
   ```

3. expression : define groovy expression

   ```groovy
    stages
    {
        stage("Build")
        {
            when
            {
                age == "3110"
            }
            steps {
                echo "This is running"
                
            }
        }
    }

   ```

4. allOf : All true ; anyOf 

   ```groovy 
   
    when
    {
        allOf
        {
            environment name: "name1", value: "vegito"
            environment name: "age", value: "31"

        }
    }
    //----------------------
    when
    {
        anyOf
        {
            environment name: "name1", value: "vegito"
            environment name: "age", value: "31"

        }
    }
   ```
