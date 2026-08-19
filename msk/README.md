VERY CTRICKY SETUP JUST FOLLOW THE SETUP EXACT.
https://docs.aws.amazon.com/msk/latest/developerguide/serverless-getting-started.html


# Setting Up AWS MSK (Managed Streaming for Apache Kafka)

This guide provides the steps to configure AWS MSK to create and manage Kafka clusters.

## Prerequisites

- AWS account with administrative permissions.
- Understanding of Apache Kafka basics.

---

## Steps to Set Up AWS MSK:

### 1. **Create an Amazon MSK Cluster**

   1. Navigate to the **Amazon MSK Console**.
   2. Click **Create cluster**.
   3. Select **Custom create** to configure the cluster manually or **Quick create** for default settings.
   4. Provide the **Cluster name**.
   5. Choose **Kafka version**.
   6. Configure **Broker Instance Type**:
      - Choose an instance type (e.g., `m5.large.kafka`) based on your expected throughput and performance.
   7. Set the **Number of Broker Nodes**:
      - A minimum of 3 nodes for production workloads to ensure fault tolerance.
   8. (Optional) Configure **Storage** settings for broker storage capacity.
   9. Click **Next**.

### 2. **Configure Networking**

   1. Choose a **VPC** and **Subnets**:
      - The VPC should have access to the resources you need to connect to Kafka (e.g., applications, consumers).
   2. Select **Security Groups** for broker access.
   3. Configure **Public/Private access** depending on whether the Kafka cluster will be publicly accessible.

### 3. **Set Up Encryption**

   1. **Data in Transit Encryption**:
      - Enable **TLS encryption** between producers, brokers, and consumers.
   2. **Data at Rest Encryption**:
      - Enable encryption for broker storage using AWS KMS.
   3. Click **Next**.

### 4. **Configure Monitoring and Logging**

   1. Choose monitoring options:
      - Enable **CloudWatch** metrics for real-time monitoring.
   2. (Optional) Enable **JMX Exporter** or **Node Exporter** for additional monitoring.
   3. Enable logging:
      - Set up **CloudWatch Logs** or store logs in **S3**.
   4. Click **Next**.

### 5. **Review and Create**

   1. Review your configuration details.
   2. Click **Create Cluster**.
   3. Wait for the cluster to be provisioned (this may take several minutes).

### 6. **Create Topics**

   1. After the cluster is created, navigate to the **Topics** section.
   2. Click **Create topic**.
   3. Provide a **Topic name** (e.g., `MyTopic`).
   4. Configure the **Number of partitions** and **Replication factor**.
   5. Click **Create topic**.

### 7. **Connect Producers and Consumers**

   To connect applications, you'll need the **Bootstrap server address**.

   1. Navigate to the **Client information** section in your cluster.
   2. Use the **Bootstrap server address** to connect your Kafka producers and consumers using your preferred Kafka client.

---

## Example: Producing and Consuming Messages

1. Use the Kafka CLI or a Kafka client in your application to produce messages:
2. Use the Kafka CLI or a Kafka client to consume messages:


---

## Cleanup

To remove AWS MSK resources:

1. **Delete Topics**:
- Navigate to the **Topics** section.
- Select the topic and click **Delete**.

2. **Delete MSK Cluster**:
- Go to the **Clusters** section.
- Select your cluster and click **Delete**.

---

## References

- [AWS MSK Documentation](https://docs.aws.amazon.com/msk)
- [Apache Kafka Documentation](https://kafka.apache.org/documentation/)
