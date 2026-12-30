pipeline {
    agent any
    options { disableConcurrentBuilds() }
    stages {
        stage('安裝套件') {
            steps {
                sh 'python3 -m venv .venv'
                sh '.venv/bin/pip install -r requirements.txt'
            }
        }
        stage('測試') {
            steps { sh '.venv/bin/python -m pytest -v' }
        }
        stage('部署') {
            steps {
                withCredentials([sshUserPrivateKey(credentialsId: 'deploy-ssh-key', keyFileVariable: 'KEY', usernameVariable: 'SSH_USER')]) {
                    sh 'ssh -i "$KEY" -o IdentitiesOnly=yes -o BatchMode=yes -o StrictHostKeyChecking=accept-new "$SSH_USER@localhost" "bash -s -- $GIT_COMMIT" < deploy.sh'
                }
            }
        }
    }
}
