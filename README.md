# 🌱 Eco Work

## 📌 Descrição
O **Eco Work** é um aplicativo desenvolvido para incentivar práticas sustentáveis no ambiente de trabalho.  
A proposta é engajar empresas e colaboradores em ações ecológicas, promovendo hábitos conscientes e reduzindo impactos ambientais.

---

## 🚀 Funcionalidades
- Cadastro e login de usuários
- Dashboard com métricas de sustentabilidade
- Registro de ações ecológicas realizadas
- Sistema de pontuação e gamificação
- Relatórios e estatísticas de impacto ambiental

---

## 🛠️ Tecnologias Utilizadas
- **Framework:** Flutter (Dart)
- **IDE:** Android Studio
- **Banco de Dados:** Firebase / SQLite
- **Versionamento:** Git + GitHub

---

## 📊 Modelo de Dados
Estrutura principal do sistema:

Usuário (id_usuario, nome, email, senha) Ação (id_acao, descricao, pontos, data) Pontuacao (id_pontuacao, id_usuario, total_pontos) Relatorio (id_relatorio, id_usuario, periodo, impacto)

Code

- Um **Usuário** pode realizar várias **Ações**  
- Cada **Ação** gera pontos que são somados em **Pontuação**  
- Os **Relatórios** consolidam dados por período para análise  

---

## ▶️ Vídeo Pitch Técnico
Demonstração do aplicativo e explicação técnica (até 5 minutos).  
Link: https://www.youtube.com/watch?si=X14XEWc_9Nv7PrtM&v=ms1Ij9uJRCg&feature=youtu.be

---

## 📂 Como Executar o Projeto
1. Clone este repositório:
   ```bash
   git clone https://github.com/VictorYudi28/ecoWork.git
Abra o projeto no Android Studio

Instale as dependências:

bash
flutter pub get
Execute o aplicativo:

bash
flutter run

👨‍💻 Integrantes da Equipe
LEONARDO BUENO PALUDETTO – RM: 551776

GUILHERME AUGUSTO M S IGNACIO – RM: 98776

LUCAS TAMBELLINI GERALDES – RM: 99264

VICTOR YUDI ABE DE ALMEIDA – RM: 98046

📎 Repositório
👉 https://github.com/VictorYudi28/ecoWork
