## Jenkins Pipeline:

1. In Jenkins, a pipeline is a sequence of stages that define a series of steps to be executed in a particular order.  

2. A pipeline job in Jenkins allows the user to define and automate the entire software development process from  
   building, testing, and deploying the software. 

3. There are different types of pipelines in Jenkins, which are Declarative Pipeline, Scripted Pipeline

------------

## 1) Declarative Pipeline:

1. It is a simpler and more opinionated syntax for defining pipelines.   

2. It is based on the Groovy programming language and provides a structured approach to defining pipelines 
   using a set of predefined directives.  


    ```groovy
    pipeline {
        agent any
        stages {
            stage('Build') {
                steps {
                    sh 'mvn clean install'
                }
            }
            stage('Test') {
                steps {
                    sh 'mvn test'
                }
            }
            stage('Deploy') {
                steps {
                    sh 'mvn deploy'
                }
            }
        }
    }

    ```

   In this example, the pipeline is defined using the **pipeline** directive, and the stages are defined 
   using the **stages** directive.   

   Each stage is defined using the stage directive, which contains the **steps** to be executed for that stage.

3. One more simple example of declarative pipeline

   ```groovy
        pipeline {
            agent any 
            environment {
                name1 = "vegito"
                name2 = "Hunt"
            }
            stages
            {
                stage("Build")
                {
                    steps {
                        echo "name 1 ${name1}"
                        echo "name 2 ${name2}"
                    }
                }
                stage("test"){			
                    steps {
                        echo "name 1 ${name1}"
                        echo "name 2 ${name2}"
                    }
                }
            }
    	}
   ```

------------

## 2) Scripted Pipeline:

1. It is a more flexible syntax for defining pipelines that allows the user to define the **entire pipeline  
   using Groovy code**.   

2. It provides complete control over the pipeline execution and allows the user to define custom   
   functions and variables.

   ```groovy
    node {
        stage('Build') {
            sh 'mvn clean install'
        }
        stage('Test') {
            sh 'mvn test'
        }
        stage('Deploy') {
            sh 'mvn deploy'
        }
    }

   ```

3. 

   ```groovy
    node {
        env.name1 = "vegito"
        env.name2 = "Hunt"
        stage('Build') {
            echo "name 1 ${env.name1}"
            echo "name 2 ${env.name2}"
        }
        stage('Test') {
            echo "name 1 ${env.name1}"
            echo "name 2 ${env.name2}"
        }
    }
   ```
   
   In this Scripted Pipeline, the **node** block is used to define the agent, which is equivalent to agent any in the Declarative Pipeline.   
   
   The environment variables are set outside of any stage block, in the node block.



----------