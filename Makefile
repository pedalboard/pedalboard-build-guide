.PHONY: help site serve clean

.DEFAULT_GOAL := help

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) \
		| awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2}'

site: ## Build the website of the build guide into out/site
	cd site && mise exec -- hugo --minify --cleanDestinationDir --destination ../out/site

serve: ## Show the website on this computer, with live update
	cd site && mise exec -- hugo server --renderToMemory

clean: ## Remove the generated website
	rm -rf out/site
