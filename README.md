# GreenMushroom Bot Setup

회사 PC에서 Claude Code + 텔레그램 봇 연결 원클릭 설정.

## 선행 조건
1. Node.js LTS 설치 (nodejs.org)
2. `npm install -g @anthropic-ai/claude-code`
3. `claude` 실행 → 브라우저 인증 완료

## 설치
```powershell
git clone https://github.com/wodndrnt12-stack/claude-config.git
cd claude-config
.\setup.ps1
```

## 실행
```powershell
cc-connect
```
또는 재부팅하면 자동 시작.

## 참고
- 토큰이 포함되어 있으므로 반드시 Private repo 유지
- instant_reply가 불안정하면 main 빌드로 교체 필요
