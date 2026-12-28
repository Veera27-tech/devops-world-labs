# Used by Git lab setups: make commits without touching the learner's own git settings.
gs() { git -c user.name="DevOps World" -c user.email="labs@devops-world.invalid" -c commit.gpgsign=false "$@"; }
