FROM python:3.10-slim

ENV LANG C.UTF-8
ENV LC_ALL C.UTF-8

RUN apt-get update && apt-get install -y \
    git gcc g++ \
    libxml2-dev libxslt1-dev \
    libldap2-dev libsasl2-dev \
    libssl-dev libjpeg-dev \
    libpq-dev libffi-dev \
    nodejs npm \
    wkhtmltopdf \
    postgresql-client \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir \
    babel chardet decorator docutils freezegun \
    gevent greenlet idna Jinja2 lxml MarkupSafe \
    num2words passlib Pillow polib psutil \
    psycopg2-binary python-dateutil pytz pyusb \
    qrcode reportlab requests urllib3 vobject \
    Werkzeug xlrd XlsxWriter zeep

WORKDIR /opt/odoo

CMD ["python3", "/opt/odoo/odoo-bin", "-c", "/etc/odoo/odoo.conf"]
