# Tasks

## 1. SQLite 저장

- [x] 1.1 `create_app(test_config=None)`에서 설정 적용 후 기본 `instance/tasks.db` 또는 주입된 `DATABASE`에 `tasks(id, title)` 테이블을 안전하게 준비하고, 임시 DB에서 앱을 재생성해 기존 행 보존을 확인한다.

## 2. 등록과 목록

- [x] 2.1 `POST /tasks`에 서버 측 trim·1~100자 검증, 303 성공 이동, 400 HTML 오류와 무저장을 구현하고 `tests/test_task_entry.py`에서 빈 값·공백·1자·100자·101자를 POST로 확인한다.
- [x] 2.2 `GET /`에 등록 폼과 최신 등록 순 목록 및 빈 목록 문구를 추가하고, `tests/test_task_entry.py`에서 중복·정렬·빈 목록·HTML escape를 확인한다.
- [x] 2.3 임시 DB를 재사용하는 앱 재생성 후 등록 항목 유지를 `tests/test_task_entry.py`로 확인한다.

## 3. 통합 검증

- [x] 3.1 지정된 conda 환경에서 `python -m pytest -q`로 M0와 F1 테스트 전체 통과를 확인한다.
- [ ] 3.2 사람이 브라우저에서 F1 등록·목록·오류 표시를 확인하고 자동 테스트와 별도로 결과를 기록한다.
