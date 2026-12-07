# API do CartorIA

A API FastAPI usa PostgreSQL para guardar o lote mais recente de cada instalação. O app envia contas, documentos e imagens, pedidos e agendamentos. Senhas e hashes de login ficam no dispositivo. O servidor fornece os status dos pedidos pela mesma rota de sincronização.

## Rodar no computador

No PowerShell, a partir da raiz do projeto, defina os segredos do ambiente local e inicie os serviços.

```powershell
$env:CARTORIA_DB_PASSWORD = [Guid]::NewGuid().ToString('N')
$env:CARTORIA_ADMIN_TOKEN = [Guid]::NewGuid().ToString('N')
docker compose -f backend/compose.yaml up --build -d --wait
```

Guarde o valor usado para o banco se quiser reabrir o mesmo volume em outra sessão do terminal. A API de desenvolvimento fica restrita ao host local, na porta 8000. A rota `/health` verifica a conexão com o PostgreSQL.

Em outro terminal, inicie o app no emulador Android.

```powershell
flutter devices
flutter run -d emulator-5554 --dart-define=CARTORIA_API_URL=http://10.0.2.2:8000
```

Ajuste o ID caso o Flutter mostre outro dispositivo. O app tenta sincronizar após o login e a cada dez segundos durante a execução. Em **Perfil → Sincronizar agora**, é possível repetir a tentativa e conferir o resultado. Use dados fictícios. Sem a opção `CARTORIA_API_URL`, o app funciona com o banco local.

## Validação

Execute `python backend/teste_integracao.py` no terminal em que definiu as variáveis para testar a API contra o PostgreSQL. O teste verifica separação por instalação, atualização de status, proteção contra envio antigo e exclusão lógica.

Para demonstrar a reconexão, inicie o app com a API configurada, pause a API com `docker compose -f backend/compose.yaml stop api`, crie um pedido e reative o serviço com `docker compose -f backend/compose.yaml start api`. Os dados locais continuam disponíveis durante a pausa.

## Contrato

| Rota | Função |
|---|---|
| `PUT /sync` | Recebe um lote da instalação, incluindo imagens em Base64, até 32 MiB. A revisão impede que um envio atrasado substitua outro mais recente. |
| `GET /sync` | Entrega os status definidos pelo servidor para aquela instalação. |
| `PATCH /pedidos/{id}/status` | Atualiza o status de um pedido ativo. Exige o token administrativo. |

O login permanece local. A autorização de sincronização usa uma credencial aleatória da instalação, e o servidor guarda apenas seu hash como identificador. O sincronismo atual envia as quatro entidades e recebe status de pedidos. A recuperação de contas ou arquivos em outro aparelho permanece fora deste fluxo. Para conexão fora do emulador ou do computador local, use HTTPS.
