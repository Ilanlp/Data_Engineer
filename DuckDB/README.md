##installation 

sudo apt-get update
sudo apt-get install -y python3.8-venv
mkdir -p duckdb/practice
cd duckdb/practice
python3 -m venv venv

#recuperer données
wget https://dst-de.s3.eu-west-3.amazonaws.com/duckdb/practice/data.tar
tar xvf data.tar
rm data.tar

#DBT
dbt init order
wget https://dst-de.s3.eu-west-3.amazonaws.com/duckdb/dbt/orders.json -P data/dev/bronze