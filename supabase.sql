-- Supabase SQL Editor'de bir kez çalıştır:
alter table public.roast_messages
add column if not exists author_name text not null default 'Anonim';

alter table public.roast_messages
drop constraint if exists roast_messages_author_name_check;

alter table public.roast_messages
add constraint roast_messages_author_name_check
check (char_length(trim(author_name)) between 1 and 24);
