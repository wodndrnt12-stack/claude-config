---
name: NotebookLM 리서치 워크플로우
description: NotebookLM MCP 기본 리서치 파이프라인 — 커스텀 프롬프트 + S~F 랭크 검증 + B 미만 필터링. 상세 규칙은 ~/.claude/refs/nlm-prompt-templates.md
type: reference
originSessionId: 4c998ddf-4472-4227-bd4f-825604e350c8
---
NotebookLM MCP 리서치 워크플로우가 `~/.claude/refs/nlm-prompt-templates.md`에 확정됨 (2026-05-06).
**Why:** NotebookLM 기본 출력 퀄리티가 낮아서 커스텀 프롬프트 + 팀 에이전트 교차 검증 파이프라인 구축.
**How to apply:** 리서치 요청 시 해당 파일 참조. 일반 리서치는 커스텀 프롬프트만, "검증" 요청 시 풀 파이프라인 실행.
