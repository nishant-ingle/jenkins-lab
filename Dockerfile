FROM jenkins/jenkins:lts-jdk21
# Skip the setup wizard's nag screen if desired, or keep it enabled for Lab 1
# ENV JAVA_OPTS="-Djenkins.install.runSetupWizard=false"

RUN jenkins-plugin-cli --plugins \
    workflow-aggregator \
    git \
    docker-workflow \
    docker-plugin \
    pipeline-graph-view \
    dark-theme \
    configuration-as-code
