from diagrams import Diagram, Cluster, Edge
from diagrams.aws.general import Users, Client
from diagrams.aws.network import ELB
from diagrams.aws.compute import EC2, EC2AutoScaling
from diagrams.aws.storage import FsxForLustre, EFS, S3
from diagrams.aws.analytics import ES
from diagrams.aws.security import SecretsManager
from diagrams.programming.language import Python

g = {"splines": "spline", "nodesep": "1.2", "ranksep": "1.4", "fontsize": "16", "labelloc": "b", "pad": "0.4"}
with Diagram("Figure 5 - Open-Source Reference Architecture to run EDA", filename="eda3", show=False, direction="LR", graph_attr=g):
    users = Users("\nUsers\n(access web UI, DCV,\nssh to scheduler)")
    elb = ELB("\n7  Elastic Load Balancing\n(manages access)")
    web = Client("\nweb UI")
    dcv = Client("\n1  DCV graphical\nsessions")
    sched = EC2("\n2  Amazon EC2\n(scheduler instance)")
    scripts = Python("\npython scripts\n(used to run jobs)")
    asg = EC2AutoScaling("\n4  Amazon EC2 Auto Scaling\n(launch instances to run jobs)")
    es = ES("\n6  Amazon Elasticsearch Service\n(stores job & host information)")
    sm = SecretsManager("\n5  AWS Secrets Manager\n(stores cluster information)")
    with Cluster("3  storage options for either\npersistent or ephemeral data", graph_attr={"style": "dashed", "bgcolor": "white"}):
        store = [FsxForLustre("\nAmazon FSx\nfor Lustre"), EFS("\nAmazon Elastic\nFile System"), S3("\nAmazon S3")]

    users >> elb >> [web, dcv]
    dcv >> sched
    users >> sched >> scripts >> asg
    asg >> Edge(dir="both") >> store[1]
    scripts >> [es, sm]
