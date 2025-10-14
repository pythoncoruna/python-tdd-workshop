# python-tdd-workshop
A repository for teaching TDD with Python

After cloning this repository on your machine you will need some steps for using the development docker container with debugging. Don't be scared, they are easy.

PyCharm:
1. Create the remote interpreter
   1. Add a new interpreter in settings through "On Docker Compose" option, as showed in the image ![](readme_resources/add_remote_interpreter.png)
   2. At next step, choose Docker as server, write your docker-compose file and the service you are running/debugging. Then press next. ![](readme_resources/add_remote_interpreter_step1.png)
   3. It takes a while now, but when finished you can get to follwing step by pressing "Next"
   4. At least one interpreter should be detected inside the container. Select the desired one in (2) or write the path in (3) and then lick on "Create" ![](readme_resources/add_remote_interpreter_step3.png)
2. Create the containers with the source you are debugging
   1. You can press the button in the image or just do ```docker compose up -d``` from the root of the project. ![](readme_resources/compose_up_button.png). This will pull the base images, build the Dockerfile and create the required containers.
3. Create a django project. For this project we are going to do it like this: 
```django-admin startproject superlists .```

That creates a new project named superlists in the current directory.
NOTE: Pay attention to the final dot. 

4. Create the Django server config inside the container
   1. On the top, press on the dropdown and then click "Edit configurations" ![](readme_resources/add_django_run_config.png)
      1. Go first to click the '+' on the top left for "Add New Configuration" ![](readme_resources/add_django_run_config_details.png)
      2. Select Django server
      3. Type a descriptive name in the "name" field
      4. Check the selected interpreter is the one you configured previously
      5. Check the host is 0.0.0.0 and port is 9000 inside the container. It must be the same as the second one in the 'ports' section of your cocker-compose.yml
      6. (Optional) PyCharm may set DJANGO_SETTINGS_MODULE by default. In this case, superlists.settings is the right value
      7. (Optional) You could write the root path for source code in your machine and then map it with ":" to the root path for source code inside the container

Now everything is ready! You can set a breakpoint anywhere in your code by clicking on the line numbers and press the debug button:
![](readme_resources/running_in_debug_mode.png)

Now when your code runs and reaches the breakpoint it will stop and you will be able to inspect everything.
![](readme_resources/debug_mode.png)
1. You can see the program stopped at the line where you set your breakpoint
2. If you hover with the cursor over a variable, it automatically shows the current value
3. Under the "Frames" tab you can see in which file and line the program is right now
4. Under "Threads & Variables" tab you can see all variables with their current values
5. You can go to tab "Console" and try out sentences just with the context you want to debug with.