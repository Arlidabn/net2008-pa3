# net2008-pa3

Turns an access log into a summary web page with one command.
logsum.py runs in Docker and writes summary.json and summary.xml to a volume.
Terraform creates the network, volume and two containers.
Ansible sets up nginx in the second container to publish the summary.

Install: Docker, Terraform, Ansible (community.docker collection), Git, Python 3.

Run: put a log in data/access.log, then:
  ./run.sh          builds and runs everything
  ./run.sh destroy  removes the stack

The page is at http://localhost:8800. Results of the last run are in evidence/.
