# Design

## Context

F1의 `tasks` 테이블에는 `id`와 `title`만 있다. 현재 명세의 등록·목록·영속성 요구사항을 유지하면서 완료 상태를 추가한다.

## Goals / Non-Goals

**Goals:** 기존 F1 DB를 데이터 손실 없이 확장하고 완료·취소를 동일한 요청 경로로 처리한다.

**Non-Goals:** 필터 조회와 상태 변경 후 필터 유지 정책은 F3에서 정한다.

## Decisions

### 데이터 구조와 마이그레이션

- `create_app(test_config=None)`에서 `DATABASE` 설정을 적용한 뒤 `PRAGMA table_info(tasks)`로 열을 확인한다. `completed`가 없으면 `ALTER TABLE tasks ADD COLUMN completed INTEGER NOT NULL DEFAULT 0`을 한 번 실행한다. 기존 `id`와 `title` 행은 유지한다.
- `completed`는 0=미완료, 1=완료로 사용한다. 대안인 새 테이블 재생성은 기존 행을 옮기는 과정에서 손실 위험이 있어 채택하지 않는다.
- 앱 시작 시 스키마를 준비하고 import만으로 DB를 변경하지 않는다. 테스트는 `tmp_path` DB를 사용한다.

### HTTP 인터페이스와 화면

- `GET /`은 각 항목의 상태 텍스트와 그 상태에 맞는 `완료` 또는 `완료 취소` 버튼을 표시한다. F1의 제목 검증·등록·목록 순서는 유지한다.
- `POST /tasks/<int:task_id>/toggle`은 지정된 항목만 원자적으로 반전하고 성공 시 `303`으로 `/`에 이동한다. 없는 ID이면 `404`를 반환하며 다른 행은 수정하지 않는다. GET은 Flask의 메서드 제한으로 `405`다.
- 대안인 GET 상태 변경은 조회 요청에서 데이터가 바뀔 수 있으므로 사용하지 않는다.

### 검증

- `tests/test_task_completion.py`에서 완료→취소, 상태 텍스트·버튼, 앱 재생성 후 상태, 없는 ID의 `404`, GET의 `405`를 확인한다.
- F1의 `id/title` 스키마와 기존 행을 임시 DB에 직접 만든 후 앱을 시작해 행 보존 및 `completed=0`을 확인한다. M0·F1 테스트도 함께 실행한다.

## Risks / Trade-offs

- [기존 DB를 반복 시작하면서 중복 열 추가 가능] → 열 존재 확인 후에만 추가한다.
- [상태 변경 중 다른 항목이 영향을 받을 가능성] → ID를 바인딩한 단일 행 UPDATE와 없는 ID 검사로 제한한다.

## Migration Plan

기존 `tasks` 행을 삭제하거나 DB를 초기화하지 않는다. 첫 앱 생성 때 열을 추가하며, 이미 추가된 DB에서는 변경 없이 계속 사용한다.
