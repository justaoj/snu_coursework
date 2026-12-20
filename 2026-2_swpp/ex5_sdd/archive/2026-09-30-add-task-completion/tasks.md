# Tasks

## 1. 기존 데이터 확장

- [x] 1.1 `prepare_database`에서 없는 `completed` 열만 기본값 0으로 추가하고, `tests/test_task_completion.py`에서 F1 스키마와 기존 행을 직접 만든 뒤 앱 생성 시 행·기본값 보존을 확인한다.

## 2. 완료와 취소

- [x] 2.1 `POST /tasks/<id>/toggle`에서 지정 항목만 양방향 전환하고 `tests/test_task_completion.py`로 완료→취소 및 303 이동을 확인한다.
- [x] 2.2 목록에 미완료·완료 텍스트와 `완료`·`완료 취소` 버튼을 표시하고 `tests/test_task_completion.py`에서 두 상태의 HTML을 확인한다.
- [x] 2.3 앱 재생성 후 상태 유지, 없는 ID의 404와 무변경, GET 변경 요청의 405를 `tests/test_task_completion.py`에서 확인한다.

## 3. 통합 검증

- [x] 3.1 지정된 conda 환경에서 `python -m pytest -q`로 M0·F1·F2 테스트 전체 통과를 확인한다.
- [ ] 3.2 사람이 브라우저에서 완료·완료 취소를 확인하고 자동 테스트와 별도로 결과를 기록한다.
