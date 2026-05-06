# Claude Code 환경 설정 상세

## settings.json 위치
`C:\Users\jjw30\.claude\settings.json`

## 백업 파일
- **백업**: `C:\Users\jjw30\.claude\settings.backup.json`
- **변경이력**: `C:\Users\jjw30\.claude\settings-changelog.md`

## Stop 훅 복구용 JSON

```json
"hooks": {
  "Stop": [
    {
      "matcher": "",
      "hooks": [
        {
          "type": "command",
          "command": "powershell -NoProfile -WindowStyle Hidden -Command \"(New-Object System.Media.SoundPlayer 'C:/Windows/Media/notify.wav').PlaySync()\" < /dev/null"
        }
      ]
    }
  ]
}
```

포맷 주의사항:
- 구버전 `[{"type":"command","command":"..."}]`은 현재 Claude Code에서 **무시됨**
- 반드시 `matcher` + 중첩 `hooks` 배열 구조 사용
- `< /dev/null` — stdin JSON 충돌 방지
- `-WindowStyle Hidden` — PowerShell 창 팝업 방지

## 알림음 변경

command에서 파일명만 교체:
```
'C:/Windows/Media/[파일명]'
```

추천: `ding.wav`(짧음), `chimes.wav`(차임벨), `notify.wav`(현재), `tada.wav`(완료)

전체 목록: `C:\Windows\Media\` — Alarm01~10, Ring01~10, Windows Notify/Logon/Exclamation
