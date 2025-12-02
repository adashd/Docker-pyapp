FROM redhat/ubi8:latest

RUN yum install python36 -y

RUN pip3 install flask

WORKDIR /mycode

# app.py is in my current directory so i did not specify path and to copy on WORKDIR hence used "."
COPY app.py .

CMD [ "python3", "app.py" ]
