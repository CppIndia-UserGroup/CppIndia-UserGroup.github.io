# Ruby 3.3: the github-pages gem pins Jekyll 3.9.x, which needs the `csv`
# library that Ruby 3.4+ (used by jekyll/jekyll:latest) no longer bundles.
FROM ruby:3.3

# Set the working directory inside the container
WORKDIR /srv/jekyll

# Install the bundler version that Gemfile.lock was created with
RUN gem install bundler -v 2.4.12

# Install the bundle
COPY Gemfile Gemfile.lock ./

RUN bundle install

# Expose port 4000 (Jekyll's default server port)
EXPOSE 4000

# Start the Jekyll server when the container runs
CMD ["bundle", "exec", "jekyll", "serve", "--host", "0.0.0.0"]
