FROM ruby:3.4-alpine

RUN apk upgrade --no-cache && apk add --no-cache make gcc musl-dev patch

RUN bundle config --global frozen 1 && bundle config --global without development

COPY Gemfile Gemfile.lock /usr/src/app/

WORKDIR /usr/src/app

RUN bundle install

COPY . /usr/src/app/

EXPOSE 5000

CMD ["./atlas.rb"]
