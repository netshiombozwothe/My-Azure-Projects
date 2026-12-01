# Azure Infrastructure Deployment Using Terraform

> I built an Azure cloud infrastructure environment using Terraform to automate the 
deployment and configuration of virtual networks, subnets, virtual machines and 
network security groups, ensuring consistent, secure and repeatable infrastructure 
deployments. 

>Step 1: I started by identifying the infrastructure that i need for my project(eg. A Resource Group, Virtual Network, Subnet, Network Interface, Virtual Machine).

>Step 2: Wrote the code for my infrastructure and stored it on main.tf.

>Step 3: Installed the plugins terraform needs to manage our infrastructure below.
![image alt](https://github.com/netshiombozwothe/My-Azure-Projects/blob/81961655a1c50517012b45cde50052bba7972c84/Azure-Infrastructure-Deployment/Screenshot%20(1325).png)

>Step 4: Used 'fmt' to Format my terraform for consistency

>Step 5: Used 'Validate' to validate the configuration and to check for syntax errors and inconsistencies which i later discovered

![image alt](https://github.com/netshiombozwothe/My-Azure-Projects/blob/81961655a1c50517012b45cde50052bba7972c84/Azure-Infrastructure-Deployment/Screenshot%20(1326).png)

>Step 6: Fixed the inconsistencies and ran the code again, and the were no inconsistencies this time around.

![image alt](https://github.com/netshiombozwothe/My-Azure-Projects/blob/81961655a1c50517012b45cde50052bba7972c84/Azure-Infrastructure-Deployment/Screenshot%20(1327).png)

>Step 7: Ran 'terraform apply' and reviewed my execution plan to check what terraform will create, change or destroy.

>Then i encoured some issues with the VM SKU, Size & Generation which i later fixed

![image alt](https://github.com/netshiombozwothe/My-Azure-Projects/blob/81961655a1c50517012b45cde50052bba7972c84/Azure-Infrastructure-Deployment/Screenshot%20(1328).png)

![image alt](https://github.com/netshiombozwothe/My-Azure-Projects/blob/81961655a1c50517012b45cde50052bba7972c84/Azure-Infrastructure-Deployment/Screenshot%20(1329).png)

![image alt](https://github.com/netshiombozwothe/My-Azure-Projects/blob/81961655a1c50517012b45cde50052bba7972c84/Azure-Infrastructure-Deployment/Screenshot%20(1330).png)

>Step 8: Ran 'terraform apply' again and it worked.

![image alt](https://github.com/netshiombozwothe/My-Azure-Projects/blob/81961655a1c50517012b45cde50052bba7972c84/Azure-Infrastructure-Deployment/Screenshot%20(1331).png)

>Step 9:Verified the created resources in the Azure portal

![image alt](https://github.com/netshiombozwothe/My-Azure-Projects/blob/81961655a1c50517012b45cde50052bba7972c84/Azure-Infrastructure-Deployment/Screenshot%20(1332).png)
