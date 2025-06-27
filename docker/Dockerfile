FROM odoo:17

# Switch to root para instalar utilidades
USER root

# pg_isready ya viene con postgresql-client en Debian, pero por si acaso:
RUN apt-get update \
 && apt-get install -y postgresql-client \
 && rm -rf /var/lib/apt/lists/*

# Copiamos entrypoint que inicializa la BD si está vacía
COPY docker/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

USER odoo
ENTRYPOINT ["/entrypoint.sh"]
CMD ["odoo"]
