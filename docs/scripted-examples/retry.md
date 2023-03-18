## retry - Retries x number of times the code in its code block 

   ```groovy
    node {
        def cnt = 1
        parallel (
            "Build": {
                    echo "Build Job 1 1️⃣1️⃣1️⃣1️⃣ "
                    sleep 2
                    echo "End Build Job 1 1️⃣1️⃣1️⃣1️⃣ "
            },
            "Test": {
                    retry(3){
                        echo "Build Job 2  🦉🏎️🦉🏎️🦉🏎️ ${cnt}"
                        cnt = cnt + 1
                        if(cnt < 2){
                            error "failing here 🦉🏎️"
                        }
                        echo "End Build Job 2  🦉🏎️"
                    }
                    echo "This will print only if above is successful if 3 retry happend it will not print 📌📌📌📌" 
            },
            "Deploy": {
                    echo "Build Job 3 3️⃣3️⃣3️⃣3️⃣ " 
                    sleep 4
                    echo "End Build Job 3  3️⃣3️⃣3️⃣3️⃣"
            }
        )
    }
   ```

----
