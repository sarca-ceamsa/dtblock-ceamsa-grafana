FROM grafana/grafana:latest

USER root
COPY src/provisioning /etc/grafana/provisioning
COPY src/logo.png /usr/share/grafana/public/img/grafana_icon.svg
COPY src/logo.png /usr/share/grafana/public/img/fav32.png
USER grafana

EXPOSE 3000
