# MarcarHora - Backend (Node + Express + PostgreSQL)

## Rodando localmente
```bash
cp .env.example .env
npm install
npm run start
```
A API sobe (por padrão) na porta 3000.

## Variáveis de ambiente
- `DATABASE_URL` (PostgreSQL - Supabase recomendado)
- `JWT_SECRET`
- `PORT` (opcional, padrão 3000)
- `MP_ACCESS_TOKEN` (token de produção ou sandbox do Mercado Pago)
- `PLAN_PRICE` (valor do plano, ex: 29.90)

## Endpoints principais
- `POST /api/auth/register` - cadastro de profissional (vinculado a um estabelecimento existente)
- `POST /api/auth/login` - login, retorna JWT
- `GET /api/cliente/:nome_link` - dados do estabelecimento + profissionais
- `GET /api/cliente/horarios/:profissional_id` - horários livres do profissional
- `POST /api/cliente/agendar` - cria agendamento
- `GET /api/profissional/agendamentos` - lista agendamentos do profissional (JWT + assinatura ativa)
- `POST /api/profissional/horarios` - adiciona horário (JWT + assinatura ativa)
- `DELETE /api/profissional/horarios/:id` - remove horário (JWT + assinatura ativa)

### Assinaturas (Mercado Pago)
- `POST /api/billing/create`  
  Body:
  ```json
  {
    "nome_link": "barbearia123",
    "payer_email": "cliente@exemplo.com",
    "back_url": "https://seusite.com/sucesso"
  }
  ```
  Retorna `{ init_point, preapproval_id }` para redirecionar o cliente e autorizar a assinatura.
- `POST /api/billing/webhook`  
  Configure no painel do Mercado Pago. Este endpoint atualiza o status da assinatura automaticamente.

## Deploy sugerido
- **API**: Render.com (Web Service)
- **DB**: Supabase (PostgreSQL)
- **Frontend**: Vercel