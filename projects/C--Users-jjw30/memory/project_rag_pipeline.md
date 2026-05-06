---
name: RAG + text2sql 파이프라인 구축 계획
description: 통짜 데이터를 SQL DB로 구조화하고 text2sql + function call로 답변 생성하는 파이프라인 구축 (2026-04-24)
type: project
originSessionId: 9d4aa276-c670-4d13-b3d6-05d43abfa7e2
---
RAG + text2sql 파이프라인을 새로 구축해야 함. 이전 세션에서 논의했으나 코드 저장 전 재부팅으로 유실.

## 파이프라인 구조 (유튜브 댓글 참조)

1. 통짜 데이터 수집
2. AI에게 SQL DB용으로 구조화 및 요약 요청
3. DB 스키마 작성
4. text2sql 구현
5. function 작성
6. 분류 노드에서 쿼리 처리
7. function call 실행
8. 답변 생성

**Why:** MCP memory를 SQLite 기반으로 이미 구축해둔 상태이고, 이 위에 text2sql + function call 파이프라인을 올려 자연어 질의 → DB 조회 → 답변 자동화를 구현하려는 목적
**How to apply:** 다음 세션에서 이 파이프라인 구축 착수. MCP memory 서버(~/.claude/mcp-memory/)가 이미 SQLite 기반이므로 연계 가능성 검토
