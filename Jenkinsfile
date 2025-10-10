pipeline {
    agent any
    environment {
        DOCKERHUB_CRED = credentials('dockerhub-credentials-id')
        IMAGE_NAME_DEV = "rishi9886/dev"
        IMAGE_NAME_PROD = "rishi9886/prod"
    }
    stages {
        stage('Checkout') {
            steps {
                git branch: "dev", url: 'https://github.com/RISHI9886/devops-build.git'
            }
        }
        stage('Build Docker Image') {
            steps {
                script {
                    sh "docker build -t react-app:latest ."
                }
            }
        }
        stage('Push to Docker Hub') {
            steps {
                script {
                    if (env.BRANCH_NAME == 'dev') {
                        sh "docker tag react-app:latest ${IMAGE_NAME_DEV}:latest"
                        sh "docker login -u ${DOCKERHUB_CRED_USR} -p ${DOCKERHUB_CRED_PSW}"
                        sh "docker push ${IMAGE_NAME_DEV}:latest"
                    } else if (env.BRANCH_NAME == 'main') {
                        sh "docker tag react-app:latest ${IMAGE_NAME_PROD}:latest"
                        sh "docker login -u ${DOCKERHUB_CRED_USR} -p ${DOCKERHUB_CRED_PSW}"
                        sh "docker push ${IMAGE_NAME_PROD}:latest"
                    }
                }
            }
        }
        stage('Deploy') {
            steps {
                script {
                    sh "./deploy.sh"
                }
            }
        }
    }
}

