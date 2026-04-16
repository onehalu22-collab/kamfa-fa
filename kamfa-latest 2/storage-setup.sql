-- ✅ KAMFA 이미지 업로드 설정
-- Supabase SQL Editor에 붙여넣고 Run!

-- 1. Storage 버킷 생성
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'kamfa-images', 'kamfa-images', true,
  10485760,
  array['image/jpeg','image/jpg','image/png','image/webp','image/gif']
)
on conflict (id) do nothing;

-- 2. 공개 접근 정책
do $$ begin
  if not exists (select 1 from pg_policies where policyname='allow_upload' and tablename='objects') then
    create policy "allow_upload" on storage.objects for insert with check (bucket_id = 'kamfa-images');
  end if;
  if not exists (select 1 from pg_policies where policyname='allow_read' and tablename='objects') then
    create policy "allow_read" on storage.objects for select using (bucket_id = 'kamfa-images');
  end if;
  if not exists (select 1 from pg_policies where policyname='allow_delete' and tablename='objects') then
    create policy "allow_delete" on storage.objects for delete using (bucket_id = 'kamfa-images');
  end if;
end $$;

-- 3. community_posts에 이미지/링크 컬럼 추가
alter table community_posts add column if not exists image_url text default '';
alter table community_posts add column if not exists link_url text default '';

select '✅ 이미지 업로드 설정 완료!' as result;
