FROM splunk/splunk:latest

# Place APP,Config,license and script
COPY data/adtimeline_125.tgz /adtimeline_125.tgz
COPY data/inputs.conf /inputs.conf
COPY data/splunk_conf.sh /splunk_conf.sh

RUN sudo mkdir -m 777 /adtimeline_input
RUN sudo chown splunk:splunk /adtimeline_input
RUN sudo chmod +x /splunk_conf.sh
