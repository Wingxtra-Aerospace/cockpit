# Wingxtra Cockpit

Wingxtra Cockpit is Wingxtra Aerospace's build of [Cockpit](https://github.com/bluerobotics/cockpit), the ground
control station created by Blue Robotics, packaged as a [FlightOS](https://github.com/Wingxtra-Aerospace/FlightOS)
extension.

It is Cockpit 1.19.0 with Wingxtra names and artwork. Cockpit's features, settings and
[documentation](https://blueos.cloud/cockpit/docs) apply unchanged.

## Install

Install **Wingxtra Cockpit** from the FlightOS extension store and open it from the FlightOS sidebar. It replaces
Blue Robotics' Cockpit, so uninstall that one if it is installed.

## Source and licence

Cockpit is licensed under AGPL-3.0-only or the Cockpit Custom licence (see [LICENSE.md](LICENSE.md)). The source
of every Wingxtra Cockpit release is the matching `v*` tag of
[Wingxtra-Aerospace/cockpit](https://github.com/Wingxtra-Aerospace/cockpit); Wingxtra's changes are on the
`wingxtra/1.19` branch. Wingxtra Cockpit is versioned on its own, starting at 1.0.0.

## Development

```bash
yarn install
yarn build
docker build --build-arg VERSION=0.0.0-dev -t wingxtra-cockpit:dev .
```

Pushing a `v*` tag publishes `ghcr.io/wingxtra-aerospace/cockpit:<version>` for the store
(`.github/workflows/flightos.yml`).
