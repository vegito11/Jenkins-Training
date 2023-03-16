## retry - Retries x number of times the code in its code block 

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
                            retry(3){
                                echo "Build Job 2  🦉🏎️🦉🏎️🦉🏎️"
                                sleep 3
                                error "failing here 🦉🏎️"
                                echo "End Build Job 2  🦉🏎️"
                            }
                            echo "This will print only if above is successful if 3 retry happend it will not print 📌📌📌📌" 
                        }
                    

                    }
                    stage('Build Job 3') {
                        steps {
                            echo "Build Job 3 3️⃣3️⃣3️⃣3️⃣ " 
                            sleep 4
                            echo "End Build Job 3  3️⃣3️⃣3️⃣3️⃣"
                        }
                    }
                }
            }
        }
    }
   ```

----
