FROM searxng/searxng:latest
COPY settings.yml /etc/searxng/settings.yml
RUN sed -i 's/TRACKER_PATTERNS.init()/return True/' /usr/local/searxng/searx/plugins/tracker_url_remover.py
