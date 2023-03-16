## Environment Example

- Here name3 is for only stage Build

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
                environment {
                    name2 = "Kevin"
                    name3 = "Goku"
                }
                steps {
                    echo "name 1 ${name1}" // vegito
                    echo "name 2 ${name2}" // Kevin
                    echo "name 3 ${name3}" // Goku
                }
            }
            stage("test"){			
                steps {
                    echo "name 1 ${name1}" // vegito
                    echo "name 2 ${name2}" // Hunt
                    echo "name 3 ${name3}" // groovy.lang.MissingPropertyException: No such property: name3 for class: groovy.lang.Binding !!!!!
                }
            }
        }
    }
   ```
    ```groovy
    pipeline {
        agent any 
        environment {
            name1 = "vegito"
            name2 = "Hunt"
            name3 = "Outside Block"
        }
        stages
        {
            stage("Build")
            {
                environment {
                    name2 = "Kevin"
                    name3 = "Goku"
                }
                steps {
                    echo "name 1 ${name1}" // vegito
                    echo "name 2 ${name2}" // Kevin
                    echo "name 3 ${name3}" // Goku
                }
            }
            stage("test"){			
                steps {
                    echo "name 1 ${name1}" // vegito
                    echo "name 2 ${name2}" // Hunt
                    echo "name 3 ${name3}" // Outside Block
                }
            }
        }
    }
   ```