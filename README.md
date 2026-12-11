<div align="center">

<img src="https://capsule-render.vercel.app/api?type=rect&color=0:0d1117,100:1f2a48&height=140&section=header&text=robot-api&fontSize=46&fontColor=e6edf3&fontAlignY=45&desc=Testes%20de%20API%20com%20Robot%20Framework&descSize=16&descAlignY=72&descColor=7aa2f7" alt="robot-api" />

<br/>

<img src="https://img.shields.io/badge/Robot_Framework-7.3-0d1117?style=for-the-badge&logo=robotframework&logoColor=white" />
<img src="https://img.shields.io/badge/Python-3.8+-0d1117?style=for-the-badge&logo=python&logoColor=3776AB" />
<img src="https://img.shields.io/badge/Poetry-0d1117?style=for-the-badge&logo=poetry&logoColor=60A5FA" />
<img src="https://img.shields.io/badge/API-ServeRest-0d1117?style=for-the-badge&logo=swagger&logoColor=85EA2D" />

</div>

---

## 📖 Sobre

Projeto de estudo de **automação de testes de API** com [Robot Framework](https://robotframework.org/) e [RequestsLibrary](https://github.com/MarketSquare/robotframework-requests).

Os testes rodam contra a [**ServeRest**](https://serverest.dev), uma API REST pública que simula uma loja virtual e foi feita para quem está aprendendo testes de API.

---

## 🧪 Cenários

| Cenário | Método | Endpoint | Status esperado | Validações |
|---|:---:|---|:---:|---|
| Cadastrar usuário | `POST` | `/usuarios` | `201` | mensagem de sucesso e `_id` na resposta |

```robotframework
*** Test Cases ***
Cenário: Cadastrar Usuário
    ${body}  Create Dictionary
    ...  nome=Test User 4
    ...  email=test_user_4@robotcourses.com.br
    ...  password=test
    ...  administrador=false

    ${response}  POST
    ...  url=https://serverest.dev/usuarios
    ...  json=${body}
    ...  expected_status=201

    Should Be Equal    ${response.json()['message']}    Cadastro realizado com sucesso
    Dictionary Should Contain Key    ${response.json()}     _id
```

---

## 📁 Estrutura

```
robot-api/
├── exemplo_inicial.robot   # casos de teste
├── results/                # relatórios gerados pelo Robot (log, report, output)
├── pyproject.toml          # dependências (Poetry)
└── poetry.lock
```

---

## 🚀 Como executar

**Pré-requisitos:** Python 3.8+ e [Poetry](https://python-poetry.org/docs/#installation)

```bash
# 1. Clone o repositório
git clone https://github.com/lichyot/robot-api.git
cd robot-api

# 2. Instale as dependências
poetry install

# 3. Rode os testes
poetry run robot -d results exemplo_inicial.robot
```

Ao final, abra `results/report.html` no navegador para ver o relatório.

> [!NOTE]
> O cenário usa um e-mail fixo. A ServeRest não aceita e-mails repetidos, então, se o usuário já existir, o cadastro retorna `400`. Para rodar de novo, troque o e-mail no arquivo `.robot`.

---

## 🛠️ Tecnologias

| Ferramenta | Uso |
|---|---|
| [Robot Framework](https://robotframework.org/) | Framework de automação orientado a palavras-chave |
| [RequestsLibrary](https://github.com/MarketSquare/robotframework-requests) | Requisições HTTP nos testes |
| [Collections](https://robotframework.org/robotframework/latest/libraries/Collections.html) | Montagem e validação de dicionários |
| [Poetry](https://python-poetry.org/) | Gerenciamento de dependências |

---

<div align="center">

Feito por **[Douglas](https://github.com/lichyot)** 🤖

<a href="https://www.linkedin.com/in/douglas-ferreira-ti/"><img src="https://img.shields.io/badge/LinkedIn-0d1117?style=flat-square&logo=data%3Aimage%2Fsvg%2Bxml%3Bbase64%2CPHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCI%2BPHBhdGggZmlsbD0iIzdhYTJmNyIgZD0iTTIwLjQ0NyAyMC40NTJoLTMuNTU0di01LjU2OWMwLTEuMzI4LS4wMjctMy4wMzctMS44NTItMy4wMzctMS44NTMgMC0yLjEzNiAxLjQ0NS0yLjEzNiAyLjkzOXY1LjY2N0g5LjM1MVY5aDMuNDE0djEuNTYxaC4wNDZjLjQ3Ny0uOTQgMS42MzctMi4xMTUgMy4zNjgtMi4xMTUgMy42MDIgMCA0LjI2NyAyLjM3IDQuMjY3IDUuNDU1djYuMjg2ek01LjMzNyA3LjQzM2MtMS4xNDQgMC0yLjA2My0uOTI2LTIuMDYzLTIuMDY1IDAtMS4xMzguOTItMi4wNjMgMi4wNjMtMi4wNjMgMS4xNCAwIDIuMDY0LjkyNSAyLjA2NCAyLjA2MyAwIDEuMTM5LS45MjUgMi4wNjUtMi4wNjQgMi4wNjV6bTEuNzgyIDEzLjAxOUgzLjU1NVY5aDMuNTY0djExLjQ1MnpNMjIuMjI1IDBIMS43NzFDLjc5MiAwIDAgLjc3NCAwIDEuNzI5djIwLjU0MkMwIDIzLjIyNy43OTIgMjQgMS43NzEgMjRoMjAuNDUxQzIzLjIgMjQgMjQgMjMuMjI3IDI0IDIyLjI3MVYxLjcyOUMyNCAuNzc0IDIzLjIgMCAyMi4yMjIgMGguMDAzeiIvPjwvc3ZnPg%3D%3D" /></a>
<a href="https://github.com/lichyot"><img src="https://img.shields.io/badge/GitHub-0d1117?style=flat-square&logo=github&logoColor=white" /></a>

</div>
