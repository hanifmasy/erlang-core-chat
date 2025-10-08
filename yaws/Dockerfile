FROM erlang:26-slim

# 1️⃣ Install dependencies
RUN apt-get update && apt-get install -y \
    git make gcc g++ wget autoconf automake libtool \
    libpam0g-dev \
    && rm -rf /var/lib/apt/lists/*

# 2️⃣ Clone Yaws source
RUN git clone https://github.com/erlyaws/yaws.git /opt/yaws
WORKDIR /opt/yaws

# 3️⃣ Install rebar3
RUN wget https://s3.amazonaws.com/rebar3/rebar3 && \
    chmod +x rebar3 && \
    mv rebar3 /usr/local/bin/

# 4️⃣ Build Yaws using rebar3
RUN rebar3 compile && \
    rebar3 escriptize

# 5️⃣ Create required directories
RUN mkdir -p /var/yaws/www /etc/yaws /var/log/yaws

# 6️⃣ Copy web files and configuration
COPY www /var/yaws/www
COPY yaws.conf /etc/yaws/yaws.conf

# 7️⃣ Set ERL_LIBS to include Yaws build
ENV ERL_LIBS=/opt/yaws/_build/default/lib

# 8️⃣ Create startup script
RUN cat > /start-yaws.sh << 'EOF'
#!/bin/bash
set -e

echo "🚀 Starting Yaws..."
erl -noshell \
    -pa /opt/yaws/_build/default/lib/*/ebin \
    -eval "
        application:load(yaws),
        application:set_env(yaws, conf, \"/etc/yaws/yaws.conf\"),
        {ok, _} = application:ensure_all_started(yaws),
        io:format(\"✅ Yaws started and serving on port 8080~n\"),
        receive after infinity -> ok end
    "
EOF

RUN chmod +x /start-yaws.sh

EXPOSE 8080
CMD ["/start-yaws.sh"]
