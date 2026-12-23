build:
	docker build . -t openpgp-test-suite
run:
	docker run -it --pids-limit 2000000 --entrypoint /bin/bash openpgp-test-suite