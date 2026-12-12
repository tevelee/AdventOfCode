.PHONY: format lint

# Fix the code in place.
format:
	swiftlint --fix --quiet
	swiftformat .

# Report problems without changing anything.
lint:
	swiftformat . --lint
	swiftlint --strict --quiet
