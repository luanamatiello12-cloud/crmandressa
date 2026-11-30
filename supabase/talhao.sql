-- Talhão CRM · banco de dados na nuvem (Supabase)
-- Rode este arquivo inteiro uma vez no "SQL Editor" do seu projeto Supabase.
-- Sem login: os dados ficam guardados com um código secreto que só você tem.
-- Ninguém lê a tabela diretamente; só as duas funções abaixo, e só com o código certo.

create table if not exists public.talhao_dados (
  chave      text primary key,
  dados      jsonb not null,
  atualizado timestamptz not null default now()
);

-- Toda versão anterior fica guardada aqui. Nada é apagado.
create table if not exists public.talhao_historico (
  id         bigint generated always as identity primary key,
  chave      text not null,
  dados      jsonb not null,
  atualizado timestamptz not null,
  guardado   timestamptz not null default now()
);

alter table public.talhao_dados     enable row level security;
alter table public.talhao_historico enable row level security;
-- Sem políticas: o acesso direto às tabelas fica fechado para todos.
revoke all on public.talhao_dados     from anon, authenticated;
revoke all on public.talhao_historico from anon, authenticated;

create or replace function public.talhao_guardar_versao() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  insert into public.talhao_historico (chave, dados, atualizado) values (old.chave, old.dados, old.atualizado);
  return new;
end $$;

drop trigger if exists talhao_versao on public.talhao_dados;
create trigger talhao_versao before update on public.talhao_dados
  for each row execute function public.talhao_guardar_versao();

create or replace function public.talhao_carregar(p_chave text) returns jsonb
language sql security definer set search_path = public as $$
  select jsonb_build_object('dados', dados, 'atualizado', atualizado)
  from public.talhao_dados
  where chave = p_chave and length(p_chave) >= 20;
$$;

create or replace function public.talhao_salvar(p_chave text, p_dados jsonb) returns timestamptz
language plpgsql security definer set search_path = public as $$
declare t timestamptz := clock_timestamp();
begin
  if length(p_chave) < 20 then
    raise exception 'O código secreto precisa ter pelo menos 20 caracteres';
  end if;
  insert into public.talhao_dados (chave, dados, atualizado) values (p_chave, p_dados, t)
  on conflict (chave) do update set dados = excluded.dados, atualizado = t;
  return t;
end $$;

revoke all on function public.talhao_carregar(text)       from public;
revoke all on function public.talhao_salvar(text, jsonb)  from public;
grant execute on function public.talhao_carregar(text)      to anon;
grant execute on function public.talhao_salvar(text, jsonb) to anon;
revoke all on function public.talhao_guardar_versao() from public, anon, authenticated;
