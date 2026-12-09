setup:
	git flow init
	cp docker/config/elixir.example.env docker/config/elixir.env
	ln -nfs $PWD/.githooks/bump-version.sh .git/hooks/post-flow-release-start
	ln -nfs $PWD/.githooks/bump-version.sh .git/hooks/post-flow-hotfix-start
	docker compose up

test:
	docker compose run --rm elixir test

fixcode:
	docker compose exec elixir mix format

compile:
	docker compose exec elixir bash -c "MIX_ENV=prod mix release"

cleanup_scaffold:
	./scripts/cleanup_scaffold.sh
