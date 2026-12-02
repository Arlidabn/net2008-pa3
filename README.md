# net2008-pa3

A log file goes in, a web page with a summary comes out.

logsum.py runs in a Docker container and writes summary.json and summary.xml
into a shared volume. Terraform creates the network, the volume and two
containers. Ansible installs nginx in the second container and publishes the
summary and a home page.

Install: Docker, Terraform, Ansible (with the community.docker collection), Git, Python 3.

Run:
  ./run.sh          builds, applies, configures and checks everything
  ./run.sh destroy  removes the stack

Put a log file in data/access.log first. The page is at http://localhost:8800
and the results of the last run are saved in evidence/.
