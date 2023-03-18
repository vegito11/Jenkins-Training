## Node:

- Most of the scripted pipeline code start with keyword node   


    ```groovy

    node{
        echo "Hello World"
    }
    ```
----

- With Stage 

    ```groovy
    node{
        Stage("Build"){
            echo "this is scripted pipeline with stages"
        }
    }
    ```

----


- node with label

    ```groovy
    node("Build"){
        stage("Build"){
            node("Slave 1"){
                echo "this Will Run on Slave 1"
            }
        }
    }

    ```