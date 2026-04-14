pipeline {
    agent any

    tools {
        maven 'maven3'
        jdk 'JDK17'
    }

    environment {
        REGISTRY = "kaustav264"
        IMAGE_NAME = "intel123"
    }

    stages {

        stage('Checkout Code') {
            steps {
                git branch: 'gh-pages', url: 'https://github.com/kaustav2608/argo_test.git'
            }
        }

        stage('Build Docker Image with Tag') {
            steps {
                script {
                    COMMIT_ID = sh(script: "git rev-parse --short HEAD", returnStdout: true).trim()
                    IMAGE_TAG = "${REGISTRY}/${IMAGE_NAME}:${COMMIT_ID}"
                    echo "Building image: ${IMAGE_TAG}"
                    sh "docker build -t ${IMAGE_TAG} ."
                }
            }
        }

        stage('Push Docker Image') {
            steps {
                script {
                    withDockerRegistry(credentialsId: 'docker-cred') {
                        sh "docker push ${IMAGE_TAG}"
                    }
                }
            }
        }
    }

    post {
        success {
            echo "Image pushed successfully: ${IMAGE_TAG}"
        }
        failure {
            echo "Build/Push failed. Check logs."
        }
    }
}
