# Single-node Hadoop with Python for MapReduce Streaming
FROM sequenceiq/hadoop-docker:2.7.1

USER root
RUN yum install -y python3 && yum clean all

# Create working dir
RUN mkdir -p /opt/actividad2
WORKDIR /opt/actividad2

# Copy project files
COPY scripts/ /opt/actividad2/scripts/
COPY data/ /opt/actividad2/data/
COPY helpers/ /opt/actividad2/helpers/

# Ensure executables
RUN chmod +x /opt/actividad2/scripts/*.py /opt/actividad2/helpers/*.sh

# Environment helpers
ENV HDFS_INPUT1=/user/root/input1         HDFS_OUTPUT1=/user/root/output1         HDFS_INPUT2=/user/root/input2         HDFS_OUTPUT2=/user/root/output2

# On container start: start Hadoop services then tail to keep alive
CMD service sshd start && /usr/local/hadoop/sbin/start-dfs.sh && /usr/local/hadoop/sbin/start-yarn.sh && bash
