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
    stage('Build & Push Image') {
          steps {
            withEnv(["PATH+DOCKER=/usr/local/bin"]) {
            withCredentials([usernamePassword(
              credentialsId: 'dockerhub-creds',
              usernameVariable: 'DOCKERHUB_USER',
              passwordVariable: 'DOCKERHUB_TOKEN'
              )]) {
            sh '''
            	set +x
            	docker build -t "$DOCKERHUB_USER/jenkins-cicd-practice:1.0-SNAPSHOT" .
            	printf '%s' "$DOCKERHUB_TOKEN" | docker login --username "$DOCKERHUB_USER" --password-stdin
            	trap 'docker logout >/dev/null 2>&1 || true' EXIT
              docker push "$DOCKERHUB_USER/jenkins-cicd-practice:1.0-SNAPSHOT"
            	'''
             }
            }
          }
    }
    stage('Deploy to Test') {
          steps {
            withEnv(["PATH+DOCKER=/usr/local/bin"]) {
              sh '''
                set -eu
                container=jenkins-cicd-practice-test
                image=vbkumar11/jenkins-cicd-practice:1.0-SNAPSHOT

                docker rm -f "$container" >/dev/null 2>&1 || true
                docker run --pull=always -d --rm --name "$container" -p 8081:8080 "$image"
                trap 'docker stop "$container" >/dev/null 2>&1 || true' EXIT

                for attempt in 1 2 3 4 5 6 7 8 9 10; do
                  if (curl --fail --silent http://localhost:8081/hello >/dev/null); then
                    echo "GET /hello succeeded"
                    exit 0
                  fi
                  sleep 1
                done

                echo "GET /hello failed"
                exit 1
              '''
            }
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