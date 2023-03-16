## timeout - It will abort next steps if this does not complete in specified time
   
   ``` timeout(time: 2, unit: "SECONDS") ```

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

                        }
                    }
                    stage('Build Job 2') {
                        steps {
                            timeout(time: 2, unit: "SECONDS"){
                                echo "Build Job 2  🦉🏎️🦉🏎️🦉🏎️"
                                sleep 3

                                echo "End Build Job 2  🦉🏎️"
                            }
                        }
                    

                    }
                }
            }
        }
    }
   ```

----
