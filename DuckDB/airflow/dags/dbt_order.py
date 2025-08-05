from airflow import DAG
from airflow.utils.dates import days_ago
from airflow.operators.docker_operator import DockerOperator
from docker.types import Mount

models = [
    'silver/product',
    'silver/transaction',
    'gold/avg_quantity_per_customer',
    'gold/avg_product_revenu',
    'gold/avg_quantity_per_category'
]

with DAG(
    dag_id='dbt_order',
    tags=['docker', 'dbt', 'datascientest'],
    default_args={
        'owner': 'airflow',
        'start_date': days_ago(0, minute=1),
    },
    catchup=False
) as dag:

    t_model = {}
    for model in models:
        model_name = model.replace("/", "-") 
        model_path = model
        t_model[model_name] = DockerOperator(
            task_id=f'{model_name}',
            image='dbt-order',
            container_name=f'dbt-order-{model_name}',
            auto_remove=True,
            command=f'dbt run --target prod --select models/{model_path}.sql',
            mounts=[
                Mount(
                    source='/home/ubuntu/review/dbt/order/data',
                    target='/app/order/data',
                    type='bind'
                )
            ]
        )

    t_model['silver-transaction'] >> t_model['gold-avg_quantity_per_customer']
    [ t_model['silver-transaction'], t_model['silver-product'] ] >> t_model['gold-avg_quantity_per_category']
    [ t_model['silver-transaction'], t_model['silver-product'] ] >> t_model['gold-avg_product_revenu']