# CartForge Jenkins CI Project

## 1. Project Overview

CartForge Jenkins CI Project demonstrates the implementation of Continuous Integration (CI) using Jenkins and GitHub.

The main objective of this project is to automate the application build, testing, packaging, and artifact delivery process whenever developers push code changes to the GitHub repository.

### Project Objectives

- Implement Continuous Integration using Jenkins.
- Integrate GitHub with Jenkins.
- Configure GitHub Webhook.
- Automate pipeline execution.
- Build and test the application.
- Generate and archive build artifacts.
- Monitor pipeline execution.

### Tools & Technologies Used

- AWS EC2
- Ubuntu Linux
- Jenkins
- Git
- GitHub
- Java
- Node.js
- npm
- Jest
- Bash Scripting

---

## 2. Jenkins Architecture

The project uses Jenkins Controller and Jenkins Agent architecture.

### Jenkins Controller

- Manages Jenkins jobs and pipelines.
- Receives GitHub webhook notifications.
- Schedules pipeline execution.
- Monitors build results.

### Jenkins Agent

- Agent Name: CartForge-Agent
- Executes pipeline stages.
- Runs Node.js and npm commands.
- Performs application build and testing.
- Generates build artifacts.

### Architecture Workflow

```text
Developer
    |
    v
GitHub Repository
    |
    v
GitHub Webhook
    |
    v
Jenkins Controller
    |
    v
CartForge-Agent
    |
    v
Clone Source Code
    |
    v
Install Dependencies
    |
    v
Build Application
    |
    v
Run Tests
    |
    v
Package Application
    |
    v
Deliver Artifact
```

---

## 3. Installation Steps

The project environment is configured on an Ubuntu EC2 instance.

### Step 1: Update Ubuntu

```bash
sudo apt update
sudo apt upgrade -y
```

### Step 2: Install Java

```bash
sudo apt install fontconfig openjdk-21-jre -y
```

Verify Java:

```bash
java -version
```

### Step 3: Install Jenkins

Follow the official Jenkins installation instructions for Ubuntu:

https://www.jenkins.io/doc/book/installing/linux/

Start Jenkins:

```bash
sudo systemctl start jenkins
sudo systemctl enable jenkins
```

Check Jenkins status:

```bash
sudo systemctl status jenkins
```

### Step 4: Access Jenkins

Open Jenkins in the browser:

```text
http://YOUR_PUBLIC_IP:8080
```

Complete the initial Jenkins setup and install the required plugins.

### Step 5: Install Git and Node.js

Install Git:

```bash
sudo apt install git -y
```

Verify:

```bash
git --version
```

Install Node.js and npm using the appropriate installation method for the Ubuntu environment.

Verify:

```bash
node -v
npm -v
```

---

## 4. Jenkins Configuration

### Required Plugins

- Git Plugin
- GitHub Plugin
- Pipeline Plugin
- Pipeline Stage View Plugin

### GitHub Repository Integration

Repository URL:

```text
https://github.com/VISHALKUMAR07-space/CartForge-Jenkins-Project.git
```

Branch:

```text
main
```

### GitHub Webhook Configuration

1. Open the GitHub repository.
2. Navigate to Settings.
3. Select Webhooks.
4. Click Add Webhook.
5. Enter the Jenkins webhook URL:

```text
http://YOUR_JENKINS_PUBLIC_IP:8080/github-webhook/
```

6. Select application/json.
7. Select Just the push event.
8. Enable the webhook.

### Jenkins Job Configuration

1. Open Jenkins Dashboard.
2. Select CartForge-Pipeline.
3. Click Configure.
4. Configure the GitHub repository.
5. Select the main branch.
6. Configure the Jenkinsfile from SCM.
7. Enable GitHub hook trigger for GITScm polling.
8. Save the configuration.

### Jenkins Agent Configuration

Agent Name:

```text
CartForge-Agent
```

Agent Label:

```text
CartForge-Agent
```

The pipeline uses this agent through its Jenkinsfile configuration.

---

## 5. Pipeline Workflow

The Jenkins pipeline contains six stages.

### Stage 1: Clone Source Code

Retrieves application source code from GitHub.

```groovy
checkout scm
```

### Stage 2: Install Dependencies

Installs the required Node.js dependencies.

```bash
node -v
npm -v
npm install --legacy-peer-deps
```

### Stage 3: Build Application

Builds the CartForge application.

```bash
npm run build
```

The command creates a dist directory and copies app.js into it.

### Stage 4: Run Tests

Executes automated application tests using Jest.

```bash
npm test
```

### Stage 5: Package Application

Creates a compressed TAR archive.

```bash
tar -czf cartforge-artifact.tar.gz dist/
```

### Stage 6: Deliver Artifact

Archives the generated artifact in Jenkins.

```groovy
archiveArtifacts artifacts: 'cartforge-artifact.tar.gz',
                 fingerprint: true
```

### Final Pipeline Result

On successful execution:

```text
CartForge Pipeline Completed Successfully!
```

---

## 6. Commands Used

### Git Commands

```bash
git clone <repository-url>
git status
git add .
git commit -m "Update project"
git push origin main
```

### Jenkins Commands

```bash
sudo systemctl start jenkins
sudo systemctl stop jenkins
sudo systemctl restart jenkins
sudo systemctl status jenkins
```

### Node.js Commands

```bash
node -v
npm -v
npm install --legacy-peer-deps
npm run build
npm test
```

### Artifact Commands

```bash
tar -czf cartforge-artifact.tar.gz dist/
ls -lh cartforge-artifact.tar.gz
```

---

## 7. Folder Structure

```text
CartForge-Jenkins-Project/
│
├── README.md
├── Jenkinsfile
├── pipeline-report.txt
├── package.json
├── demo
│
├── src/
│   └── app.js
│
├── test/
│   └── app.test.js
│
├── scripts/
│   ├── install-jenkins.sh
│   └── backup.sh
│
├── screenshots/
│   ├── jenkins-dashboard.png
│   ├── freestyle-job.png
│   ├── pipeline-stage-view.png
│   ├── agent-online.png
│   └── webhook-trigger.png
│
└── documentation/
    └── Project_Report.pdf
```

---

## 8. Challenges Faced

During project implementation, the following challenges were encountered:

1. Configuring GitHub Webhook integration with Jenkins.
2. Connecting the GitHub repository with Jenkins.
3. Configuring Jenkins Agent and its label.
4. Troubleshooting initial pipeline build failures.
5. Configuring Git tools in Jenkins.
6. Managing Node.js dependencies.
7. Verifying successful application testing.
8. Generating and archiving build artifacts.
9. Monitoring pipeline execution through Console Output.

---

## 9. Learning Outcomes

After completing this project, the following concepts were learned:

- Understanding Continuous Integration.
- Installing and configuring Jenkins.
- Integrating GitHub with Jenkins.
- Configuring GitHub Webhooks.
- Creating Jenkins Freestyle and Pipeline jobs.
- Understanding Jenkins Controller and Agent architecture.
- Writing and executing Jenkinsfiles.
- Automating application builds.
- Performing automated testing using Jest.
- Generating application artifacts.
- Monitoring Jenkins build history.
- Analyzing pipeline execution.
- Understanding CI/CD automation.

---

## Project Verification

The Jenkins Build #8 was successfully executed.

| Parameter | Result |
|---|---|
| Jenkins Job | CartForge-Pipeline |
| Build Number | #8 |
| Build Status | SUCCESS |
| Build Duration | 7.9 Seconds |
| Trigger | GitHub Push |
| Artifact | cartforge-artifact.tar.gz |
| Artifact Size | 244 Bytes |

The Jenkins Stage View also shows successful execution of builds #5, #6, #7 and #8.

---

## Project Deliverables

- GitHub Repository
- Jenkins Dashboard Screenshot
- Jenkins Freestyle Job Screenshot
- Jenkins Pipeline Screenshot
- Pipeline Stage View Screenshot
- Jenkins Agent Screenshot
- GitHub Webhook Screenshot
- Jenkinsfile
- README.md
- pipeline-report.txt
- Project Report PDF

---

## Conclusion

This project demonstrates the implementation of an automated Continuous Integration environment using Jenkins and GitHub.

GitHub Webhook integration automatically triggers Jenkins when code changes are pushed to the repository.

Jenkins executes the pipeline stages, performs application testing, packages the application, and archives the generated artifact.

This project provides practical knowledge of Jenkins, GitHub integration, pipeline automation, build monitoring, and artifact management.

**Project Owner: Vishal Kumar**
