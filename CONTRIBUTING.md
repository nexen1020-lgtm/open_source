# 기여 가이드 (CONTRIBUTING)

Howdy + 랜덤 표정 챌린지 프로젝트에 기여하는 방법이다. 팀원과 외부 기여자 모두 이 규칙을 따른다.

## 1. 브랜치 규칙

```
main  ← 최종 배포본 (dev에서만 머지)
 └ dev  ← 개발 통합 브랜치 (기본 브랜치)
    └ feature/<작업명>  ← 각자 작업
```

- 작업은 항상 **최신 dev에서** feature 브랜치를 만들어 시작한다.
  ```bash
  git fetch origin
  git checkout -b feature/<작업명> origin/dev
  ```
- 브랜치 이름 예: `feature/challenge`, `feature/docs-readme`, `feature/ci`
- main, dev에 직접 push하지 않는다. 반드시 PR로 머지한다.
- 원본 태그(v2.6.1) 등 dev가 아닌 곳에서 시작한 브랜치는 dev와 충돌한다. 필요한 파일만 dev 기준 새 브랜치로 옮긴다.
  ```bash
  git checkout -b feature/<새이름> origin/dev
  git checkout <옛 브랜치> -- <가져올 파일>
  ```

## 2. 커밋 메시지

`<종류>: <무엇을 했는지>` 형식. 한 커밋에는 한 가지 일만 담는다.

| 종류 | 쓰는 경우 | 예 |
|---|---|---|
| `feat` | 기능 추가 | `feat: add expression challenge (challenge.py)` |
| `fix` | 버그 수정 | `fix: ignore frames with two faces` |
| `docs` | 문서 | `docs: add WSL2 webcam setup` |
| `test` | 테스트 | `test: add EAR/MAR unit tests` |
| `ci` | GitHub Actions | `ci: cache docker layers` |
| `chore` | 그 외 (설정, 정리) | `chore: update .dockerignore` |

## 3. Pull Request

1. feature 브랜치를 push하고 **base: dev** 로 PR을 연다.
2. 라벨을 하나 이상 붙인다.

   | 라벨 | 대상 |
   |---|---|
   | `docker` | Dockerfile, docker-compose, 배포 |
   | `challenge` | src/challenge.py, 표정 판정 |
   | `integration` | compare.py, pam.py, config.ini 연동 |
   | `docs` | 문서 |
   | `test` | 테스트, CI |

3. PR 설명에 **무엇을, 왜** 바꿨는지와 **어떻게 확인했는지**(테스트, 웹캠 시연 여부)를 적는다.
4. **CI가 ✅(초록 체크)일 때만 머지한다.** CI가 ❌이면 고친 뒤 같은 브랜치에 다시 push한다.
5. 리뷰 승인은 필수가 아니다(팀 합의). 대신 머지 전에 팀 채팅에 PR 링크를 공유한다.
6. AI 도구(Claude Code 등)로 작성한 코드·문서는 PR 설명에 그 사실을 적는다.

## 4. 로컬 개발 환경 (Docker)

설치 방법은 [docs/setup.md](docs/setup.md) 참고.

```bash
docker compose run --rm test   # 테스트 (웹캠 필요 없음, 모든 OS)
docker compose run --rm demo   # 데모 (웹캠 필요, Linux 호스트 또는 WSL2 + usbipd)
```

- `src/` 를 바꿨으면 데모 전에 이미지를 다시 빌드한다: `docker compose build`
- 테스트(`docker compose run --rm test`)는 저장소 폴더를 그대로 연결하므로 다시 빌드하지 않아도 된다.
- PR을 올리기 전에 로컬에서 테스트가 모두 통과하는지 확인한다.

## 5. 코드 작성 규칙

### 바꾸면 안 되는 약속
- 표정 챌린지 인터페이스: `challenge.run(cap, n=2, timeout=5.0, hold=3) -> bool`
  - `cap` 은 cv2.VideoCapture 호환 객체 (compare.py가 `video_capture.internal` 을 넘김)
  - `True` = 통과
- 챌린지 실패 시 compare.py 종료 코드는 **14**
- `[challenge]` 설정 키: `enabled`, `count`, `timeout`, `hold_frames`

### 파일별 주의
| 파일 | 규칙 |
|---|---|
| `src/pam.py` | pam-python(**python 2.7**)으로 실행된다. f-string, `print(..., file=)` 등 python3 전용 문법 금지. 사용자 메시지는 영어 |
| `src/compare.py` | python3. 원본 Howdy 코드는 최소한으로만 수정 |
| `src/config.ini` | 새 설정은 코드에서 `fallback=` 을 지정해 읽는다 (설정이 없어도 에러 없게) |
| `Dockerfile` | 컨테이너 안 PAM만 바꾼다. 호스트 시스템을 바꾸는 설정 금지 |

### 테스트
- 새 기능에는 **카메라 없이 도는** 테스트를 `tests/test_*.py` 로 추가한다.
- 웹캠이 필요한 확인은 PR 설명에 수동 테스트 결과로 적는다.

## 6. 이슈

- 버그, 할 일은 GitHub Issues에 올리고 위 라벨을 붙인다.
- 버그 제보에는 실행 환경(OS, 웹캠, Docker 버전), 실행한 명령, 출력(종료 코드 포함)을 적는다.

## 7. 라이선스

- 이 저장소에 기여한 코드는 원본 Howdy와 같은 **MIT License** 로 배포된다.
- 새 외부 라이브러리나 모델을 추가하면 [NOTICE](NOTICE) 에 출처와 라이선스를 함께 적는다.
- dlib 68점 모델처럼 이용 제한이 있는 파일은 저장소에 직접 넣지 않고 빌드 때 내려받는다.
