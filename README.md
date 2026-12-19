# 나의 글쓰기 공간

노션 스타일의 개인 글쓰기 사이트. 글은 Supabase에 저장되고, 로그인한 본인만 읽고 쓸 수 있습니다.

## 기능
- 글 자동 저장 · 수정, 폴더 정리(만들기/이름 바꾸기/삭제, 끌어서 옮기기), 검색
- 다크 / 라이트 모드 (노션 색상), 전체 너비 / 기본 너비 전환
- 글자 크기 · 굵기 · 글자 색 · 배경색(하이라이트) — 글자를 드래그하면 도구 막대가 나타남
- 책갈피 — 문구를 드래그하고 우클릭 → "책갈피 추가", 사이드바에서 바로 이동
- 자동 서식 변환(머리글·목록 등) 없음

## 파일
| 파일 | 내용 |
|---|---|
| `index.html` | 사이트 전체 (HTML/CSS/JS 한 파일) |
| `config.js` | Supabase 프로젝트 URL과 publishable 키 |
| `supabase/schema.sql` | 테이블(`folders`, `notes`)과 RLS 정책 |

## 설정 순서
1. Supabase SQL Editor에서 `supabase/schema.sql` 실행
2. `config.js`의 `url`을 프로젝트 URL로 바꾸기
3. GitHub → Settings → Pages → Source: `main` 브랜치 `/ (root)`
4. Supabase → Authentication → URL Configuration → **Site URL**에 Pages 주소 넣기 (가입 확인 메일 링크용)
5. 사이트에서 "처음이에요 → 계정 만들기"로 내 계정을 한 번 만든 뒤,
   Supabase → Authentication → Sign In / Providers → **Allow new users to sign up** 끄기
   (다른 사람이 계정을 만들 수 없게 됨)
