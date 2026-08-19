

OPTION 1: USER DATA
## create a EC2 instances
add standard settings
go windows
ensure default vpc
and ssh and http via inbound security rule group, both tcp with anywhere or our ip


add powershell script

<!-- Ensure you check the powershell version -->


Powershell script kept failing so opted for bash script
<!-- https://youtu.be/c3Cn4xYfxJY?t=70647 -->


## Bash Script

add bash script to userdata 


## OPTION 2: Cloud Init
create again but linux, dont add inbound and use the cloud init () yml page

add yml script to user data.

# open both sites on http on sessions