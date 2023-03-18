## Post

- In scripted pipeline we have to use some custom logic to achieve post blocks of declaratve pipeline

   ```groovy
    node{
        try{
            stage("Build"){
                script{
                    currentBuild.result = "SUCCESS" // SUCCESS, ABORTED, UNSTABLE or FAILURE
                }
            }
        }
        catch(err){
            // do something			
        }
        finally{
            def currentResult = currentBuild.result
            // this section is always
            echo "always() code is running"

            // Changed
            if(currentBuild.previousBuild != null){
                def previousResult = currentBuild.previousBuild.result
                if (previousResult != null && previousResult != currentResult){
                    echo "changed() code is running"
                }
            }

            // Fixed
            if(currentBuild.previousBuild != null){
                def previousResult = currentBuild.previousBuild.result
                if (previousResult != null && (previousResult != "FAILURE" ||
                            currentResult == "UNSTABLE") && currentResult == "SUCCESS"){
                    echo "fixed() code is running"
                }
            }
            // regression
            if(currentBuild.previousBuild != null){
                def previousResult = currentBuild.previousBuild.result
                if (previousResult != null && (currentResult != "FAILURE" || 
                        currentResult == "ABORTED"|| currentResult == "UNSTABLE")
                        && previousResult == "SUCCESS"){
                    echo "regression() code is running"
                }
            }
        }
     }
   ```