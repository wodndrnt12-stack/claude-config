---
name: 텔레그램 배치 시작 스크립트 디버그 기록
description: start-claude-telegram.bat에서 PowerShell 인라인 명령이 cmd.exe에 의해 파싱 깨지는 문제 원인과 해결
type: project
originSessionId: a3f6fc2f-53da-43ac-844d-cbbe64a856af
---
## 문제

`start-claude-telegram.bat`에서 텔레그램 알림 전송 실패 + Claude 프로세스 수신 불가.

### 증상 2가지

1. **PowerShell 인라인 명령 파싱 깨짐**
   - cmd.exe가 `'`, `$`, `;`, `@{}` 등을 자체 파싱 → 명령이 조각나서 실행
   - 에러: `'/sendMessage'' is not recognized`, `'ic' is not recognized` 등

2. **Claude 프로세스 즉시 종료**
   - `Start-Process`에서 `-RedirectStandardOutput` 사용 시 Claude가 `--print` 모드로 인식
   - stdin 입력 요구 → `Error: Input must be provided either through stdin or as a prompt argument when using --print`
   - `cmd /c start`로 독립 콘솔 실행해야 정상 동작

### 해결

- PowerShell 인라인 → `scripts\telegram-notify.ps1`, `telegram-notify-delayed.ps1`로 분리
- 배치에서 `-File` 파라미터로 호출 (cmd.exe 파싱 우회)
- Claude 프로세스는 stdout redirect 없이 포그라운드 or `cmd /c start`로 실행

### 파일 위치
- `C:\Users\jjw30\start-claude-telegram.bat` — 메인 시작 스크립트
- `C:\Users\jjw30\scripts\telegram-notify.ps1` — 즉시 알림
- `C:\Users\jjw30\scripts\telegram-notify-delayed.ps1` — 지연 알림

**Why:** 재시작 자동화에서 반복 발생 가능한 문제. cmd.exe + PowerShell 혼용 시 항상 `-File` 방식 사용할 것.
**How to apply:** 배치 파일에서 PowerShell 호출 시 인라인 `-Command` 대신 `-File` 사용. Claude 프로세스 시작 시 stdout/stderr redirect 금지.
