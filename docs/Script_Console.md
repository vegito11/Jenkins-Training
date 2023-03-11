## The Script Console

1. The Script Console is a built-in feature of Jenkins that allows you to execute Groovy scripts in  
   the context of a running Jenkins instance.  

2. This can be useful for quickly testing out Jenkins APIs and debugging issues. 


----

## Here are a few examples of what you can do with the 

> Note: Be careful when using the Script Console as it allows you to execute arbitrary code in the context of Jenkins. Only execute scripts that you trust and understand.  


1. Print the names of all jobs in Jenkins:  


   ```groovy
    for (job in Jenkins.instance.getAllItems()) {
        println(job.fullName)
    }
   ```

2. Disable all jobs in Jenkins:

   ```groovy
    for (job in Jenkins.instance.getAllItems()) {
        job.disabled = true
        job.save()
    }
   ```

3. Print the build number and status of the last build of a specific job:

   ```groovy
    def jobName = "my-job"
    def job = Jenkins.instance.getItem(jobName)

    if (job.getLastBuild() != null) {
        def build = job.getLastBuild()
        println("Build #" + build.number + " for " + jobName + " " + build.result)
    } else {
        println("No builds found for " + jobName)
    }
   ```

4. List all build parameters for a specific build

   ```groovy
    def jobName = "my-job"
    def buildNumber = 123
    def job = Jenkins.instance.getItem(jobName)

    def build = job.getBuildByNumber(buildNumber)
    if (build != null) {
        def parameters = build.getAction(ParametersAction.class).getParameters()
        parameters.each { parameter ->
            println(parameter.getName() + ": " + parameter.getValue())
        }
    } else {
        println("No build found for " + jobName + " #" + buildNumber)
    }

   ```
---

### Build Queue Management


1. List all items in the build queue:

   ```groovy
    def queue = Jenkins.instance.queue
    queue.items.each { item ->
        println("Build #" + item.id + " for " + item.task.name + " is queued.")
    }
   ```

2. List the build queue information:

   ```groovy
    def queue = Jenkins.instance.queue
    println("Build queue length: " + queue.length)
    println("Build queue blocked: " + queue.isBlocked())
    println("Build queue waiting: " + queue.isBuildBlocked())
    println("Build queue items:")
    queue.items.each { item ->
        println("- " + item.task.name)
    }

   ```

3. Cancel a build in the queue by build number:

   ```groovy
    def buildNumber = 123
    def queue = Jenkins.instance.queue
    queue.items.each { item ->
        if (item.id == buildNumber) {
            queue.cancel(item)
            println("Build #" + buildNumber + " has been cancelled.")
        }
    }

   ```

---

### User Management


1. List all users:


   ```groovy
    def users = hudson.model.User.getAll()
    users.each { user ->
        println(user.fullName)
    }
   
   ```

2. Get information about a specific user by username:

   ```groovy
    def username = "john.doe"
    def user = hudson.model.User.get(username)
    println("Full Name: " + user.fullName)
    println("Email: " + user.getProperty(hudson.tasks.Mailer.UserProperty.class).address)

   ```

3. Create a new user:

   ```groovy
    def username = "jane.doe"
    def password = "password123"
    def fullName = "Jane Doe"
    def email = "jane.doe@example.com"

    def user = hudson.model.User.getOrCreateByIdOrFullName(username, fullName)
    user.addProperty(new hudson.tasks.Mailer.UserProperty(email))
    user.save()
    user.setPassword(password)
    user.save()

    println("User " + username + " has been created.")

   ```

4. Delete a user:

   ```groovy
    def username = "jane.doe"
    def user = hudson.model.User.get(username)
    user.delete()

    println("User " + username + " has been deleted.")
   ```

----

### Node Management


5. List all nodes:

   ```groovy
    def nodes = hudson.model.Hudson.instance.nodes
    nodes.each { node ->
        println(node.getNodeName())
    }
   ```
5. Create a new node:

   ```groovy
    import jenkins.model.*
    import hudson.slaves.*

    def node_name = "new-node"
    def node_host = "example.com"

    def credentials = new UsernamePasswordCredentialsImpl(CredentialsScope.GLOBAL, "node-creds", "node credentials", "node_user", "node_password")
    SystemCredentialsProvider.getInstance().getCredentials().add(credentials)

    def node = new DumbSlave(node_name, "new node", "/path/to/jenkins/workspace", "1", Node.Mode.NORMAL, "", new SSHLauncher(node_host, 22, "node_user", "node_password", "", ""), new RetentionStrategy.Always(), new LinkedList())
    Jenkins.instance.addNode(node)

   ```
5. List all nodes:

   ```groovy
    def node_name = "new-node"
    def node = hudson.model.Hudson.instance.getNode(node_name)
    node.doDoDelete()

   ```
----

### Job Management

5. List all jobs:

   ```groovy
    def jobs = hudson.model.Hudson.instance.getAllItems(hudson.model.Job.class)
    jobs.each { job ->
        println(job.getFullName())
    }
   ```
5. Create a new job:

   ```groovy
    import jenkins.model.*
    import hudson.model.*

    def job_name = "new-job"
    def project = new FreeStyleProject(hudson.model.Hudson.instance, job_name)

    def shell_step = new Shell("echo 'Hello, World!'")
    def build_steps = new BuildStepList(shell_step)
    project.buildersList = build_steps

    project.save()

   ```
5. Delete a job:

   ```groovy
    def job_name = "new-job"
    def job = hudson.model.Hudson.instance.getItem(job_name)
    job.delete()
   ```

5. To delete a job with a particular string

   ```groovy
    def pattern = 'string-to-match'
    Jenkins.instance.getAllItems(org.jenkinsci.plugins.workflow.job.WorkflowJob.class).each {
    if(it.name.contains(pattern)) {
        it.delete()
        println("Job '${it.name}' deleted.")
    }
    }
   ```

6. To delete some builds of a job

   ```groovy
    def jobName = 'example-job'
    def buildNumbersToDelete = [1, 3, 5] // replace with build numbers to delete

    // Get the job object
    def job = Jenkins.instance.getItem(jobName)

    // Loop over the build numbers to delete
    buildNumbersToDelete.each { buildNumber ->
    // Get the build object
    def build = job.getBuildByNumber(buildNumber)

    if (build) { // check if build exists
        build.delete()
        println("Build $buildNumber of $jobName deleted.")
    } else {
        println("Build $buildNumber of $jobName not found.")
    }
    }
   
   ```


### Plugin Management

1. List all installed plugins:

   ```groovy
    def plugins = jenkins.model.Jenkins.instance.pluginManager.plugins
    plugins.each { plugin ->
        println(plugin.getShortName() + " (" + plugin.getVersion() + ")")
    }

   ```

2. Install a new plugin:

   ```groovy
    import jenkins.model.*
    import java.net.*
    import java.io.*

    def plugin_name = "workflow-aggregator"

    def url = new URL("https://updates.jenkins-ci.org/latest/" + plugin_name + ".hpi")
    def connection = url.openConnection()
    def in_stream = connection.getInputStream()
    def out_stream = new FileOutputStream("/var/lib/jenkins/plugins/" + plugin_name + ".hpi")

    byte[] buffer = new byte[1024]
    int length
    while ((length = in_stream.read(buffer)) > 0) {
        out_stream.write(buffer, 0, length)
    }

    out_stream.close()
    in_stream.close()

    jenkins.model.Jenkins.instance.pluginManager.dynamicLoad(plugin_name)

   ```

3. Uninstall a plugin:

   ```groovy
    def plugin_name = "workflow-aggregator"

    jenkins.model.Jenkins.instance.pluginManager.getPlugin(plugin_name).doDoUninstall()

   ```
---
