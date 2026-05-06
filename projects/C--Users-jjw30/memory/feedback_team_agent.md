---
name: 팀 에이전트 자율 사용
description: 파일 수정/코드 작성 포함 작업 시 사용자 요청 없이도 팀 에이전트(Coder+DA+Reviewer) 자율 구성
type: feedback
originSessionId: 804d122e-9614-4f0a-bf2e-6177f214aec8
---
파일 수정이나 코드 작성이 포함된 작업에서는 사용자가 별도로 요청하지 않아도 상황에 맞게 팀 에이전트를 구성한다.

**Why:** 단일 에이전트가 만들고 검증하면 맹점이 생김. 사용자가 매번 "팀 에이전트 써라"라고 지시하는 것은 비효율적.

**How to apply:**
- 단순 질문/검색 → 단일 처리
- 파일 수정/코드 작성 포함 → Coder + Devil's Advocate 최소 구성
- 복잡한 작업 (다수 파일 수정, 아키텍처 변경) → Coder + Devil's Advocate + Reviewer 풀 구성
