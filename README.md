# 🚀 Strapi on AWS 

This project shows how to run **Strapi** (a headless CMS) on **AWS EC2** using **Docker**.  
It is written in simple language so even a fresher can understand. 

---

## 📌 What is Strapi?
- Strapi is an **open-source CMS** (Content Management System).
- It helps you create **APIs quickly** without writing too much code.
- You can manage your content in a dashboard and use it in websites, apps, etc.

---

## 🛠️ What we did in this project
1. Created an **EC2 instance** in AWS (like a virtual computer in the cloud).
2. Installed **Docker** in EC2.
3. Pulled the **Strapi Docker image**.
4. Exposed port **1337** so we can access Strapi from our browser.
5. Verified Strapi is running at:  
   👉 `http://<your-ec2-public-ip>:1337`

---

## 🚀 How to Run

### 1. Connect to EC2
```bash
ssh -i "your-key.pem" ec2-user@<your-ec2-public-ip>
