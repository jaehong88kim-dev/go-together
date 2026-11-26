-- Supabase 대시보드 > SQL Editor 에 붙여넣고 Run 하세요. (여러 번 실행해도 안전)

create table if not exists public.gotogether_members (
  id         bigint generated always as identity primary key,
  name       text not null check (char_length(name) between 1 and 30),
  contact    text not null unique check (char_length(contact) between 3 and 100),
  message    text check (char_length(message) <= 200),
  created_at timestamptz not null default now()
);

alter table public.gotogether_members enable row level security;

-- 방문자(anon)는 신청(INSERT)만 가능. 조회/수정/삭제는 불가 → 연락처가 노출되지 않음.
drop policy if exists "anyone can apply" on public.gotogether_members;
create policy "anyone can apply"
  on public.gotogether_members
  for insert
  to anon
  with check (true);

grant usage on schema public to anon;
grant insert on public.gotogether_members to anon;

-- 신청 목록은 Supabase 대시보드 > Table Editor > gotogether_members 에서 확인하세요.
