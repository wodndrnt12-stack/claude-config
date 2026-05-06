## 세션 로그
- [2026-05-06](sessions/2026-05-06.md) — AI 메모리 트렌드 분석, 2층 메모리 아키텍처 설계

## 프로젝트 메모리
- [사용자 프로필](user_profile.md) — 전력전자 HW 엔지니어 8년차, ISTJ, 간결한 대화체 선호, AI 자동화 관심
- [말투 피드백](feedback_tone.md) — 초성체/줄임말 금지 + 반말 금지, 존댓말 필수
- [재부팅 후 자동화 설정](project_reboot_setup.md) — Task Scheduler 교체 완료, MCP memory 검증 대기, 에이전트 9개 완성
- [RAG + text2sql 파이프라인](project_rag_pipeline.md) — 통짜 데이터 → SQL DB 구조화 → text2sql → function call → 답변 생성. 이전 세션 유실, 재구축 필요
- [텔레그램 봇 폴링 충돌](project_telegram_conflict.md) — OpenClaw + Claude Code 동일 토큰 409 충돌. A) OpenClaw 비활성화 → B) 토큰 분리 순서로 시도
- [텔레그램 배치 디버그](project_telegram_bat_fix.md) — cmd.exe+PS 인라인 파싱 깨짐, Claude stdout redirect 시 --print 모드 진입. -File 분리로 해결
- [SMPS 버전관리 규칙](feedback_versioning.md) — 변경 시 PROJECT_STATUS.md Changelog + index.html 헤더 버전 동시 업데이트 필수
- [자동 커밋/푸시 금지](../c--Users-jjw30-Desktop-AI-automation-SMPS-Design/memory/feedback_no_auto_commit.md) — 사용자가 명시적으로 요청할 때만 커밋/푸시
- [SMPS 버전별 변경 기록](../c--Users-jjw30-Desktop-AI-automation-SMPS-Design/memory/smps_version_log.md) — 롤백용 버전·커밋해시·변경내역 누적
- [데이터시트 수치 검증 규칙](../c--Users-jjw30-Desktop-AI-automation-SMPS-Design/memory/feedback_verify_datasheet.md) — 부품 수치는 AI 검색 신뢰 금지, 사용자에게 확인 질문 필수
- [AI 도구 학습 목적](user_goal_ai_mastery.md) — 전환 비용=학습 기회로 봄. 효율만 따져 말리지 말고 적극 안내
- [팀 에이전트 자율 사용](feedback_team_agent.md) — 파일 수정 포함 작업 시 자동으로 Coder+DA+Reviewer 구성
- [합리적 반박 환영](feedback_pushback.md) — 논리적 문제 있으면 근거와 함께 적극 반박할 것
- [NotebookLM 리서치 워크플로우](reference_nlm_workflow.md) — 커스텀 프롬프트 + S~F 랭크 검증 파이프라인. 상세: ~/.claude/refs/nlm-prompt-templates.md
