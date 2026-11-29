pkgman install nodejs20 npm || exit 1

cd ../server || exit 1

rm -rf \
	out \
	distribute \
	node_modules \
	package-lock.json

npm install || exit 1
npm install \
	typescript@^6.0.0 \
	vscode-uri \
	proper-lockfile \
	yauzl-promise \
	chevrotain@10.5.0 \
	|| exit 1
npm install --save-dev \
	@types/node \
	@types/vscode \
	@types/proper-lockfile \
	@types/minimatch \
	@types/yauzl-promise \
	|| exit 1

npm run compile || exit 1
npm run copy-assets || exit 1

echo "*** Done ***"
