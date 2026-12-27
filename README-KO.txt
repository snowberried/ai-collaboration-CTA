AI 협업 스킬  |  Windows 노트북 설치 안내
2026-12-27  v4  ·  Codex ↔ Antigravity

노트북에서 시작하기

1. GitHub 저장소에서 Code → Download ZIP을 선택하고 새 로컬 폴더에 풉니다.
   또는 USB의 skills 폴더에서 README-KO.txt, AI-COLLABORATION-RULES.md와
   ai-collaboration 폴더를 함께 복사합니다. 둘 중 한 방법만 쓰면 됩니다.
2. 노트북의 Codex에서 README-KO.txt가 보이는 로컬 폴더를 엽니다.
3. [요청문 시작]과 [요청문 끝] 사이의 문장을 복사해 Codex에 보냅니다.
   설치가 끝나면 USB를 분리해도 됩니다.

[요청문 시작]
이 폴더의 README-KO.txt와 ai-collaboration 스킬을 읽고 이 Windows 노트북에 설치해 줘.
먼저 아래 v4 파일별 SHA-256으로 스킬 파일 4개와 공통 규칙을 대조해.
불일치하면 설치를 중단하고 알려 줘.

ai-collaboration 폴더의 4개 파일을 같은 구조로
%USERPROFILE%\.agents\skills\ai-collaboration 에 설치해.
기존에 같은 파일이 있으면 건너뛰고, 이전 설치본이면 아래 업데이트 기준을 따라줘.
설치 후 스킬 4개의 해시를 다시 대조해.

기존 전역 문서를 백업하고 AI-COLLABORATION-RULES.md의 공통 협업 절만
%USERPROFILE%\.codex\AGENTS.md 와 %USERPROFILE%\.gemini\config\GEMINI.md 에
각각 한 번만 병합해. 없는 문서는 만들고 같은 절은 건너뛰어.
다른 내용이 있는 동일한 절이나 스킬은 덮어쓰지 말고 차이를 알려 줘.
기존 전역 규칙, 다른 스킬, 앱의 모델 선택, 권한과 안전장치를 보존해.

노트북의 Windows, Node.js, PowerShell, Codex CLI와 agy의 설치 상태, 버전,
경로, 서명, SHA-256, 구독 로그인 상태와 격리 정책을 확인해.
검증된 Node.js로 설치된 스킬의 양방향 사전 점검 4개를 아래 순서대로 실행해.
새 CLI 빌드는 스킬의 재검증을 통과할 때만 노트북의 허용 목록에 자동 등록해.
CLI가 없거나 로그인이 필요하면 알려 줘. 첫 오류에서 멈추고 원인과 해결 방법을 보고해.

수동 해시 등록, 검증되지 않은 CLI 사용, 보안 설정 완화, 민감정보 출력,
다른 PC의 인증 정보 복사, API 키 사용, 추가 과금, 실제 모델 검토와
합성 검토, 실제 프로젝트 접근 및 변경은 하지 마.
설치 결과, 양방향 사전 점검 결과와 남은 문제를 구분해서 보고해 줘.
[요청문 끝]

노트북 환경

• Windows 11 24H2 이상 x64, Node.js 24.16 이상 x64
• Codex와 협업용 Codex CLI, ChatGPT 개인 구독 로그인
• Antigravity와 agy CLI, Google OAuth 구독 로그인
• 새 빌드 서명 확인용 Microsoft 서명 PowerShell 7
  일반 설치본과 Codex 런타임 포함 버전을 지원합니다.
• Codex의 Windows elevated 샌드박스가 필요합니다. 앱은 일반 사용자로 실행합니다.

스킬에서 찾는 CLI 경로
  %LOCALAPPDATA%\OpenAI\Codex\bin\<빌드 폴더>\codex.exe
  %LOCALAPPDATA%\agy\bin\agy.exe

노트북에 필요한 앱과 CLI는 별도로 설치하고 해당 기기에서 로그인합니다.
이 묶음에는 앱, CLI 실행 파일, 로그인 정보, 사용자 설정, 프로젝트, 대화,
검토 횟수 기록 및 PC별 추가 허용 목록을 넣지 않았습니다.
두 PC가 파일이나 검토 횟수를 동기화하지 않으므로 한 작업은 한 PC에서 마칩니다.

양방향 사전 점검

설치 요청으로 점검을 마쳤으면 반복할 필요가 없습니다. 직접 확인할 때는 검증된
Node.js가 있는 일반 PowerShell에서 아래 명령을 순서대로 실행하고 첫 오류에서 멈춥니다.

$review = Join-Path $env:USERPROFILE '.agents\skills\ai-collaboration\scripts\review.mjs'
node $review from-codex standard --check --cross
node $review from-codex complex --check
node $review from-antigravity standard --check
node $review from-antigravity complex --check

예상 모델
  1  Codex → Antigravity 일반 교차   Gemini Neon Medium, Claude Sonnet 5.5 High
  2  Codex → Antigravity 복잡 검토   Gemini Carbon Medium, Claude Opus 5.5 High
  3  Antigravity → Codex 일반 검토   GPT-6.2 Sol High
  4  Antigravity → Codex 복잡 검토   GPT-6.3 Astra High

--check는 검토 자료를 보내지 않고 인증, 모델, 한도와 격리를 점검합니다.
검토 횟수를 소모하지 않습니다. 새 빌드는 모든 검증을 통과해야 이 노트북의
%LOCALAPPDATA%\ai-collaboration\verified-cli.json 에 해시가 등록됩니다.
오류가 나면 SKILL.md의 실패 처리와 CLI 업데이트 재검증 절차를 확인합니다.

v4의 협업 동작

• Gemini Neon과 Carbon은 Medium, Claude Sonnet과 Opus는 High를 사용합니다.
• 두 모델의 주간·5시간 잔여량이 각각 5% 이상이면 병렬로 검토합니다.
  한쪽만 기준을 충족하면 해당 모델만 실행합니다. 제외된 모델은 횟수를 쓰지 않습니다.
  둘 다 부족하거나 요청한 한도 정보가 누락·중복되거나 잘못되면 전송하지 않습니다.
  단독 요청에서 잔여량이 부족해도 다른 모델로 바꾸지 않습니다.
• 한도 부족으로 한쪽을 제외하면 사전 점검과 실제 검토 모두 종료 코드 1을 반환합니다.
  표준 출력의 partial: true와 표준 오류의 QUOTA, skipped: true를 함께 확인합니다.
  정상 답변이 하나면 부분 검토입니다. 두 모델 모두 완료해야 교차 검토가 끝납니다.
• 한 작업은 양방향 합계 최대 2회입니다. 유형을 바꿔도 같은 모델을 다시 부르지
  않습니다. 전송 후 실패와 시간 초과도 횟수에 포함합니다.
• agy의 실제 검토는 응답 120초, 개별 프로세스 140초가 상한입니다.
  사전 점검은 각각 60초, 90초입니다. 설치 또는 점검 명령 전체는 더 걸릴 수 있습니다.
• 입력 필터, 도구 거부, 구독 한도 확인, 서명 및 해시 검사와 불완전 응답 차단을
  유지합니다. 자신이 생성한 것으로 확인된 agy 대화 파일만 정리합니다.

이전 설치본 업데이트 기준

이미 v4의 네 파일과 같으면 수정하지 않습니다. agents/openai.yaml과
scripts/verify-build.ps1이 v4와 일치하고, 아래 두 파일이 동일한 이전 배포본의
한 쌍과 모두 일치할 때만 기존 두 파일을 스킬 폴더 밖에 백업하고 교체합니다.
그 외의 변경 사항은 보존하고 차이를 보고합니다. 교체 후 해시 확인에 실패하면
백업으로 복원합니다. 이 절의 해시는 스킬 파일 비교에만 사용합니다.

v3 SKILL.md
EBBFDEC2B5525BD50B577A64A1932D094D36099286C011C9623BC28E0C2E7FAD
v3 scripts/review.mjs
0DB14DC9C37F590C1F4ECB9211830CE0EA38506A9F5F31C61EFC9F2F6F2AA45F

v2 SKILL.md
45E47E47009296049606D92ED7F3CB74B51F5D4BA8FBA2C75A0C5EB5C81E9C4F
v2 scripts/review.mjs
84439A9AF1426C69FBB547E487895D6E25386C188A0536E199C458A7D14A3FC2

v1 SKILL.md
3F75632325036C1D52D0F73D6C5DF5E6D2618879DE94A74C0E238BBA8F80566F
v1 scripts/review.mjs
3908B769156F8DD6AEE633152F8E6390753573F3D6429A2E0401341D50847801

v4 파일별 SHA-256

ai-collaboration/SKILL.md
31B5D59369041FA773933451FDD538A085A9EBF8CB399B30DA91C7FB6E75005A

ai-collaboration/agents/openai.yaml
1760356B4E0439B7A146D019F1EBE6ACEEE5F669C06FA3E6E648DADB897C10E5

ai-collaboration/scripts/review.mjs
90C1A3E3BCD6A8966111A20053C0FC4518BC3B12ABE8096ADC34D4BC8B2316FB

ai-collaboration/scripts/verify-build.ps1
643A5F5D6FFCA320713C21561B01462EE3C2E021278F2D0BB81DCEC7434BC22E

AI-COLLABORATION-RULES.md
2AAB99CE752E8A4EC8154A99E679E247A84E98764869132CD834CCD6A3DDBAEA
