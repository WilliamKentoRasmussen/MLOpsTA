````markdown
# ta

restructuring

## Project structure

The directory structure of the project looks like this:
```txt
├── .devcontainer/            # Dev container setup
│   ├── devcontainer.json
│   └── post_create.sh
├── .github/                  # Github actions, dependabot and agent files
│   ├── agents/
│   │   └── dtu_mlops_agent.md
│   ├── prompts/
│   │   └── add_test.prompt.md
│   ├── workflows/
│   │   ├── linting.yaml
│   │   └── tests.yaml
│   └── dependabot.yaml
├── configs/                  # Configuration files
├── data/                     # Data directory
│   ├── processed/
│   └── raw/
├── dockerfiles/              # Dockerfiles
│   ├── api.dockerfile
│   └── train.dockerfile
├── docs/                     # Documentation
│   ├── source/
│   │   └── index.md
│   ├── mkdocs.yaml
│   └── README.md
├── models/                   # Trained models
├── notebooks/                # Jupyter notebooks
├── reports/                  # Reports
│   └── figures/
├── src/                      # Source code
│   └── ta/
│       ├── __init__.py
│       ├── api.py
│       ├── data.py
│       ├── evaluate.py
│       ├── model.py
│       ├── train.py
│       └── visualize.py
├── tests/                    # Tests
│   ├── __init__.py
│   ├── test_api.py
│   ├── test_data.py
│   └── test_model.py
├── .gitignore
├── .pre-commit-config.yaml
├── .python-version           # Python version
├── AGENTS.md                 # Instructions for coding agents
├── LICENSE
├── pyproject.toml            # Python project file
├── README.md                 # Project README
└── tasks.py                  # Project tasks
```


Created using [mlops_template](https://github.com/SkafteNicki/mlops_template),
a [cookiecutter template](https://github.com/cookiecutter/cookiecutter) for getting
started with Machine Learning Operations (MLOps).

````
