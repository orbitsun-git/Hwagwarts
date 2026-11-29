# 화그와트 배포 가이드 (Supabase + GitHub + Vercel)

폴더 구성: index.html(사이트) · config.js(Supabase 주소·키) · supabase.sql(테이블) · vercel.json

## 1. Supabase
1. supabase.com → New project 생성
2. SQL Editor → supabase.sql 내용 붙여넣고 Run
3. Project Settings → API 에서 Project URL 과 anon public 키를 복사
4. config.js 의 YOUR_ 두 곳을 교체 (service_role 키는 넣지 마세요)

## 2. GitHub
1. 새 저장소(예: hwagwarts) 만들기
2. 이 폴더 안의 파일 전부를 저장소 맨 위에 업로드 (Add file → Upload files)

## 3. Vercel
1. vercel.com → Add New → Project → GitHub 저장소 선택 → Import
2. Framework: Other, 설정은 기본값 그대로 Deploy
3. 나온 주소(https://....vercel.app)를 부원들에게 공유

## 확인
- 사이드바 아래가 "● 서버와 동기화 중" 이면 성공
- 기기 두 대에서 열어 한쪽에서 수정하면 약 8초 안에 다른 쪽에 반영

## 주의
- 처음 접속한 브라우저에 이미 입력한 데이터가 있으면, 서버가 비어 있을 때 그 데이터가 서버로 올라갑니다.
- 두 사람이 동시에 같은 부분을 고치면 나중에 저장한 쪽이 이깁니다.
- 주소를 아는 사람은 누구나 수정할 수 있습니다. 주소는 부원에게만 공유하세요.
- 사진을 많이 첨부하면 느려질 수 있습니다.
