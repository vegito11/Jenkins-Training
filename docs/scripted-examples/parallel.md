## Parallel :

```groovy

node {
    stage('Build') {
        parallel (
            "Build Linux": {
                sh" sleep 3 "
                echo "Building on Linux"
                println("Asdsd")
            },
            "Build Windows": {
                sh" sleep 2 "
                echo "Building on Windows"
            },
            "Build Mac": {
                echo "Building on Mac"
            }
        )
    }
    stage('Test') {
        parallel (
            "Test Linux": {
                echo "Testing on Linux"
            },
            "Test Windows": {
                echo "Testing on Windows"
            },
            "Test Mac": {
                echo "Testing on Mac"
            }
        )
    }
}

```

----

```groovy

node {
    def stages = [:]
    cnt = 2
    
    stages["stage1"] = {
        stage("Stage 1") {
            for(int i = 10;i<13;i++) 
            {
               cnt = cnt + 1
               println("Running Stage 1 => ( ${cnt} - ${i} ) 1️⃣  📌📌📌 " )
               sleep 2
            }
        }
    }

    stages["stage2"] = {
        stage("Stage 2") {
            for(int k = 100;k<105;k++) 
            {
               cnt = cnt + 1
               println("Running Stage 2 => ( ${cnt} - ${k} ) 2️⃣ 🦤🦤🦤 " )
               sleep 3
            }
        }
    }

    stages["stage3"] = {
        stage("Stage 3") {
            for(int j = 200; j<204;j++) 
            {
               cnt = cnt + 1
               println("Running Stage 3 => ( ${cnt} - ${j} ) 3️⃣  🏎️🏎️🏎️ " )
               sleep 1
            }
        }
    }

    parallel stages
}

```