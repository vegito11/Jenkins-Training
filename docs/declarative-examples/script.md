## script : Allow us to write custom code in groovy
   
   ```groovy
    pipeline {
        agent any
        stages {
            stage('Parallel Build') {

                parallel {
                    stage('Build Job 1') {
                        steps {
                            echo "Build Job 1 1️⃣1️⃣1️⃣1️⃣ "
                            sleep 2
                            echo "End Build Job 1 1️⃣1️⃣1️⃣1️⃣ "

                            script {
                                def name = "vegito";
                                println("My name is ${name}");
    		    			}
                        }
                    }
                    stage('Build Job 2') {
                        steps {
                            echo "Build Job 2  🦉🏎️🦉🏎️🦉🏎️"
                            sleep 3
                            echo "End Build Job 2  🦉🏎️"
                        }
                    

                    }
                }
            }
        }
    }
   ```

----
