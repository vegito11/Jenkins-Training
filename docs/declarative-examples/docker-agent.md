### Docker Agent
	
   - Install the `Docker Pipeline` Plugin  .  

   - Make sure your slave users can the access to the Docker soc  `/var/run/docker.sock`   
    that is agent should be in docker group .


   ```groovy
    agent{
        docker "maven-3-alpine"
    }

    agent 
    {
        docker 
        {
            image 'maven-3-alpine'
            label "my defined label"
            args -v /tmp /tmp
        }
    }
   ```  


   ```groovy		
    pipeline
    {
        agent {
            docker {
                image "alpine:latest"
            }
        }
        options{
            newContainerPerStage()
        }
        stages{
            stage("Build"){
                steps{
                    sh "hostname"
                }
            }
            stage('Deploy'){
                steps{		  			
                    sh "hostname"
                }
            }
        }
    }
   ```

------  


#### 2)  Create credentials in Global credentials give that cred name like my_docker_cred.    


   ```groovy
	pipeline{
		agent{
			docker{
				image 'docker.io/vegito11/my_custom_slave:alpine'
				registryUrl "https://docker.io"
				registryCredentialsId 'my_docker_cred'
			}
		}
	}
   ```
------

#### 3) label : refers to a node matching the label.  
   
   ```groovy
   pipeline{
        agent{
            docker{
                image 'ubuntu'						
                label "ci_slave"
            }
        }
        stages{
            stage("Build"){
                steps{
                    sh "hostname"
                }
            }
        }
   }
   ```


----

4) args : Contain arguments to pass directly to a docker run invocation

   ```groovy
   agent{
        docker{
            image 'ubuntu'
            args -e "myEnv=prod"
        }
   }
   ```
   ```groovy
   agent{
        docker{
            image 'ubuntu'
            args -e "myEnv=prod"
        }
   }
   ```

---

5) alwaysPull : force docker pull even if image is present locally

   ```groovy
   agent{
        docker{
            image 'ubuntu'
            alwaysPull
        }
   }
   ```
---

6) customWorkspace : force docker pull even if image is present locally

   ```groovy
   agent{
        docker{
            image 'ubuntu'
            customWorkspace '/var/lib/jenkins/workspace/my_cust_ws'
        }
   }
   ```


---