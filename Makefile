.PHONY: help build test run deploy clean

help:
	@echo "Available commands:"
	@echo "  build     - Build Docker image"
	@echo "  test      - Run tests"
	@echo "  run       - Run application locally"
	@echo "  deploy    - Deploy to production"
	@echo "  clean     - Clean up resources"

build:
	docker build -f docker/Dockerfile -t flask-cicd-demo .

test:
	cd app && python -m pytest test_app.py -v

run:
	docker-compose up --build

deploy:
	ansible-playbook -i ansible/inventories/production.yml \
	  ansible/playbooks/deploy.yml

clean:
	docker-compose down
	docker system prune -f
