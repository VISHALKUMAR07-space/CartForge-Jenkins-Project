pipeline {
    agent {
        label 'CartForge-Agent'
    }

    stages {

        stage('Clone Source Code') {
            steps {
                echo 'Cloning CartForge Repository'
                checkout scm
            }
        }

        stage('Install Dependencies') {
            steps {
                echo 'Installing Dependencies'
                sh 'node -v'
                sh 'npm -v'
                sh 'npm install --legacy-peer-deps'
            }
        }

        stage('Build Application') {
            steps {
                echo 'Building CartForge Application'
                sh 'npm run build'
            }
        }

        stage('Run Tests') {
            steps {
                echo 'Running Application Tests'
                sh 'npm test'
            }
        }

        stage('Package Application') {
            steps {
                echo 'Packaging Application'
                sh 'tar -czf cartforge-artifact.tar.gz dist/'
            }
        }

        stage('Deliver Artifact') {
            steps {
                echo 'Delivering Build Artifact'
                archiveArtifacts artifacts: 'cartforge-artifact.tar.gz',
                                 fingerprint: true
            }
        }
    }

    post {
        success {
            echo 'CartForge Pipeline Completed Successfully!'
        }

        failure {
            echo 'CartForge Pipeline Failed!'
        }
    }
}
