pipeline {
  agent {
    label 'linux-lab'
}

parameters {
    string(name: 'OWNER', defaultValue: 'sjain', description: 'Your owner name')
    string(name: 'APP_PORT', defaultValue: '8080', description: 'Application port')
}

stages {
  stage('Checkout') {
    steps {
        checkout scm
          }
      }

      stage('Test') {
      steps {
      sh '''
      python3 -m pip install -r requirements.txt
      python3 -m pip install pytest pytest-cov
      python3 -m pytest --cov=. --cov-report=xml:coverage.xml
      '''
      }

post {
always {
archiveArtifacts artifacts: 'coverage.xml',
allowEmptyArchive: true
}
}
}

stage('Package') {
    steps {
        sh '''
mkdir -p dist

tar -czf dist/sre-lab-${OWNER}-${BUILD_NUMBER}.tar.gz \
app.py requirements.txt Dockerfile

cd dist

sha256sum sre-lab-${OWNER}-${BUILD_NUMBER}.tar.gz \
> sre-lab-${OWNER}-${BUILD_NUMBER}.tar.gz.sha256
'''
}

post {
success {
archiveArtifacts artifacts: 'dist/*'
}
}
}
}
}
