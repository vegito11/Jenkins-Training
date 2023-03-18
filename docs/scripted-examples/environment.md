## Environment Example

- Unlike declarative pipeline here environment will work on global level

    ```groovy
   node() {
    
    env.name1 = "vegito"
    env.name2 = "Hunt"
    stage("Build")
    {

        env.name2 = "Kevin"
        env.name3 = "Goku"
        echo "name 1 ${name1}" // vegito
        echo "name 2 ${name2}" // Kevin
        echo "name 3 ${name3}" // Goku
        
    }
    stage("test"){
        echo "name 1 ${name1}" // vegito
        echo "name 2 ${name2}" // Kevin
       echo "name 3 ${name3}" // Goku
    }
  }
   ```

-----------

- Here we are using withEnv block to access variables .
- Also as we are using def inside `Example` block so that variable can only accessible inside
  that stage only.

  ```groovy
  node {
     stage('Example') {
        // Define environment variables
        def envVars = [
            "VAR1=value1",
            "VAR2=value2",
            "VAR3=value3"
        ]

        // Set environment variables using 'withEnv'
        withEnv(envVars) {
            echo "VAR1: ${env.VAR1}"
            echo "VAR2: ${env.VAR2}"
            echo "VAR3: ${env.VAR3}"
        }
     }
   }
  ```