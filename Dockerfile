FROM ruby:4.0.0

RUN apt-get update -qq && apt-get install -y \
  build-essential \
  libffi-dev \
  libyaml-dev \
  libvips \
  default-mysql-client \
  tzdata \
  pkg-config

WORKDIR /app

COPY Gemfile ./
RUN bundle install
COPY . .
