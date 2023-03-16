## parallelsAlwaysFailFast - when one of the stage is fail rest of stages will also fail

   ```groovy
    pipeline {
        agent any
        options {
            parallelsAlwaysFailFast()

        }
        stages {
            stage('Parallel Build') {

                parallel {
                    stage('Build Job 1') {
                        steps {
                            echo "Build Job 1"
                            sleep 2
                            echo "End Build Job 1"

                        }
                    }
                    stage('Build Job 2') {
                        steps {
                            echo "Build Job 2"
                            sleep 3
                            error "failing here"
                            echo "End Build Job 2"
                        }
                    }
                    stage('Build Job 3') {
                        steps {
                            echo "Build Job 3"
                            sleep 4
                            echo "End Build Job 3"
                        }
                    }
                }
            }
        }
    }
   ```

----

## Without parallelsAlwaysFailFast

   ```groovy
    pipeline {
        agent any
        stages {
            stage('Parallel Build') {

                parallel {
                    stage('Build Job 1') {
                        steps {
                            echo "Build Job 1"
                            sleep 2
                            echo "End Build Job 1"

                        }
                    }
                    stage('Build Job 2') {
                        steps {
                            echo "Build Job 2"
                            sleep 3
                            error "failing here"
                            echo "End Build Job 2"
                        }
                    }
                    stage('Build Job 3') {
                        steps {
                            echo "Build Job 3"
                            sleep 4
                            echo "End Build Job 3"
                        }
                    }
                }
            }
        }
    }
   ```