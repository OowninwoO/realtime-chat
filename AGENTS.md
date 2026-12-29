# 프로젝트 작업 규칙

이 규칙은 저장소 전체에 적용한다.

## 실행 금지

- `dart format` 등 코드 포맷 명령을 실행하지 않는다.
- `dart analyze`, `flutter analyze` 등 정적 분석 명령을 실행하지 않는다.
- `build_runner`, `flutter gen-l10n`, `flutterfire configure` 등 코드나 설정 파일을 자동 생성하는 명령을 실행하지 않는다.
- 스크립트나 자동화 도구를 통해 위 작업을 간접적으로 실행하지 않는다.

## Flutter 코드 작성

- `mounted`와 `context.mounted`를 사용하지 않는다. 비동기 작업 후에는 이미 해제됐을 수 있는 화면의 `BuildContext`나 `State`에 접근하지 않도록 코드를 구성한다.
- `Tooltip` 위젯과 `tooltip` 속성을 사용하지 않는다.
- `semanticLabel`이나 `Semantics` 위젯으로 별도 레이블을 추가하지 않는다.
