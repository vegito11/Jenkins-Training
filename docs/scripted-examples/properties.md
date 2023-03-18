## properties

-  `properties` is a special block used to define pipeline-specific properties that are applied to the entire pipeline.

* These properties affect how the pipeline is executed, rather than any specific stage within the pipeline.

---

### Here are some commonly used properties with examples:


1. buildDiscarder: Specifies the strategy for discarding old builds. 


   ```groovy
    properties ([
        buildDiscarder(logRotator(numToKeepStr: '5'))
    ])
   ```

1. disableConcurrentBuilds: Disables concurrent builds for the job. 


   ```groovy
    properties ([
        disableConcurrentBuilds()
    ])
   ```

1. parameters: Specifies the parameters for the job. 


   ```groovy
   properties ([
        parameters([
            string(name: 'PARAM1', defaultValue: '', description: 'Parameter 1'),
            booleanParam(name: 'PARAM2', defaultValue: true, description: 'Parameter 2')
        ])
    ])
   ```

1. cron: Defines a cron expression to trigger the pipeline.

   ```groovy
    properties ([
        cron('H/15 * * * *')
    ])
   ```

