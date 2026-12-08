pipeline {
  agent any
  tools {
        maven 'Maven-3.9.11'
    }
  stages{
    stage('Maven Version'){
      steps{
        sh 'mvn -version'
      }
    }
    stage ('Checkout'){
      steps {
        echo 'Source code checkout completed'
      }
    }
    stage('verify'){
      steps{
        echo 'Verifying Jenkins Workspace'

        sh 'pwd'
        sh 'ls -la'

        echo 'Source verfication completed'
      }
    }

    stage ('Build, Test & Package'){
      steps{
        sh 'mvn -B clean verify'        
      }  
    }
  }
  post{
    success{
        echo 'CICD Pipeline completed successfully!'
	archiveArtifacts artifacts: 'target/*.jar', fingerprint: true
    }
    failure{
        echo 'CICD Pipeline failed'
      
    }
  }
}
