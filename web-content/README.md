# Continuous Integration Pipeline Documentation

## Project 6 IT systems

### Goals 
The goal of this project is to implement an autonomous CI pipeline for a web app within a container, this will use github actions to build container images and push them to DockerHub as well as allowing them to adher to semver conventions

### Tools Used

Git and Github for source code management, version control and using github actions

Docker and Dockerhub
### Diagram

### Githubs actions and Docker Hub

#### Dockerhub Customization
index.html, about.html and style.css will be in the web-content directory

Docker file will copy the custom website files into apache root

docker build -t ncncope123/web-site:local .
this builds the image

docker run -d -p 8080:80 --name local-web-site ncncope123/web-site:local

this runs the containers mapping host port 8080 to container port 80


 
### Sematic Versioning

#### Git tag management

git tag -l
This lists repo tags

git tag -a v1.0.0 -m "Release version 1.0.0"
This creates an annotated release tag

git push origin v1.0.0
pushes it to github


#### Github actions configuration

generated a dockerhub personal access token with read and write using dockerhubsettings

Configured repo secrets in github

DOCKER_USERNAME will store dockerhub username

DOCKER_TOKEN will store the personal access token for dockerhub

The initial workflow was set to trigger on pushes to the main branch.
#### Testing

For loacl run, build and run the image locally, then run it in the browser

for repo secrets, go to github repo, settings, secrets and variables, and actions

for main trigger run this

git add .
git commit -m "Trigger main workflow"
git push origin main

For Branch Negative Test

git checkout -b test-branch
git commit --allow-empty -m "Test branch commit"
git push origin test-branch

for image changing, modify the visible text in index.html and push to main

for the tag trigger test

git tag -a v1.0.0 -m "Release version 1.0.0"
git push origin v1.0.0

Tag negative test
 push a standard commit to main after removing the main branch trigger
git commit --allow-empty -m "Commit without tag"
git push origin main

for tag set check public domain after a tagged release completees

for two releases  make a visible change then run this

git tag -a v1.1.0 -m "Release version 1.1.0"
git push origin v1.1.0

for rollback run containers locally from two different sections

docker run -d -p 8081:80 --name site-v10 your-username/web-site:1.0

docker run -d -p 8082:80 --name site-v11 your-username/web-site:1.1

![Image 1](<images/Screenshot 2026-11-10 090151.png>)

![Image 2](<images/Screenshot 2026-11-13 084719.png>)

![Image 3](<images/Screenshot 2026-11-13 085708.png>)

![Image 4](<images/Screenshot 2026-11-13 085849.png>)

![Image 5](<images/Screenshot 2026-11-13 090808.png>)   

![Image 6](<images/Screenshot 2026-11-13 090827.png>)   
### Sources and Citations


#### AI Usage
Used ai to create the html files and style.css as was allowed 

also used minor ai use for commannd to use markdown screenshots because for some reason I cant remember it
