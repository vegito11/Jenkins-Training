## Triggers

 - Triggers in Jenkins Pipeline are used to automatically start a pipeline build based on an event,  
   such as a commit to a Git repository or a scheduled time. Here are some examples of triggers in  
   Jenkins Pipeline:

---

## cron: 

   This trigger allows you to schedule builds at specific times using a CRON expression

  ```groovy
  properties([
      pipelineTriggers([
        # minute, hour, day of month, month ,and day of week (0-6 <=> sunday-saturday)
        cron("0 1 2 3 1-7")
        # cron("H */2 1-3 1,3 2-4")
        # cron("@daily")
        cron('TZ-Europe/London\n0 1 * * 1-2')
      ]),
    ])
  ```
----

## pollSCM : 

    This trigger allows you to monitor a source code repository for changes and start a build if any changes are detected

   ```groovy
    properties([
			pipelineTriggers([
				pollSCM('* * * * *')	
			]),
		])
   ```

----

## githubPush : 

    This trigger is used to start a build when a push event is detected on a GitHub repository.

   ```groovy
    properties([
      githubPush()
    ])
   ```
----


## upstream : 

    This trigger starts a build when an upstream project (i.e., a project that the current project depends on) is built successfully. 
   
  ```groovy
   properties([
		pipelineTriggers([
      triggers: [
        {
          $class: 'jenkins.triggers.ReverseBuildTrigger',
          upstreamProjects: 'CI_UPSTR_JOB_2, CI_UPSTR_JOB_1',
          threshould: hudson.model.Result.SUCCESS
        }
      ]
    ]),
  ])
   ```
