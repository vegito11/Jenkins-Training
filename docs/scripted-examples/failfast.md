## 
- In this example, we are setting a boolean variable shouldFailFast to true, which means that if   
  any stage fails, we will stop the pipeline execution immediately.   

- Inside each stage, we are checking if shouldFailFast is set to true, and if it is, we are setting the pipeline result to FAILURE and throwing an error.

- Finally, we have a try-catch-finally block to handle any errors and print the pipeline result.

   ```groovy
    def shouldFailFast = true

    node {
        try {
            stage('Build') {
                echo 'Build stage'
                if (shouldFailFast) {
                    currentBuild.result = 'FAILURE'
                    error('Stopping the pipeline execution due to failure in Build stage')
                }
            }
            stage('Test') {
                echo 'Test stage'
                if (shouldFailFast) {
                    currentBuild.result = 'FAILURE'
                    error('Stopping the pipeline execution due to failure in Test stage')
                }
            }
            stage('Deploy') {
                echo 'Deploy stage'
                if (shouldFailFast) {
                    currentBuild.result = 'FAILURE'
                    error('Stopping the pipeline execution due to failure in Deploy stage')
                }
            }
        } catch (e) {
            echo "Pipeline failed: ${e.getMessage()}"
        } finally {
            echo "Pipeline result: ${currentBuild.result}"
        }
    }

   ```

----

```groovy

node {
    stage("Stage 1"){
        echo ""
    }
    jobsList = [
        {job: 'jobA', parameters: [booleanParam(name: 'flag', value: true)]},
        {job: 'jobB', parameters: [booleanParam(name: 'flag', value: true)]}
    ]

 jobsList.failFast = true
 parallel(jobsList)
}
```