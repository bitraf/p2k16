# GitHub Actions Workflow

This directory contains GitHub Actions workflows for the P2K16 project.

## Workflows

### Tests (`tests.yml`)

The main test workflow that runs on every pull request and push to main/master branches.

#### Features

- **Multi-version testing**: Tests against Python 3.9, 3.10, 3.11, and 3.12
- **Dependency caching**: Caches pip dependencies for faster builds
- **Comprehensive testing**: Runs all tests with detailed output
- **Coverage reporting**: Generates coverage reports and uploads to Codecov
- **Code quality checks**: Runs linting and formatting checks
- **Security scanning**: Runs security checks with bandit and safety

#### Jobs

1. **test**: Main test job
   - Sets up Python with specified version
   - Installs system dependencies (PostgreSQL client)
   - Installs Python dependencies
   - Runs pytest with verbose output
   - Generates coverage reports
   - Uploads coverage to Codecov (Python 3.12 only)

2. **lint**: Code quality checks
   - Runs flake8 for style and syntax checks
   - Checks code formatting with black
   - Verifies import sorting with isort

3. **security**: Security scanning
   - Runs bandit for security vulnerability scanning
   - Runs safety for dependency vulnerability checking
   - Uploads security reports as artifacts

#### Triggers

- **Pull requests**: Runs on all PRs to main/master
- **Push**: Runs on pushes to main/master
- **Manual**: Can be triggered manually via GitHub UI

## Usage

The workflow runs automatically on:
- Every pull request
- Every push to main/master branch
- Manual triggers via GitHub UI

## Test Structure

```
web/
├── test/
│   └── p2k16/
│       ├── test_authz_management.py
│       ├── test_crypt.py
│       ├── test_membership.py
│       └── test_models.py
└── src/
    └── p2k16/
        └── core/
            ├── account_management.py
            ├── auth.py
            ├── database.py
            ├── membership_management.py
            ├── models.py
            └── ...
```

## Local Testing

To run the same tests locally:

```bash
# Install dependencies
pip install -r requirements.txt
pip install -e web

# Run tests
cd web
python -m pytest test/p2k16/ -v

# Run with coverage
python -m pytest test/p2k16/ --cov=p2k16 --cov-report=html
```

## Configuration

### Python Versions

The workflow tests against multiple Python versions:
- 3.9
- 3.10
- 3.11
- 3.12

### Dependencies

Key dependencies installed:
- pytest (testing framework)
- flask (web framework)
- sqlalchemy (ORM)
- passlib (password hashing)
- bcrypt (password hashing)
- flask-testing (testing utilities)

### Coverage

Coverage reports are generated and uploaded to Codecov for Python 3.12 runs.

## Troubleshooting

### Tests Fail Locally But Pass in CI

1. Check Python version consistency
2. Verify all dependencies are installed
3. Check for environment-specific issues

### Coverage Not Uploading

1. Check Codecov token is configured
2. Verify coverage file exists
3. Check Codecov service status

### Security Scanning Fails

1. Review security report artifacts
2. Address identified vulnerabilities
3. Update dependencies if needed

## Best Practices

1. **Run tests locally before pushing**: Ensure tests pass locally
2. **Update dependencies regularly**: Keep dependencies current
3. **Monitor CI results**: Check for failing tests
4. **Review coverage reports**: Aim for high test coverage
5. **Address security issues**: Fix vulnerabilities promptly

## Support

For issues with the CI workflow:
1. Check GitHub Actions status page
2. Review workflow run logs
3. Check dependency documentation
4. Open an issue for workflow problems
