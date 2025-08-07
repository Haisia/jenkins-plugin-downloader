## 젠킨스 플러그인 다운로더

> 젠킨스 `docker image` 와 </br>
> 오픈 소스 `jenkins plugin installation manager tool` 을 활용 하여 </br>
> 젠킨스 플러그인을 의존성을 포함 하여 간편하게 다운로드 하는 것을 목표로 합니다.

### 버전 정보 및 링크
- jenkins base image: jenkins/jenkins:2.522-jdk17 (https://hub.docker.com/r/jenkins/jenkins)
- jenkinsci/plugin-installation-manager-tool: 2.13.2 (https://github.com/jenkinsci/plugin-installation-manager-tool/releases)

### 설치 방법
아래 두 방법중 한 가지를 선택 하여 `docker image` 를 얻을 수 있습니다.
```shell
# 이미지 직접 빌드 하기
# 프로젝트 루트 경로에서
docker build -t jenkins-plugin-downloader .

# 빌드 된 이미지 docker hub 에서 pull 하기
# https://hub.docker.com/repository/docker/wnsgur13579/jenkins-plugin-downloader/general
docker pull wnsgur13579/jenkins-plugin-downloader:latest
```

### 사용 방법
1. 필요한 `plugins` 목록을 작성 합니다. `./plugins.txt` 가 예시 입니다. (사용 가능한 `plugin` 은 https://plugins.jenkins.io/ 에서 확인 할 수 있습니다.)
2. 아래의 규칙으로 `docker container`를 실행 합니다.
``` shell
# 작성한 plugins.txt 를 /opt/jenkins-plugin-downloader/plugins.txt 와 binding mount 할 것.
# ./output 과 컨테이너 내부의 /opt/jenkins-plugin-downloader/output 과 binding mount 할 것.
# 예시.
docker run --rm \ 
  -v ./output:/opt/jenkins-plugin-downloader/output \
  -v ./plugins.txt:/opt/jenkins-plugin-downloader/plugins.txt \
  jenkins-plugin-downloader
```
3. `./output` 경로에 결과물이 생성됩니다. 