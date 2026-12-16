exports.setupRoutes = (app, loginRoutes) ->
	app.get '/api/logFile', loginRoutes.ensureAuthenticated, exports.getLogFlatFile

exports.getLogFlatFile = (req, res) ->
	fileSystem = require('fs')
	path = require('path')
	pathToLogFile = path.join(__dirname, "../acas.log");
	stat = fileSystem.statSync(pathToLogFile);
	res.writeHead(200, {
		'Content-Type': 'text/plain',
		'Content-Length': stat.size
	});

	readStream = fileSystem.createReadStream(pathToLogFile);
	readStream.pipe(res)
