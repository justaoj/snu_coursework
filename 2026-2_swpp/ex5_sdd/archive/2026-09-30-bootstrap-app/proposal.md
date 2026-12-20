# Proposal

## Why

Mini Task Board의 첫 단계(M0)에서 브라우저로 확인할 수 있는 기본 화면이 필요하다. 이후 단계의 기능을 추가하기 전에 앱의 제목, 안내 문구, 간단한 스타일을 갖춘 시작점을 마련한다.

## What Changes

- `GET /`로 첫 화면을 제공한다.
- 첫 화면에 `Mini Task Board` 제목과 `SDD 실습용 할 일 관리 앱` 설명을 표시하고 로컬 CSS로 간단히 꾸민다.
- 이 화면의 응답과 표시 내용을 확인하는 기본 자동 테스트를 계획한다.
- 등록, 완료, 필터, 데이터베이스 기능은 M0 구현 범위에서 제외한다. 이후 단계의 요구사항을 영구적으로 제한하지 않는다.

## Capabilities

### New Capabilities

- `app-shell`: M0 첫 화면의 접근 경로, 제목, 설명, 기본 스타일을 정의한다.

### Modified Capabilities

없음.

## Impact

Flask의 루트 경로, Jinja 화면 템플릿, 로컬 CSS, 기본 pytest 테스트가 새로 필요하다. 현재 앱 코드와 메인 OpenSpec 명세는 없으며, 이 변경에서 외부 서비스나 프런트엔드 빌드 도구를 도입하지 않는다.
