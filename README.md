# learn-openapi

[![ci](https://github.com/minjae-kim-github/learn-openapi/actions/workflows/ci.yaml/badge.svg)](https://github.com/minjae-kim-github/learn-openapi/actions/workflows/ci.yaml)

**계약 우선(Contract-first) API 개발**과 **클라우드 네이티브 배포**를
Red Hat 생태계에서 널리 쓰이는 오픈소스 도구로 직접 익혀보는 학습 프로젝트입니다.

> [!WARNING]
> 개인 학습용 프로젝트입니다. **프로덕션 환경에 적합하지 않고**,
> **Red Hat 공식 프로젝트가 아니며**, **어떠한 지원도 제공하지 않습니다.**
> 자세한 내용은 [면책 조항](#면책-조항)을 확인하세요.

## 소개

이 저장소는 코드로 남기는 학습 기록입니다. 단순히 앱을 만드는 것을 넘어,
API 우선 프로젝트가 어떻게 설계되고, 검증되고, 배포되는지를 직접 연습하는 것이 목표입니다.

- **계약 하나, 사용처 여럿.** OpenAPI 3.1 파일 하나([`api/openapi.yaml`](api/openapi.yaml))가
  백엔드, 프론트엔드 SDK, 목(mock) 서버 모두의 단일 진실 공급원(SoT)입니다.
- **재현 가능성이 기본값.** `Makefile` 하나를 진입점으로 삼고, 도구 버전을 고정하고,
  컨테이너를 사용해서 노트북, CI, 클라우드 어디서든 같은 명령이 같은 결과를 내도록 합니다.
- **공개된 의사결정.** 아키텍처 결정은 [`docs/adr/`](docs/adr/)에 ADR로 기록합니다.

이 프로젝트는 AI 어시스턴트의 도움을 받아 단계별로 만들어지고 있습니다.
AI가 도운 결과물은 작성자가 검토하지만, 여전히 오류가 있을 수 있습니다.

## 기술 스택

| 영역 | 도구 | 상태 |
|---|---|---|
| API 계약 | OpenAPI 3.1 | ✅ |
| 계약 검사(lint) | vacuum (Spectral 호환 룰셋) | ✅ |
| 목 서버 | Microcks | ✅ |
| 리버스 프록시 | HAProxy | ✅ |
| 인증·인가 | Keycloak | 🚧 |
| 백엔드 | Spring Boot 4 · Java 25 | 🚧 |
| 프론트엔드 | TanStack Start | 🚧 |
| 컨테이너 | Podman / Docker | ✅ |
| CI/CD | GitHub Actions → OpenShift Developer Sandbox | 🚧 |

✅ 동작 중 · 🚧 진행 예정

## 빠른 시작

필요한 것: Podman 또는 Docker(Compose 포함), `make`, `curl`

```bash
make            # 사용 가능한 명령 보기
make lint       # OpenAPI 계약 검사
make up         # 로컬 인프라 실행 (Microcks, HAProxy)
make mock       # 계약을 Microcks에 등록
curl -s localhost:8000/api/products
make down       # 전체 종료
```

| 서비스 | 주소 |
|---|---|
| API (프록시 경유) | http://localhost:8000/api |
| Microcks 관리 화면 | http://localhost:8585 |

## 저장소 구조

```
api/        OpenAPI 계약과 lint 룰셋 (단일 진실 공급원)
deploy/     Compose 파일과 서비스 설정 (HAProxy, Keycloak)
server/     Spring Boot 백엔드 (예정)
web/        TanStack Start 프론트엔드 (예정)
docs/adr/   아키텍처 의사결정 기록(ADR)
```

## 기여

혼자 진행하는 학습 프로젝트지만, 이슈를 통한 피드백은 언제든 환영합니다.
커밋은 [DCO(Developer Certificate of Origin)](https://developercertificate.org/)를 따릅니다.
`git commit -s`로 서명해 주세요.

## 면책 조항

이 프로젝트는 **교육 목적으로만** "있는 그대로(AS IS)" 제공되며,
명시적이든 묵시적이든 어떠한 종류의 보증이나 조건도 없습니다.
프로덕션 사용을 의도하지 않았습니다.

학습을 위해 설정을 의도적으로 단순화했습니다(예: 로컬 전용 기본 계정 정보).
이러한 설정을 실제 환경에 재사용하지 마세요.
이 프로젝트의 사용으로 발생하는 어떠한 손해나 손실에 대해서도 작성자는 책임을 지지 않습니다.
자세한 내용은 [Apache License 2.0](LICENSE)의 제7조(보증의 부인)와 제8조(책임의 제한)를 참고하세요.

## 법적 고지에 관한 안내

이 README의 면책 조항, 상표 고지, 라이선스 안내는
**정보 제공을 위한 요약이며 법률 자문이 아닙니다.**

- 작성자와 이 프로젝트 작업을 도운 AI 어시스턴트는 모두 법률 전문가가 아닙니다.
  이 안내문을 포함해 AI가 작성을 도운 문구는 부정확하거나
  특정 국가의 법률에 맞지 않을 수 있습니다.
- 이 README 자체는 법적 구속력을 갖는 계약이 아닙니다.
  법적 효력을 갖는 이용 조건은 [LICENSE](LICENSE) 파일(Apache License 2.0 영문 원문)에 있으며,
  README의 설명과 LICENSE의 내용이 다를 경우 LICENSE가 우선합니다.
- AI 어시스턴트와 그 제공자는 이 프로젝트의 저작자나 당사자가 아니며,
  이 프로젝트와 그 내용에 대해 어떠한 보증도 제공하지 않습니다.
- 법적 판단이 필요한 상황이라면 해당 지역의 자격을 갖춘 법률 전문가와 상담하세요.

## 상표

이 프로젝트는 Red Hat, Inc.와 제휴 관계가 아니며, Red Hat의 후원이나 보증을 받지 않았습니다.

Red Hat 및 OpenShift는 미국 및 기타 국가에서 Red Hat, Inc. 또는 그 자회사의 상표 또는 등록 상표입니다.
Java는 Oracle 및/또는 그 계열사의 등록 상표입니다.
Kubernetes는 The Linux Foundation의 등록 상표입니다.
기타 모든 상표는 해당 소유자의 자산입니다.
제품 및 프로젝트 이름은 호환성과 사용 방법을 설명하는 용도로만 사용합니다.

## 라이선스

[Apache License 2.0](LICENSE)에 따라 배포됩니다.
