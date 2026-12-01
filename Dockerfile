FROM ubuntu:26.04@sha256:d66b366dac61b575bee2aef07e9c26e8070096fbe84a3d4d3eb0da069b5d76db

# gawk  5.3.2
# jq   v1.8.1
# bats v1.13.0

RUN apt-get update                                                              && \
    apt-get install --assume-yes --no-install-recommends gawk jq bats locales   && \
    sed --in-place '/en_US.UTF-8/s/^# //g' /etc/locale.gen                      && \
    locale-gen                                                                  && \
    apt-get purge --auto-remove --assume-yes                                    && \
    apt-get clean                                                               && \
    rm --recursive --force /var/lib/apt/lists/*

ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US:en
ENV LC_ALL=en_US.UTF-8

WORKDIR /opt/test-runner
COPY . .
ENV BATS_RUN_SKIPPED=true
ENTRYPOINT ["/opt/test-runner/bin/run.sh"]
