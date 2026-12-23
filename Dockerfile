# Local preview image. Used by compose.yaml: docker compose up
FROM ruby:3.3-slim-bookworm

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential zlib1g-dev git \
    && rm -rf /var/lib/apt/lists/*

COPY docker-entrypoint.sh /usr/local/bin/

# Gems are installed into the mounted repo (vendor/, git-ignored) so the
# container can run as the host user and nothing ends up owned by root.
ENV BUNDLE_PATH=/site/vendor/bundle \
    HOME=/tmp

EXPOSE 4000 35729
WORKDIR /site

ENTRYPOINT [ "docker-entrypoint.sh" ]
CMD [ "bundle", "exec", "jekyll", "serve", "--drafts", "--livereload", "--force_polling", "-H", "0.0.0.0", "-P", "4000" ]
