## withCredentials:

- withCredentials block allows us to safely access and use these credentials within the pipeline.

1. Username with Password

   ```groovy
    withCredentials([usernamePassword(credentialsId: 'user-pass-id', usernameVariable: 'USERNAME', passwordVariable: 'PASSWORD')]) {
        sh "curl -u ${USERNAME}:${PASSWORD} https://api.example.com"
    }
   ```

2. Credentials for secret text.  

   ```groovy
   withCredentials([string(credentialsId: 'secret-id', variable: 'SECRET_VALUE')]) {
            sh "echo ${SECRET_VALUE}"
    }
   ```

3. Credentials for SSH key

   ```groovy
   withCredentials([sshUserPrivateKey(credentialsId: 'ssh-key-id', keyFileVariable: 'SSH_KEY_FILE', passphraseVariable: '', usernameVariable: 'SSH_USERNAME')]) {
            sh "ssh -i ${SSH_KEY_FILE} ${SSH_USERNAME}@remotehost 'echo Hello World'"
    }
   ```
   
4. SecrertFile

   ```
   withCredentials([file(credentialsId: 'my-secret-file', variable: 'MY_SECRET_FILE')]) {
        sh 'echo "My secret file contents: $(cat $MY_SECRET_FILE)"'
    }
   ```

--------

## Examples:

- In this example, we are using three types of credentials: SSH key, username and password, and secret text.  
 The withCredentials block allows us to safely access and use these credentials within the pipeline.

- For the SSH key, we are using the sshUserPrivateKey type, which requires specifying the ID of the credentials,   
the variables to hold the private key file and the SSH username.

- For the username and password, we are using the usernamePassword type, which requires specifying the ID of the credentials,  
 and the variables to hold the username and password.

- For the secret text, we are using the string type, which requires specifying the ID of the credentials  
  and the variable to hold the secret value.

> Note that in each withCredentials block, we are defining variables to hold the values of the credentials.  
   These variables are only accessible within the block and are automatically masked to prevent their values from being exposed in the pipeline log.


   ```groovy
    node {
        // Credentials for SSH key
        withCredentials([sshUserPrivateKey(credentialsId: 'ssh-key-id', keyFileVariable: 'SSH_KEY_FILE', passphraseVariable: '', usernameVariable: 'SSH_USERNAME')]) {
            sh "ssh -i ${SSH_KEY_FILE} ${SSH_USERNAME}@remotehost 'echo Hello World'"
        }
        
        // Credentials for username and password
        withCredentials([usernamePassword(credentialsId: 'user-pass-id', usernameVariable: 'USERNAME', passwordVariable: 'PASSWORD')]) {
            sh "curl -u ${USERNAME}:${PASSWORD} https://api.example.com"
        }
        
        // Credentials for secret text
        withCredentials([string(credentialsId: 'secret-id', variable: 'SECRET_VALUE')]) {
            sh "echo ${SECRET_VALUE}"
        }
    }
   ```