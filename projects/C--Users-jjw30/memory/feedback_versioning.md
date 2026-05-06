---
name: SMPS Design 버전관리 규칙
description: SMPS Design 프로젝트에서 반드시 버전을 관리해야 함. 변경 시 PROJECT_STATUS.md Changelog + index.html 헤더 동시 업데이트
type: feedback
originSessionId: 445410fa-7998-4600-88cc-ea16d923f701
---
SMPS Design 프로젝트는 반드시 버전관리를 해야 한다.

**Why:** 사용자가 명시적으로 v0.01부터 버전 추적을 요청함. 변경 이력 없이 작업하면 어떤 시점에 뭐가 바뀌었는지 추적 불가.

**How to apply:**
- 기능 추가/버그 수정 작업 완료 시 아래 2곳 동시 업데이트:
  1. `smps_transformer_agent/PROJECT_STATUS.md` — Changelog 섹션에 버전 + 변경 내용
  2. `index.html` — 헤더 subtitle (`SMPS Design Tool · vX.XX`)
- 버전 형식: `v0.XX` (소수점 두 자리, 0.01 단위 증분)
- 커밋 메시지에도 버전 포함 권장
