# Use the official Ruby image
FROM ruby:3.4.13

# Install dependencies

RUN apt-get update -qq && apt-get install -y build-essential libpq-dev nodejs gdal-bin python3 python3-pip python3-pillow

# Set the working directory
WORKDIR /home/galaxy_game

# Install Bundler
RUN gem install bundler

# Copy the Gemfile and Gemfile.lock into the container
COPY ./galaxy_game/Gemfile ./galaxy_game/Gemfile.lock /home/galaxy_game/

# Install gems
RUN bundle install

# Copy the rest of the application code into the container
ADD ./galaxy_game /home/galaxy_game

# Install Yarn
# -------------------------------------------------------------------------------------------------
RUN curl -fsSL https://dl.yarnpkg.com/debian/pubkey.gpg | gpg --dearmor -o /etc/apt/trusted.gpg.d/yarn.gpg && \
    echo "deb [signed-by=/etc/apt/trusted.gpg.d/yarn.gpg] https://dl.yarnpkg.com/debian/ stable main" | tee /etc/apt/sources.list.d/yarn.list && \
    apt-get update && apt-get install -y yarn && \
    yarn install --check-files

# Copy entrypoint script
COPY docker-entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

# Create non-root user for security
RUN useradd -m -u 1000 rails && chown -R rails:rails /home/galaxy_game

# Switch to non-root user
USER rails

# Set entrypoint
ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]

# Expose port 3000 to the Docker host
EXPOSE 3000