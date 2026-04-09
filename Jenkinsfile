stage('Acessibilidade') {
    agent {
        docker { 
            image 'tmknom/pa11y' // Usa uma imagem que já tem o pa11y pronto
            args '--entrypoint=""' 
        }
    }
    steps {
        script {
            echo 'Iniciando teste de acessibilidade com imagem isolada...'
            // Agora o comando vai funcionar porque o container tem o pa11y
            sh 'pa11y http://teste-devops'
        }
    }
}
