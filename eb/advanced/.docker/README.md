1.  install eb simple via docker ubuntu
    brew install python@3.11

    pip install virtualenv
    virtualenv -p python3.11 ~/myenv
    source myenv/bin/activate
    python --version
    pip install awsebcli --upgrade

    open with eb