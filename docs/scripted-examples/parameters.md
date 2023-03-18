## Parameters:
---------

### string:  
   
    This option creates a single-line text box for entering a string value.  
   
   ```groovy
   properties([
			parameters([
          string(name: 'MY_STRING', defaultValue: 'Hello World!', description: 'Enter a string') 
		  ])
		])
   ```
---
### text:  
   
    This option creates a multi-line text box for entering a string value.  
   
   ```groovy
      properties([
	  		parameters([
         text(name: 'MY_TEXT', defaultValue: 'Lorem ipsum dolor sit amet', description: 'Enter some text')
        ])
      ])
   ```
---
### boolean:  
   
    This option creates a checkbox for entering a true/false value.  
   
   ```groovy
      properties([
	  		parameters([
         booleanParam(name: 'MY_BOOLEAN', defaultValue: false, description: 'Enable feature X?')
        ])
      ])
   ```
---
### choice:  
   
    This option creates a dropdown list of choices for selecting a value.  
   
   ```groovy
      properties([
	  		parameters([
         choice(name: 'MY_CHOICE', choices: ['Option 1', 'Option 2', 'Option 3'], defaultValue: 'Option 1', description: 'Select an option')
        ])
      ])
   ```
---
### password:  
   
    This option creates a password input field for entering a secret value.  
   
   ```groovy
      properties([
	  		parameters([
         password(name: 'MY_PASSWORD', defaultValue: 'mysecretpassword', description: 'Enter a password')
        ])
      ])
   ```
---
### file:  
   
    This option creates a file upload field for selecting a file.  
   
   ```groovy
      properties([
	  		parameters([

          file(name: 'MY_FILE', description: 'Upload a file'),
          file(name: 'fileToProcess', description: 'File to process', defaultValue: '', 
            fileFilter: 'xml', mimeTypes: 'text/xml')
        ])
      ])
   ```
---
### run:  
   
    This option creates a dropdown list of previously run builds to select from.  
   
   ```groovy
      properties([
	  		parameters([
          run(name: 'MY_BUILD', description: 'Select a build', filter: '.*', statusFilter: 'SUCCESS,UNSTABLE')
        ])
      ])
   ```
---
### stringArray:  
   
    This option creates a text area for entering multiple strings separated by a newline.  
   
   ```groovy
      properties([
	  		parameters([
          stringArray(name: 'MY_STRINGS', defaultValue: 'apple\nbanana\norange', description: 'Enter a list of strings')
        ])
      ])
   ```
---
### passwordArray:  
   
    This option creates a text area for entering multiple passwords separated by a newline.  
   
   ```groovy
      properties([
	  		parameters([
           passwordArray(name: 'MY_PASSWORDS', defaultValue: 'password1\npassword2\npassword3', description: 'Enter a list of passwords')
        ])
      ])
   ```
---
### booleanArray:  
   
    This option creates a list of checkboxes for selecting multiple true/false values.  
   
   ```groovy
      properties([
	  		parameters([
          booleanParam(name: 'MY_BOOLEAN_1', defaultValue: false, description: 'Option 1'),
          booleanParam(name: 'MY_BOOLEAN_2', defaultValue: true, description: 'Option 2'),
          booleanParam(name: 'MY_BOOLEAN_3', defaultValue: false, description: 'Option 3')
        ])
      ])
   ```
---
### choiceArray:  
   
    This option creates a list of dropdowns for selecting multiple values.  
   
   ```groovy
      properties([
	  		parameters([
          choiceParam(name: 'MY_CHOICES_1', choices: ['Option 1', 'Option 2', 'Option 3'], defaultValue: 'Option 1', description: 'Select an option'),
          choiceParam(name: 'MY_CHOICES_2', choices: ['Option A', 'Option B', 'Option C'], defaultValue: 'Option A', description: 'Select another option')
        ])
      ])
   ```
---

## Examples:

1. Basic Parameters example : 

![Basic parameters](../../images/Parameters/01_basic.png?raw=true)

```groovy

node {
      properties([
        parameters([

          string(name: 'MY_STRING', defaultValue: 'Hello World!', description: 'Enter a string'),
          text(name: 'MY_TEXT', defaultValue: 'Lorem ipsum dolor sit amet', description: 'Enter some text'),
          booleanParam(name: 'MY_BOOLEAN', defaultValue: false, description: 'Enable feature X?'),
          choice(name: 'MY_CHOICE', choices: ['Option 1', 'Option 2', 'Option 3'], description: 'Select an option'),
          password(name: 'MY_PASSWORD', defaultValue: 'mysecretpassword', description: 'Enter a password')
        ])
    ])
    
    stage("test"){
        echo "All Values : 1️⃣ $MY_STRING 2️⃣ $MY_TEXT 3️⃣ $MY_BOOLEAN 4️⃣ $MY_CHOICE 5️⃣ $MY_PASSWORD  "
    }
}

```
