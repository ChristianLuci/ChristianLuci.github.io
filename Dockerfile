# Local preview only. Keep the versions in step with .github/workflows/deploy.yml.
FROM golang:1.27.4

ARG HUGO_VERSION=0.171.2
ARG DART_SASS_VERSION=1.108.2

RUN curl -sL "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_extended_${HUGO_VERSION}_linux-amd64.tar.gz" \
      | tar xz -C /usr/local/bin hugo \
 && curl -sL "https://github.com/sass/dart-sass/releases/download/${DART_SASS_VERSION}/dart-sass-${DART_SASS_VERSION}-linux-x64.tar.gz" \
      | tar xz -C /opt

ENV PATH="/opt/dart-sass:${PATH}"
WORKDIR /src
EXPOSE 1313
CMD ["hugo", "server", "--bind", "0.0.0.0", "-D", "--poll", "700ms"]
