## AmazonWebServicesCredentialsBinding

### Example-1 

  ```groovy
   withCredentials([[$class: 'AmazonWebServicesCredentialsBinding', accessKeyVariable: 'AWS_ACCESS_KEY_ID', credentialsId: 'aws_packer_id', secretKeyVariable: 'AWS_SECRET_ACCESS_KEY']]) 
    {
        sh '''#!/bin/bash  
            cd packer
            packer validate my_temp.json
            packer build my_temp.json
        '''
    }
   ```
----

### Example-2

   ```groovy
    withCredentials([[$class: 'AmazonWebServicesCredentialsBinding', accessKeyVariable: 'TF_VAR_AWS_ACCESS_KEY', credentialsId: 'aws_packer_id', secretKeyVariable: 'TF_VAR_AWS_SECRET_KEY']]) 
    {
        sh '''#!/bin/bash  
            cd infra
            terraform init 
            terraform apply --auto-approve
        '''
    }
   ```