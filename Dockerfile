FROM grafana/grafana:11.6.0

USER root
COPY src/provisioning /etc/grafana/provisioning
COPY src/logo.png /usr/share/grafana/public/img/grafana_icon.svg
COPY src/logo.png /usr/share/grafana/public/img/fav32.png
USER grafana

EXPOSE 3000

HEALTHCHECK --interval=15s --timeout=5s --retries=5 CMD wget -q --spider http://localhost:3000/api/health || exit 1
