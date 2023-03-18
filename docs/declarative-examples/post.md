## Post

- The post section defines one or more additional steps that are run upon the completion of a Pipeline’s or   
  stage’s run (depending on the location of the post section within the Pipeline).

## Conditions

1. always  

1. changed  

1. fixed  

1. regression  

1. aborted  

1. failure  

   Only run the steps in post if the current Pipeline’s or stage’s run has a "failed" status, typically denoted by RED in the web UI.

1. success  

1. unstable  

1. unsuccessful  

1. cleanup  

> always executed in order regardless of in which order they have specified.

   ```groovy
    pipeline{
        agent any 
        stages{
            stage("Build"){
                steps{
                    echo "Building"
                }
            }
        }
        post{
            fixed{
                echo "previously error is fixed"
            }
            always { 
                echo 'I will always say Hello again!'
            }
            failure {
                echo "this ${BUILD_NUMER} has fixed"
            }

        }
    }
  ```