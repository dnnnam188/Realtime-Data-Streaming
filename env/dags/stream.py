import requests
import json
import time
import logging
from datetime import datetime
from confluent_kafka import Producer
from airflow import DAG
from airflow.operators.python import PythonOperator

default_args = {
    'owner': 'namdoan',
    'start_date': datetime(2025, 1, 25, 17, 30) 
}

url = 'https://randomuser.me/api/'

def get_data(url):
    response = requests.get(url)
    data = response.json()
    return data

def format_data(data):
    formatted_data = {}
    formatted_data['Gender'] = data['gender']
    formatted_data['First_name'] = data['name']['first']
    formatted_data['Last_name'] = data['name']['last']
    formatted_data['Location'] = str(data['location']['street']['number']) + ' ' + data['location']['street']['name']
    formatted_data['City'] = data['location']['city']
    formatted_data['State'] = data['location']['state']
    return formatted_data

def stream_data():
    producer = Producer({'bootstrap.servers': 'broker:29092'})
    curr_time = time.time()

    while True:
      if time.time() > curr_time + 60:
        break
      try:
        data = get_data(url)
        formatted_data = format_data(data['results'][0])
        print("Data sent: {formatted_data}")
        producer.produce('infomation_humman', json.dumps(formatted_data).encode('utf8'))
        print(f"Success")
        time.sleep(1)
      except Exception as e:
        logging.error(f'An error :{e}')
        continue
      producer.flush()

# stream_data()

with DAG('streaming_info_human', default_args=default_args, schedule_interval='@daily', catchup = False) as dag:
    stream_data = PythonOperator(
        task_id='stream_human_data',
        python_callable=stream_data
    )
