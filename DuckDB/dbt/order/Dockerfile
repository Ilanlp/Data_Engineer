FROM python:3.9

WORKDIR app

RUN pip install dbt-duckdb==1.8.3

RUN mkdir /root/.dbt
COPY profiles.yml /root/.dbt/profiles.yml

RUN mkdir order

WORKDIR order

COPY dbt_project.yml dbt_project.yml
COPY models models
COPY seeds seeds
COPY macros macros
COPY tests tests