### Tools:

- A section defining tools to auto install and put on the PATH . 
- This is ignored if agent none is specified . 
- The tool name must be pre-configured in jenkins under 
>   Manage Jenkins -> Global tool configuration .  

![Adding Public Key to github](../../images/maven_tool.png?raw=true)

   ```groovy
    pipeline {
        agent any
        tools {
            maven 'maven3_9'
        }
        stages {
            stage('Build') {
                steps {
                    sh 'mvn --version'
                }
            }
        }
    }
   ```


