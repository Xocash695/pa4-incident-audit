## Fault 1: docker uses variable  before its declared in dockerfile
Symptom: The value SEED was being read before being initilized using the arg command causing a warning
Cause: Dockerfile is read from the top till bottom so calling the variable before it exists causes issues
Fix: Moved the arg command that defined SEED above the LABEL command so that the SEED variable is initialized before use
Prevent: Declare all the variables underneath FROM so that there is no issues in the future

## Fault 2: server.py was not copied into docker images
Symptom: The container exits with `python: can't open file '/app/server.py': [Errno 2] No such file or directory`.
Cause: there is no server.py in the image and it would try to run a file that doesn't exist
Fix: added copy server.py into the dockerfile 
Prevent: could run `docker run` the image just to check that there is no errors before pushing the image to production


## Fault 3: mgmt_port was not returing what the docstring mentioned linkwatch.py
Symptom: assert 12203 == 9323 was happening in the pytest meaning that the values were incorrect
Cause: mgmt_port multiplies SEED by 100 instead of 10 which was the issue.
Fix: in linkwatch.py the mgmt_port function was modified so that it went from  `SEED * 100` to `SEED * 10` in mgmt_port()
Prevent: check the code against the written docstring of the function


## Fault 4: linkwatch.py the average latency divides by all devices instead of the up ones as mentioned in the docstring
Symptom: the average leatency written in the code was dividing by number total devices
Cause: Because for the division `len(records)` was used which included devices that were down. 
Fix: Replaced `len(records)` with `len(up) ` in the summarize function 
Prevent: maybe have better naming up is not very descriptive and check the function against the docstring definition 


## Fault 5: compose.yaml 
Symptom: The compose.yaml image tag was not correct because instead of the seed-32 it was seed-2 which meant that while the compose file called it seed-2, the jenkinsfile and ci cd everything else called it by seed-32
Cause: the tag was typed by hand and someone didn't missed the detail of it being 32 not 2
Fix: what you changed, and in which file
Prevent: one thing the team could do so it does not return


## Fault 6: Jenkinsfile sets agent none with no agent on the stages
Symptom: what would happen is the pipeline would fail at the first 'sh' step with an error 
Cause: It happens cause `agent none` was given meaning that it has nowhere to execute the commands since there is no node or workspace to do that. 
Fix: changed from `agent none` to `agent any` at the top of the file
Prevent: always use `agent any ` or specify the agent at the top level of the file by default


## Fault 7:  Workflow ignores failing tests with `|| true`
Symptom: While reading .github/workflows/ci.yml, the test step ends with `pytest -q || true`, so the job would pass even though it silently failed
Cause: `|| true` forces the command error to code to 0, which hides pytest's non-zero exit code from GitHub Actions.
Fix: removed `|| true` from the pytest step in the cd.yml
Prevent: add some kind of review that checks and rejects `|| true` on the test steps and require a test job 


## Fault 8: Playbook targets a group that does not exist in the inventory
Symptom: Running the playbook give the  report that no hosts matched and no tasks would run
Cause: the ansible site.yml had `hosts: webservers`, but the ansible  invertory has the group as `[web]`. which was mismatch.
Fix: changed ansible site.yml `hosts: webservers` to `hosts: web` 
Prevent: run `ansible-playbook --list-hosts` in the CI to so the mismatched group is caught.
