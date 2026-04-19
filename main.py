from datetime import datetime
from dataclasses import dataclass
from typing import List

@dataclass
class Data:
    id: int
    name: str
    age: int
    created_at: datetime

class Pipeline:
    def __init__(self):
        self.data = []

    def add_data(self, data: Data):
        self.data.append(data)

    def process_data(self):
        processed_data = []
        for d in self.data:
            processed_data.append({
                'id': d.id,
                'name': d.name.upper(),
                'age': d.age,
                'created_at': d.created_at.strftime('%Y-%m-%d %H:%M:%S')
            })
        return processed_data

class DataLoader:
    def __init__(self):
        self.pipeline = Pipeline()

    def load_data(self, data_list: List[Data]):
        for data in data_list:
            self.pipeline.add_data(data)

    def get_processed_data(self):
        return self.pipeline.process_data()

class DataTransformer:
    def __init__(self):
        self.data_loader = DataLoader()

    def load_and_transform_data(self, data_list: List[Data]):
        self.data_loader.load_data(data_list)
        return self.data_loader.get_processed_data()

data_list = [
    Data(1, 'John Doe', 30, datetime(2022, 1, 1)),
    Data(2, 'Jane Doe', 25, datetime(2022, 1, 2)),
    Data(3, 'Bob Smith', 40, datetime(2022, 1, 3))
]

data_transformer = DataTransformer()
processed_data = data_transformer.load_and_transform_data(data_list)

for data in processed_data:
    print(data)

class DataSaver:
    def __init__(self):
        self.data_transformer = DataTransformer()

    def save_data(self, data_list: List[Data]):
        processed_data = self.data_transformer.load_and_transform_data(data_list)
        with open('data.txt', 'w') as f:
            for data in processed_data:
                f.write(str(data) + '\n')

data_saver = DataSaver()
data_saver.save_data(data_list)