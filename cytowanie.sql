begin;
alter table public.seo_interviews add column if not exists expert_name text, add column if not exists expert_role text, add column if not exists quote_consent boolean not null default false;
create or replace function public.seo_submit_interview_v2(p_token uuid,p_answers jsonb,p_name text,p_role text,p_consent boolean) returns boolean language plpgsql security definer set search_path='' as $$
begin
 if jsonb_typeof(p_answers) is distinct from 'array' or octet_length(p_answers::text)>200000 then raise exception 'Invalid answers'; end if;
 if exists(select 1 from jsonb_array_elements(p_answers) a where jsonb_typeof(a)<>'string') then raise exception 'Invalid answers'; end if;
 if length(coalesce(p_name,''))>160 or length(coalesce(p_role,''))>160 then raise exception 'Invalid expert details'; end if;
 if coalesce(p_consent,false) and (nullif(btrim(coalesce(p_name,'')),'') is null or nullif(btrim(coalesce(p_role,'')),'') is null) then raise exception 'Missing expert details'; end if;
 update public.seo_interviews set answers=p_answers,submitted_at=now(),expert_name=nullif(btrim(p_name),''),expert_role=nullif(btrim(p_role),''),quote_consent=coalesce(p_consent,false) where token=p_token and submitted_at is null and jsonb_array_length(questions)=jsonb_array_length(p_answers);
 return found;
end; $$;
revoke all on function public.seo_submit_interview_v2(uuid,jsonb,text,text,boolean) from public;
grant execute on function public.seo_submit_interview_v2(uuid,jsonb,text,text,boolean) to anon,authenticated;
commit;
