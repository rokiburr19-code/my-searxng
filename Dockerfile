FROM searxng/searxng:latest
COPY settings.yml /etc/searxng/settings.yml
RUN sed -i 's/TRACKER_PATTERNS.init()/return True/' /usr/local/searxng/searx/plugins/tracker_url_remover.py \
    && rm -rf /usr/local/searxng/searx/plugins/__pycache__/tracker_url_remover* \
    && sed -i 's/self.load()/pass/' /usr/local/searxng/searx/data/tracker_patterns.py \
    && rm -rf /usr/local/searxng/searx/data/__pycache__/tracker_patterns*
    
