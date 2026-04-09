pipeline {
    agent any 

    stages {
        stage('Build da Imagem') {
            steps {
                echo 'Construindo a imagem Docker da aplicação...'
                sh 'docker build -t minha-app-teste .'
            }
        }

        stage('Deploy Temporário') {
            steps {
                echo 'Subindo o container para o teste...'
                // Remove o container se ele já existir para não dar erro
                sh 'docker rm -f teste-devops-container || true'
                // Sobe a aplicação na rede interna do Docker
                sh 'docker run -d --name teste-devops-container minha-app-teste'
            }
        }

        stage('Acessibilidade') {
            steps {
                script {
                    echo 'Iniciando teste de acessibilidade...'
                    
                    /* AQUI ENTRA A RESPOSTA DO SEU EXAME:
                       O script usa o Pa11y apontando para a URL solicitada.
                    */
                    sh 'pa11y http://teste-devops'
                }
            }
        }
    }
    
    post {
        always {
            echo 'Limpando o ambiente...'
            sh 'docker stop teste-devops-container || true'
        }
    }
}