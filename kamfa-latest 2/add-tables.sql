-- KAMFA v3.0 추가 테이블
-- Supabase SQL Editor에 붙여넣고 Run 클릭!

-- 커뮤니티 게시글
create table if not exists community_posts (
  id bigint primary key generated always as identity,
  category text default 'free',
  author_id bigint,
  author_name text default '',
  author_image text default '',
  title text not null,
  content text default '',
  video_url text default '',
  like_count int default 0,
  created_at timestamptz default now()
);

-- 커뮤니티 댓글
create table if not exists community_comments (
  id bigint primary key generated always as identity,
  post_id bigint not null,
  author_id bigint,
  author_name text default '',
  content text not null,
  created_at timestamptz default now()
);

-- 팀 가입 권유
create table if not exists team_invites (
  id bigint primary key generated always as identity,
  team_id bigint not null,
  team_name text default '',
  captain_id bigint,
  player_id bigint not null,
  player_name text default '',
  message text default '',
  status text default 'pending',
  created_at timestamptz default now()
);

-- 이적시장 등록 신청
create table if not exists market_requests (
  id bigint primary key generated always as identity,
  user_id bigint not null,
  user_name text default '',
  pos text default '',
  region text default '',
  note text default '',
  video_url text default '',
  status text default 'pending',
  created_at timestamptz default now()
);

-- users 테이블 컬럼 추가 (없으면 추가)
alter table users add column if not exists phone text default '';
alter table users add column if not exists phone_verified boolean default false;
alter table users add column if not exists foot text default '';
alter table users add column if not exists intro text default '';
alter table users add column if not exists profile_image text default '';
alter table users add column if not exists cash_balance bigint default 0;
alter table users add column if not exists base_value bigint default 1000;
alter table users add column if not exists grade text default '';

-- teams 테이블 컬럼 추가
alter table teams add column if not exists logo_url text default '';
alter table teams add column if not exists stadium text default '';
alter table teams add column if not exists uniform text default '';
alter table teams add column if not exists activity_area text default '';

-- market_players 컬럼 추가
alter table market_players add column if not exists profile_image text default '';
alter table market_players add column if not exists market_status text default 'open';

-- eval_requests 컬럼 추가
alter table eval_requests add column if not exists user_id bigint;
alter table eval_requests add column if not exists review_grade text default '';

-- app_config 기본값 추가
insert into app_config (key, value) values
  ('home_ad_title', ''),
  ('home_ad_sub', ''),
  ('home_ad_image', ''),
  ('home_ad_link', ''),
  ('market_finalized_at', '')
on conflict (key) do nothing;

-- 새 테이블 RLS 정책
alter table community_posts enable row level security;
alter table community_comments enable row level security;
alter table team_invites enable row level security;
alter table market_requests enable row level security;

create policy if not exists "public_all" on community_posts for all using (true) with check (true);
create policy if not exists "public_all" on community_comments for all using (true) with check (true);
create policy if not exists "public_all" on team_invites for all using (true) with check (true);
create policy if not exists "public_all" on market_requests for all using (true) with check (true);

select '✅ KAMFA v3.0 추가 테이블 설정 완료!' as result;
