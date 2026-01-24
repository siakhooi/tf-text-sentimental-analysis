info:
clean-prepare:
	rm -rf target/prepared
prepare-pandas:
	cd notebooks && papermill 01_data_preparation_pandas.ipynb ../target/notebooks/01_data_preparation_pandas.ipynb
prepare-spark:
	cd notebooks && papermill 01_data_preparation_spark.ipynb ../target/notebooks/01_data_preparation_spark.ipynb

clean-model:
	rm -rf target/models
train-keras:
	cd notebooks && papermill 02_model_training_keras.ipynb ../target/notebooks/02_model_training_keras.ipynb

clean-inference:
	rm -rf target/inference
inference-keras:
	cd notebooks && papermill 03_inference_keras.ipynb ../target/notebooks/03_inference_keras.ipynb

all-keras: clean-prepare prepare-pandas train-keras inference-keras
clean-all:
	rm -rf target
	mkdir -p target/notebooks
.PHONY: target
