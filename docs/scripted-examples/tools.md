### Tools:

- A section defining tools to auto install and put on the PATH . 
- This is ignored if agent none is specified . 
- The tool name must be pre-configured in jenkins under 
>   Manage Jenkins -> Global tool configuration .  

![Adding Public Key to github](../../images/maven_tool.png?raw=true)

   ```groovy
    node {
    // Define the Maven tool version to use
    def mvnHome = tool 'maven3_9'

    // Set the PATH to include the Maven tool directory
    env.PATH = "${mvnHome}/bin:${env.PATH}"

    // Run the Maven build command
    sh 'mvn --version'
  }
   ```

   ```groovy
   
   ```