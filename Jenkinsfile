pipeline {
  agent any
  tools {
        maven 'Maven-3.9.11'
    }
  environment {
        PATH+DOCKER = '/usr/local/bin'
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
    stage('Container Build & Run') {
          steps {
            sh 'docker build -t jenkins-cicd-practice:1.0-SNAPSHOT .'
            sh 'docker run --rm jenkins-cicd-practice:1.0-SNAPSHOT'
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
