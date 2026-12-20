# Tasks

## 1. 기본 실행 구조

- [x] 1.1 지정된 conda 환경의 Flask·pytest 버전을 `requirements.txt`에 기록하고, 파일 내용이 실행 환경의 패키지 버전과 일치하는지 확인한다.
- [x] 1.2 프로젝트 루트의 `app.py`에 `create_app(test_config=None)`을 구현해 Flask 앱을 반환하고 전달된 테스트 설정을 반영한다. `tests/test_shell.py`에서 앱 생성과 설정 반영을 검증하고, 모듈 import 및 팩토리 호출만으로 개발 서버가 실행되지 않는 구조인지 확인한다.

## 2. M0 첫 화면

- [x] 2.1 `GET /` 경로와 `templates/index.html`을 구현해 `Mini Task Board` 주 제목과 `SDD 실습용 할 일 관리 앱` 설명을 표시한다. `tests/test_shell.py`에서 응답의 `200 OK`, HTML 유형, 두 문구를 검증한다.
- [x] 2.2 `static/style.css`를 작성해 템플릿의 스타일시트 링크로 연결한다. `tests/test_shell.py`에서 로컬 CSS 링크, 해당 CSS 응답의 `200 OK`와 `text/css` MIME 유형을 검증한다.

## 3. M0 통합 확인

- [x] 3.1 프로젝트 루트에서 지정된 conda 환경의 `python -m pytest -q`를 실행하고 전체 테스트 통과를 확인한다.
- [ ] 3.2 프로젝트 루트에서 지정된 conda 환경의 `python -m flask --app app:create_app run --host 127.0.0.1 --port 8000`으로 서버를 실행한다. 사람이 로컬 브라우저에서 제목·설명과 실제 스타일 적용을 확인하고, 그 결과를 자동 테스트 결과와 별도로 기록한다.
