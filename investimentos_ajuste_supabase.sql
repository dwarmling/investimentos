-- Ajuste de compatibilidade da integração INVESTIMENTOS
-- A integração grava a taxa B3 utilizada em cada operação para preservar
-- o cálculo histórico mesmo quando a taxa padrão do perfil mudar.

alter table public.trades
  add column if not exists b3_rate numeric(9,6) not null default 0.023
  check (b3_rate >= 0 and b3_rate < 1);
