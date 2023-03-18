## Options

- The options block in a Declarative Pipeline allows you to set various options for the entire pipeline.   

* Pipeline provides a number of these options, such as buildDiscarder, but they may also be provided  
  by plugins, such as timestamps.

* Allowed Only once, inside the pipeline block.

---

### Here are some commonly used options with examples:


1. buildDiscarder: Specifies the strategy for discarding old builds. 


   ```groovy
    options {
        buildDiscarder(logRotator(numToKeepStr: '5'))
    }
   ```

1. skipStagesAfterUnstable: Skips all subsequent stages after the first stage that fails with the status UNSTABLE. 


   ```groovy
    options {
        skipStagesAfterUnstable()
    }
   ```

1. timestamps: Adds timestamps to the console output. 


   ```groovy
    options {
        timestamps()
    }
   ```

1. retry: Sets the retry behavior for the entire pipeline or individual stages. 


   ```groovy
    options {
        retry(3)
    }
   ```

1. timeout: Sets the timeout for the entire pipeline or individual stages. 


   ```groovy
    options {
        timeout(time: 10, unit: 'MINUTES')
    }
   ```

1. disableConcurrentBuilds: Disables concurrent builds for the job. 


   ```groovy
    options {
        disableConcurrentBuilds()
    }
   ```

1. disableResume: Disables resuming of builds after a Jenkins restart. 


   ```groovy
    options {
        disableResume()
    }
   ```

1. script: Runs the entire pipeline in a Groovy script block. 


   ```groovy
    options {
        script()
    }
   ```

1. checkoutToSubdirectory: Checks out the code into a subdirectory of the workspace. 


   ```groovy
    options {
        checkoutToSubdirectory('subdir')
    }
   ```

1. copyArtifactPermission: Sets the permissions for copying artifacts. 


   ```groovy
    options {
        copyArtifactPermission('copy,artifact')
    }
   ```

1. parameters: Specifies the parameters for the job. 


   ```groovy
   options {
        parameters([
            string(name: 'PARAM1', defaultValue: '', description: 'Parameter 1'),
            booleanParam(name: 'PARAM2', defaultValue: true, description: 'Parameter 2')
        ])
    }
   ```

1. preserveStashes: Preserves stashes across pipeline restarts. 


   ```groovy
    options {
        preserveStashes()
    }
   ```

1. quietPeriod: Sets the quiet period for the job. 


   ```groovy
    options {
        quietPeriod(5)
    }
   ```

1. readOnly: Marks the job as read-only. 


   ```groovy
    options {
        readOnly()
    }
   ```

1. skipDefaultCheckout: Skips the default SCM checkout. 


   ```groovy
    options {
        skipDefaultCheckout()
    }
   ```

1. lock: Locks the pipeline to prevent concurrent builds.

   ```groovy
    options {
        lock('my-lock')
    }
   ```

1. withCredentials: Defines pipeline credentials.

   ```groovy
    options {
            withCredentials([usernamePassword(credentialsId: 'my-creds', usernameVariable: 'USERNAME', passwordVariable: 'PASSWORD')])
    }
   ```

1. cron: Defines a cron expression to trigger the pipeline.

   ```groovy
    options {
        cron('H/15 * * * *')
    }
   ```

