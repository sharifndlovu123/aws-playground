# using image from aws. or use your own. fetching image
FROM public.ecr.aws/lambda/python:3.12


COPY function/function.py function/requirements.txt /var/task/

RUN python3.12 -m pip install -r /var/task/requirements.txt


CMD [ "function.handle" ]