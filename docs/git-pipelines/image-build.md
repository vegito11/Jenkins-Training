# Docker Image Build Pipeline :

1. Go through [prerequisite](./prerequisite.md)

2. Pipeline to build and push images.

   ```groovy
    env.REPO_NAME = "Sample-Apps"
    env.BRANCH_NAME = "node-app"
    env.IMAGE_NAME = "nodeapp"
    env.HOST_PORT = "30080"
    env.APP_PORT = "8080"

    node("ci"){
        cleanWs()
        stage("Checkout Git Repo"){
            sshagent(credentials: ['github_ssh_key']) {
            sh """
                ssh-keyscan -t rsa,dsa github.com >> ~/.ssh/known_hosts
                git clone -b ${BRANCH_NAME} --single-branch git@github.com:vegito11/${REPO_NAME}.git
            """
            }
        }

        stage('Commit Info') {
            // Get the commit information
            dir(REPO_NAME){
                env.commitHash = sh(returnStdout: true, script: 'git rev-parse HEAD').trim().substring(0,8)
                commitMessage = sh(returnStdout: true, script: 'git log --format=%B -n 1').trim()
                commitAuthor = sh(returnStdout: true, script: 'git log --format=%an -n 1').trim()
            }
        
            println("Commit Hash: ${commitHash}")
            println("Commit Message: ${commitMessage}")
            println("Commit Author: ${commitAuthor}")
        }

        stage("Build Images"){
            
            sh """
                cd $REPO_NAME;
                docker build -t vegito/${IMAGE_NAME}:${commitHash} .
            """
        }

        stage("Push Docker Image"){
            withCredentials([usernamePassword(credentialsId: 'dockerhub-creds', passwordVariable: 'DOCKERHUB_PASSWORD', usernameVariable: 'DOCKERHUB_USERNAME')]) {
                sh """
                    docker login -u ${DOCKERHUB_USERNAME} -p ${DOCKERHUB_PASSWORD}
                    docker push vegito/${IMAGE_NAME}:${commitHash}
                """

            }
        }

        stage("Deploy App"){
            
            sh """
                docker stop ${IMAGE_NAME} || true
                docker rm -f ${IMAGE_NAME} || true
                docker run -d -p ${HOST_PORT}:${APP_PORT} --name ${IMAGE_NAME} vegito/${IMAGE_NAME}:${commitHash}
            """        
        }

        stage("Trigger Deployment Job"){
           // build job: 'docker-deployment', parameters: [string(name: 'APP_NAME', value: IMAGE_NAME), string(name: 'IMAGE_TAG', value: commitHash )]
        }

    }
   ```

3. Create DockerHub Creds

 ![Store Dockerhub Cred](../../images/git-pipeline/0.6_dockerhub_creds.png?raw=true)

4. Things to remember.

- Worker user should have access docker without sudo.

- If we are exposing HOST_PORT (here 30080) we should expose this port from firewall/security group.


4. Deployment Job:

   ```groovy
    env.HOST_PORT = "30080"
    env.APP_PORT = "8080"

    node("ci"){
        properties([
            parameters([

            string(name: 'IMAGE_TAG', defaultValue: 'latest', description: 'docker image tag to be deployed'),
            choice(name: 'APP_NAME', choices: ['nodeapp', 'flaskapp',], description: 'application to be deployed'),
            ])
        ])

        cleanWs()

        stage("Deploy App"){
        
        sh """
            docker stop ${APP_NAME} || true
            docker rm -f ${APP_NAME} || true
            docker run -d -p ${HOST_PORT}:${APP_PORT} --name ${APP_NAME} vegito/${APP_NAME}:${IMAGE_TAG}
        """        
        }
    }
   ```