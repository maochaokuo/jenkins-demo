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
            steps { echo '第 3 堂再做' }
        }
    }
}
