# Spec Delta

## Purpose

로컬 브라우저에서 Mini Task Board의 시작 화면에 접근하고 앱의 이름과 실습 목적을 즉시 확인할 수 있도록 기본 화면의 사용자 관찰 동작을 정의한다.

## ADDED Requirements

### Requirement: 첫 화면 표시

시스템은 `GET /` 요청에 대해 정상적인 HTML 첫 화면을 제공해야 한다(SHALL). 첫 화면에는 `Mini Task Board`를 주 제목으로, `SDD 실습용 할 일 관리 앱`을 설명으로 표시해야 한다(SHALL).

#### Scenario: 루트 경로 방문

- **WHEN** 사용자가 로컬 브라우저에서 `/`을 연다
- **THEN** 정상 응답의 첫 화면에 `Mini Task Board` 주 제목과 `SDD 실습용 할 일 관리 앱` 설명이 보인다

### Requirement: 첫 화면의 기본 스타일

시스템은 첫 화면에 로컬에서 제공하는 CSS를 적용하여 제목과 설명을 읽기 쉽게 표시해야 한다(SHALL).

#### Scenario: 로컬 스타일 적용

- **WHEN** 사용자가 `/` 첫 화면을 불러온다
- **THEN** 외부 스타일 서비스 없이 제공되는 CSS가 화면에 적용된다
