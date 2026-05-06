---
name: 재부팅 후 자동화 설정 상태
description: Claude Code 텔레그램 봇 자동 시작 구성 및 트러블슈팅 가이드 (2026-04-25)
type: project
originSessionId: e6489c1f-ffaf-453a-b5e6-80ab793c5d0d
---
재부팅 후 자동 시작 설정 완료. 안 되면 아래 트러블슈팅 참고.

## 현재 구성 (2026-04-25)

1. **Task Scheduler "Claude-Telegram-Bot"** — 유일한 자동 시작 작업
   - 트리거: 로그온 시 자동 실행 (사용자: jjw30)
   - 실패 시 1분 간격 최대 3회 재시작
   - 실행 시간 제한: 없음
   - MultipleInstances: IgnoreNew (중복 실행 차단)
   - LogonType: Interactive / RunLevel: Limited
   - 명령: `cmd.exe /c "cd /d C:\Users\jjw30 && set CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1 && C:\Users\jjw30\.local\bin\claude.exe --dangerously-skip-permissions --channels plugin:telegram@claude-plugins-official"`

2. **수동 실행용**: `C:\Users\jjw30\start-claude-telegram.bat` (중복 프로세스 kill 로직 포함)

3. **워크스페이스 신뢰 프롬프트 바이패스**: `C:\Users\jjw30\.git` 존재 (git init + .gitignore *)

4. **settings.json 핵심 설정**:
   - `dangerouslySkipPermissions: true`
   - `skipDangerousModePermissionPrompt: true`

5. **팀 에이전트 9개**: coder, general, leader, reviewer, tester, researcher, devops, architect, debugger (~/.claude/agents/)

## 삭제된 항목 (2026-04-25)

- Startup 폴더 `claude-telegram.bat` 삭제 (Task Scheduler로 통합)
- Task Scheduler "Claude Code Telegram Bot" 삭제 (VBS 기반, 중복 — 409 원인)
- Task Scheduler "OpenClaw" 삭제 (불필요)
- Task Scheduler "OpenClaw Gateway" 삭제 (불필요)
- OpenClaw config(`~/.openclaw/openclaw.json`)의 `channels.telegram.enabled: false` 확인됨

## 트러블슈팅 — 재부팅 후 안 될 때

### 증상 1: 텔레그램 메시지 무응답
1. Task Scheduler에서 "Claude-Telegram-Bot" 상태 확인
   - `powershell -Command "Get-ScheduledTask -TaskName 'Claude-Telegram-Bot' | Format-List State"`
   - Ready → 실행 안 됨. 수동 시작: `schtasks /run /tn "Claude-Telegram-Bot"`
   - Running → 프로세스는 떠있음. 아래 409 확인
2. Claude 프로세스 확인
   - `wmic process where "commandline like '%--channels%telegram%'" get processid /format:csv`
   - 프로세스 없으면 → bat으로 수동 실행: `C:\Users\jjw30\start-claude-telegram.bat`

### 증상 2: 409 Conflict 에러
- 원인: 같은 봇 토큰으로 2개 이상 프로세스가 폴링
- 확인: `wmic process where "commandline like '%--channels%telegram%'" get processid,commandline /format:csv`
- PID 2개 이상이면 → 하나만 남기고 kill: `taskkill /PID [PID] /F`
- Task Scheduler 중복 작업 확인: `powershell -Command "Get-ScheduledTask | Where-Object { $_.TaskName -match 'Claude|telegram' } | Format-List TaskName, State"`

### 증상 3: 워크스페이스 신뢰 프롬프트 (Quick safety check)
- `C:\Users\jjw30\.git` 폴더가 없으면 발생
- 복구: `cd C:\Users\jjw30 && git init && echo * > .gitignore && git add .gitignore && git commit -m "init"`

### 증상 4: cmd 창만 뜨고 바로 닫힘
- claude.exe 경로 확인: `ls C:\Users\jjw30\.local\bin\claude.exe`
- 없으면 Claude Code 재설치 필요

## 검증 대기

- **재부팅 후 Task Scheduler 정상 실행 검증** — 텔레그램 테스트 메시지로 확인 필요

**Why:** 재부팅할 때마다 수동으로 claude를 실행해야 하는 문제 해결
**How to apply:** 재부팅 후 텔레그램으로 테스트 메시지 보내서 검증. 안 되면 트러블슈팅 섹션 참고.
