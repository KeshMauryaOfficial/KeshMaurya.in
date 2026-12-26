begin;
create table public.cms_admins (user_id uuid primary key references auth.users(id) on delete cascade);
alter table public.cms_admins enable row level security;
revoke all on public.cms_admins from anon, authenticated;
grant select on public.cms_admins to authenticated;
create policy admin_self on public.cms_admins for select to authenticated using (user_id = (select auth.uid()));
create table public.articles (
 id uuid primary key default gen_random_uuid(),
 slug text unique not null check (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$' and length(slug)<=120),
 title text not null check (length(trim(title)) between 1 and 160),
 category text not null check (category in ('Paid media','E-commerce','Analytics','Conversion optimization')),
 excerpt text not null check (length(trim(excerpt)) between 1 and 320),
 body text not null check (length(trim(body)) between 1 and 100000),
 status text not null default 'draft' check (status in ('draft','published')),
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now(),
 published_at timestamptz,
 check ((status='published') = (published_at is not null))
);
create function public.cms_article_timestamps() returns trigger language plpgsql set search_path = '' as $$
begin
 new.updated_at := now();
 if new.status='published' then
  if TG_OP='INSERT' then new.published_at:=now();
  elsif old.status='draft' then new.published_at:=now();
  else new.published_at:=old.published_at; end if;
 else new.published_at:=null; end if;
 return new;
end; $$;
create trigger article_timestamps before insert or update on public.articles for each row execute function public.cms_article_timestamps();
alter table public.articles enable row level security;
revoke all on public.articles from anon, authenticated;
grant select on public.articles to anon, authenticated;
grant insert,update,delete on public.articles to authenticated;
create policy public_read on public.articles for select to anon,authenticated using (status='published');
create policy admin_manage on public.articles for all to authenticated using (exists(select 1 from public.cms_admins where user_id=(select auth.uid()))) with check (exists(select 1 from public.cms_admins where user_id=(select auth.uid())));
create index articles_publication_idx on public.articles(status,published_at desc);
commit;