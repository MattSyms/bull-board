# Bull Dashboard on Docker

Docker image running the [Bull Dashboard](https://github.com/felixmosh/bull-board).

Version tags are aligned with [@bull-board/fastify](https://www.npmjs.com/package/@bull-board/fastify).

Docker Hub repository: [mattsyms/bull-board](https://hub.docker.com/r/mattsyms/bull-board).

GitHub repository: [MattSyms/bull-board](https://github.com/MattSyms/bull-board).

## Usage

Running a Bull Dashboard available at [localhost:8080](http://localhost:8080):

```txt
docker run -p 8080:3000 -e QUEUE_LIST="one, two, three" mattsyms/bull-board
```

Configuration:

| Environment variable | Description            | Default |
| -------------------- | ---------------------- | ------- |
| QUEUE_LIST           | Queue names            |         |
| QUEUE_PREFIX         | Queue name prefix      |         |
| REDIS_HOST           | Redis host             | redis   |
| REDIS_PORT           | Redis port             | 6379    |
| REDIS_USER           | Redis user             |         |
| REDIS_PASSWORD       | Redis password         |         |
| REDIS_DATABASE       | Redis database         | 0       |
| REDIS_SSL            | Enable SSL             | 0       |
| REDIS_SSL_KEY        | Path to SSL key file   |         |
| REDIS_SSL_CERT       | Path to SSL cert file  |         |
| REDIS_SSL_CA         | Path to SSL ca file    |         |
| REDIS_SSL_VERIFY     | Verify SSL certificate | 1       |
