# StudentHub – Java Web Application CI/CD Using Jenkins and Apache Tomcat

## Project Overview

StudentHub is a Java-based web application deployed on an Apache Tomcat 9 server using a Jenkins Declarative Pipeline.

This project demonstrates how to automate the application deployment process using Jenkins CI/CD. Whenever the pipeline is triggered, Jenkins checks out the source code from GitHub, builds the application using Maven, packages it into a WAR file, and deploys it to the remote Apache Tomcat server.

The objective of this project is to understand and implement a practical CI/CD workflow for Java web applications.

## Architecture

```text
              Developer
                  |
                  | Push Source Code
                  v
             GitHub Repository
                  |
                  | Git Checkout
                  v
             Jenkins Server
                  |
                  v
             Maven Build
                  |
                  v
           Maven Package (WAR)
                  |
                  v
          Jenkins Deploy Plugin
                  |
                  | Remote Deployment
                  v
          Apache Tomcat 9 (EC2)
                  |
                  v
          StudentHub Application
                  |
                  v
             Web Browser
```

## Technologies Used

| Technology | Purpose |
|---|---|
| Java 17 | Application development |
| Maven | Build and dependency management |
| Git | Version control |
| GitHub | Source code repository |
| Jenkins | CI/CD automation |
| Jenkins Declarative Pipeline | Pipeline implementation |
| Apache Tomcat 9 | Application server |
| AWS EC2 | Hosting Jenkins and Tomcat |
| WAR | Application deployment package |

## Project Structure

```text
studenthub-java/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── studenthub/
│       │           ├── Student.java
│       │           └── StudentServlet.java
│       │
│       └── webapp/
│           ├── WEB-INF/
│           │   └── web.xml
│           │
│           └── index.jsp
│
├── pom.xml
│
├── Jenkinsfile
│
└── README.md
```

*Note: The structure above represents the main project files. Additional JSP pages and resources may also be present in the repository.*

## Application Details

StudentHub is a Java Servlet-based student management application.

Application features include:

- Display student records.
- Search student records.
- Add new student records.
- Delete student records.
- Deploy the application as a WAR package.

**Note:** Student records are currently maintained in application memory using a Java collection. The project does not use a persistent database.

## Jenkins CI/CD Pipeline

The project uses a Jenkins Declarative Pipeline with four stages.

### Stage 1 – Git Checkout

Jenkins retrieves the application source code from GitHub.

```groovy
stage('Git Checkout') {
    steps {
        git branch: 'main',
            url: 'https://github.com/HajeeAboothahir/studendhub-java-deploy-tomcat.git'
    }
}
```

### Stage 2 – Maven Build

Maven compiles the Java source code.

```groovy
stage('Maven Build') {
    steps {
        sh 'mvn clean compile'
    }
}
```

### Stage 3 – Maven Package

Maven packages the application into a deployable WAR file.

```groovy
stage('Maven Package') {
    steps {
        sh 'mvn package'
    }
}
```

Generated artifact:

```text
target/studenthub.war
```

### Stage 4 – Deploy to Tomcat

Jenkins uses the Deploy to Container plugin to deploy the generated WAR file to the remote Apache Tomcat 9 server.

```groovy
stage('Deploy to Container') {
    steps {
        deploy adapters: [
            tomcat9(
                alternativeDeploymentContext: '',
                credentialsId: 'tomcat-cred',
                path: '',
                url: 'http://<TOMCAT-SERVER-IP>:9090/'
            )
        ],
        contextPath: 'studenthubmain',
        war: 'target/studenthub.war'
    }
}
```

The Tomcat Manager credentials are stored securely in Jenkins Credentials.

## Jenkins Pipeline Configuration

1. Install Jenkins on the Jenkins server.
2. Install the required Jenkins plugins:
   - Git Plugin
   - Pipeline Plugin
   - Deploy to Container Plugin
3. Configure Java and Maven on the Jenkins server.
4. Add Tomcat Manager credentials in Jenkins.

### Jenkins Credentials

| Configuration | Value |
|---|---|
| Credential Type | Username with Password |
| Credential ID | `tomcat-cred` |
| Username | Tomcat Manager username |
| Password | Tomcat Manager password |

Do not store actual passwords in the Jenkinsfile or GitHub repository.

### Jenkins Job Configuration

Create a Jenkins Pipeline job and configure:

- Pipeline Definition: Pipeline script
- Script: Declarative Pipeline
- Agent: Any

Save and trigger the pipeline.

## AWS EC2 Deployment Configuration

The application is hosted on an AWS EC2 instance running Apache Tomcat 9.

### Tomcat Configuration

| Setting | Value |
|---|---|
| Application Server | Apache Tomcat |
| Tomcat Version | 9.x |
| Deployment Port | 9090 |
| Deployment Package | WAR |
| Application Context | studenthubmain |

### Security Group Configuration

Configure the required inbound rules:

| Port | Service | Access |
|---|---|---|
| 22 | SSH | Restricted administrative access |
| 9090 | Tomcat | Application access |
| 8080 | Jenkins | Jenkins access, if hosted on this port |

For a real deployment, restrict access to trusted IP addresses or security groups rather than exposing administrative services publicly.

## Application Access

After successful deployment, access the application using:

```text
http://<TOMCAT-SERVER-PUBLIC-IP>:9090/studenthubmain/students
```

Replace the placeholder with the public IP or DNS name of your Tomcat EC2 instance.

## How to Run the Project Locally

### Prerequisites

- Java JDK 17
- Apache Maven
- Git

### Clone the Repository

```bash
git clone https://github.com/HajeeAboothahir/studendhub-java-deploy-tomcat.git
```

### Navigate to the Project

```bash
cd studendhub-java-deploy-tomcat
```

### Build the Application

```bash
mvn clean package
```

### Verify the WAR File

```bash
ls -lh target/studenthub.war
```

The generated WAR file can be deployed to a compatible Apache Tomcat 9 server.

## CI/CD Workflow

The deployment process follows this sequence:

1. Developer maintains the Java application source code in GitHub.
2. Jenkins checks out the latest source code from the main branch.
3. Maven compiles the Java application.
4. Maven packages the application into a WAR file.
5. Jenkins deploys the WAR file to the remote Tomcat 9 server.
6. The application becomes accessible through the Tomcat server.

## Troubleshooting

### 1. Maven Build Failure

Check the Maven build logs.

```bash
mvn clean package
```

Verify Java and Maven versions:

```bash
java -version
mvn -version
```

### 2. Tomcat Deployment Failure

Check the Tomcat logs:

```bash
tail -f /home/ubuntu/apache-tomcat-9.0.125/logs/catalina.out
```

### 3. Application Returns 404

Verify:

- The WAR file was deployed successfully.
- The application context path is correct.
- The servlet mapping is configured correctly.
- Tomcat has started the application successfully.

### 4. Jenkins Cannot Connect to Tomcat

Verify:

- Tomcat is running.
- Port 9090 is accessible from Jenkins.
- Tomcat Manager credentials are correct.
- The Tomcat Manager application is configured with the required permissions.

## Learning Outcomes

Through this project, I gained practical experience in:

- Understanding Java application build and deployment workflows.
- Managing source code using Git and GitHub.
- Building Java applications using Maven.
- Creating Jenkins Declarative Pipelines.
- Automating application deployment using Jenkins.
- Deploying WAR files to Apache Tomcat.
- Configuring Jenkins credentials.
- Working with AWS EC2 infrastructure.
- Troubleshooting build and deployment failures.

## Future Enhancements

The project can be extended with:

- Docker containerization of the Java application.
- Jenkins pipeline for Docker image creation.
- Docker Hub image publishing.
- Automated deployment to Docker containers.
- SonarQube code quality analysis.
- Trivy container image vulnerability scanning.
- AWS S3 artifact storage.
- Email notifications for pipeline status.
- Kubernetes-based application deployment.
- Prometheus and Grafana monitoring.

## Repository

**GitHub:** https://github.com/HajeeAboothahir/studendhub-java-deploy-tomcat

---

**Project:** StudentHub – Java Application CI/CD

**Build Tool:** Maven

**CI/CD Tool:** Jenkins

**Application Server:** Apache Tomcat 9

**Cloud Platform:** AWS EC2
