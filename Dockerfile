FROM alpine:3.19

ARG TARGETARCH
# Install simple http server
RUN apk add --no-cache wget
RUN if [ "$TARGETARCH" = "amd64" ]; then \
        wget https://github.com/TheWaWaR/simple-http-server/releases/download/v0.6.6/x86_64-unknown-linux-musl-simple-http-server -O /usr/bin/simple-http-server; \
    elif [ "$TARGETARCH" = "arm64" ]; then \
        wget https://github.com/TheWaWaR/simple-http-server/releases/download/v0.6.6/aarch64-unknown-linux-musl-simple-http-server -O /usr/bin/simple-http-server; \
    elif [ "$TARGETARCH" = "arm" ]; then \
        wget https://github.com/TheWaWaR/simple-http-server/releases/download/v0.6.6/armv7-unknown-linux-musleabihf-simple-http-server -O /usr/bin/simple-http-server; \
    else \
        echo "Unsupported architecture: $TARGETARCH"; exit 1; \
    fi

RUN chmod +x /usr/bin/simple-http-server

ARG VERSION=0.0.0
LABEL version="${VERSION}"
LABEL authors='[\
    {\
        "name": "Wingxtra Aerospace Ltd.",\
        "email": "hello@wingxtra.com"\
    }\
]'
LABEL company='{\
        "about": "Blue Robotics Cockpit, built for FlightOS by Wingxtra Aerospace",\
        "name": "Wingxtra Aerospace Ltd.",\
        "email": "hello@wingxtra.com"\
    }'
LABEL permissions='{\
  "ExposedPorts": {\
    "8000/tcp": {}\
  },\
  "HostConfig": {\
    "PortBindings": {\
      "8000/tcp": [\
        {\
          "HostPort": ""\
        }\
      ]\
    },\
    "RestartPolicy": {\
      "Name": "unless-stopped"\
    }\
  }\
}'
LABEL type="other"
LABEL tags='[\
        "vehicle-control",\
        "control-station",\
        "ground-station",\
        "navigation",\
        "joystick",\
        "mission-planning"\
    ]'
LABEL links='{\
        "github": "https://github.com/Wingxtra-Aerospace/cockpit",\
        "upstream": "https://github.com/bluerobotics/cockpit"\
    }'
LABEL readme="https://raw.githubusercontent.com/Wingxtra-Aerospace/cockpit/wingxtra/1.19/FLIGHTOS.md"
LABEL org.opencontainers.image.title="Wingxtra Cockpit"
LABEL org.opencontainers.image.source="https://github.com/Wingxtra-Aerospace/cockpit"
LABEL org.opencontainers.image.licenses="AGPL-3.0-only OR LicenseRef-Cockpit-Custom"


COPY ./dist /cockpit
ENTRYPOINT ["simple-http-server", "--index", "cockpit"]
