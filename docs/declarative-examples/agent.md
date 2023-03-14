### Agent 

- Allowed in the top-level pipeline block and each stage block .  

- the section must be defined at the top level inside the pipeline block ,  
  but stage-level usage is optional  

---------

### 1) any : Execute the pipeline or stage on any available agent 

   ```groovy
   pipeline {
		agent any
		stages 
		{
			stage("build")
			{
				steps{

						echo "Work on any agent or jenkins machine itself"
						echo "Home dir : $HOME"
				}
			}
		}
	}
   ```

-----

### 2) label : Execute the pipeline or stage on an agent available in the jenkins environment with the provided label 

   ```groovy
   pipeline {
        agent {
            label "ci_slave" 
        }

        stages 
        {
            stage("build")
            {
                steps 
                {
                    echo "It will run on slave one "
                }
            }
        }
    }
   ```
-----  


### 3) none : Each stage section will need to contain its own agent section

   ```groovy
   pipeline {
        agent none
        stages 
        {
            stage("build")
            {
                agent any
                steps 
                {
                    echo "In build"

                    sh '''
                    pwd
                    hostname
                    hostname -I

                    '''
                }

            }

            stage("test")
            {
                agent {
                    label "master_lb"
                }
                steps 
                {
                    echo "In test"
                    sh '''
                    pwd
                    hostname
                    hostname -I

                    '''
                }
            }
        }
    }  
   ```

----

### 4) node : same as label , allow us to specify location of workspace

   ```java
   pipeline {
        agent {
            node {
                label "ci" 
                customWorkspace	"/tmp/customWorkspace"
            }
		}
        stages 
        {
            stage("build")
            {
                steps {
                    echo "In build"
                    sh '''
                    pwd
                    hostname
                    hostname -I
                    '''
                }
            }
        }
    }
   ```