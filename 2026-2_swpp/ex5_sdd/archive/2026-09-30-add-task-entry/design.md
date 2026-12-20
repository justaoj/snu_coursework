# Design

## Context

M0의 `create_app(test_config=None)`과 `GET /` 화면을 확장한다. 기존 앱에는 데이터베이스와 할 일 모델이 없으며, `app-shell`의 제목·설명·CSS는 유지한다.

## Goals / Non-Goals

**Goals:** 제목을 서버에서 검증하고 SQLite에 저장하며, 동일 DB를 사용하는 앱 재생성 후에도 최근 등록 순 목록을 제공한다.

**Non-Goals:** 완료 상태나 필터를 F1에서 만들지 않는다. 이는 후속 단계의 기능을 금지하지 않는다.

## Decisions

### 앱 진입점과 저장소

- 프로젝트 루트 `app.py`의 `create_app(test_config=None)`을 유지한다. 기본 DB 경로는 프로젝트의 `instance/tasks.db`이고 `app.config['DATABASE']`로 교체할 수 있다. 테스트 설정을 먼저 적용하고 필요한 테이블을 준비한다. import만으로 실제 DB를 생성하지 않는다.
- F1 테이블은 `tasks(id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT NOT NULL)`이다. `CREATE TABLE IF NOT EXISTS`로 새 DB를 준비하고 기존 행을 보존한다. 기동 시 스키마를 확인해 필요한 열만 보완한다. 기본 DB 대신 테스트용 `tmp_path` DB를 주입할 수 있다.
- 대안인 메모리 저장은 앱 재시작 후 유지 요구사항을 만족하지 못하므로 사용하지 않는다.

### HTTP 인터페이스

- `GET /`: 등록 폼과 최근 등록 순 목록을 포함한 HTML을 `200`으로 반환한다. 정렬은 단조 증가하는 `id DESC`로 정한다.
- `POST /tasks`: form의 `title`을 Python `str.strip()`으로 정리하고 `len()` 기준 1~100자를 검사한다. 유효하면 바인딩 파라미터로 저장하고 `303 See Other`로 전체 목록 `/`에 이동한다. 무효하면 HTML 오류 화면과 `400`을 반환하며 저장하지 않는다.
- 템플릿의 자동 이스케이프를 유지해 사용자 제목을 HTML 텍스트로 안전하게 표시한다. 외부 서비스나 프런트엔드 빌드 도구는 추가하지 않는다.
- 대안인 브라우저 전용 검증은 직접 `POST` 요청을 막지 못하므로 서버 검증을 선택한다.

### 테스트

- `tests/test_task_entry.py`는 `tmp_path`의 DB를 주입한다. trim, 경계 길이, 오류와 무저장, 중복, 최신 등록 순, 빈 목록, 앱 재생성 후 유지, HTML escape를 검증한다. 기존 `tests/test_shell.py`도 통과해야 한다.

## Risks / Trade-offs

- [F1의 단순 테이블이 F2에서 확장될 수 있음] → 기동 시 기존 행을 보존하는 열 추가 방식을 사용한다.
- [기본 instance DB에 실습 데이터가 남을 수 있음] → 자동 테스트는 임시 DB만 사용하고 실제 데이터를 삭제하지 않는다.

## Migration Plan

새 DB는 앱 생성 시 테이블을 준비한다. 기존 M0에는 저장 데이터가 없다. 이미 존재하는 `tasks` 테이블은 덮어쓰지 않는다.
