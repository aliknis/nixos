function RunCode()
	-- Get file info
	local filetype = vim.bo.filetype
	local extension = vim.fn.expand("%:e")
	local file = vim.fn.expand("%:t") -- Just the filename
	local outfile = vim.fn.expand("%:t:r") -- Filename without extension
	local dir = vim.fn.expand("%:p:h") -- Directory of current file

	if filetype == "" then
		-- Try to determine by extension
		if extension == "uml" or extension == "puml" or extension == "plantuml" then
			filetype = "plantuml"
		end
	end

	local commands = {
		c = string.format('cd "%s" && clang -pthread "%s" -o "%s" && "./%s"', dir, file, outfile, outfile),
		cpp = string.format('cd "%s" && clang++ "%s" -o "%s" && "./%s"', dir, file, outfile, outfile),
		rust = string.format('cd "%s" && rustc "%s" -o "%s" && "./%s"', dir, file, outfile, outfile),

		go = string.format('cd "%s" && go run "%s"', dir, file),
		java = string.format('cd "%s" && java "%s"', dir, file),
		-- dart = string.format('cd "%s" && flutter run', dir),
		dart = string.format('cd "%s" && dart run %s', dir, file),

		javascript = string.format('cd "%s" && node "%s"', dir, file),
		typescript = string.format('cd "%s" && node "%s"', dir, file),
		python = string.format('cd "%s" && python "%s"', dir, file),
		sh = string.format('cd "%s" && bash "%s"', dir, file),

		markdown = string.format('cd "%s" && plantuml "%s" --svg && zathura "./%s.svg"', dir, file, outfile),
		plantuml = string.format('cd "%s" && plantuml "%s" --svg && zathura "./%s.svg"', dir, file, outfile),
		html = string.format('cd "%s"; python3 -m http.server 8000 & xdg-open http://localhost:8000 & exit', dir),
		-- lex = string.format('cd "%s" && flex %s && gcc lex.yy.c -o %s && ./%s < *.txt', dir, file, outfile, outfile),
		lex = string.format(
			'cd "%s" && flex %s && gcc lex.yy.c %s.tab.c -o parser',
			dir,
			file,
			outfile,
			outfile,
			outfile
		),
		yacc = string.format('cd "%s" && bison -d %s', dir, file),
		nix = string.format("sudo nixos-rebuild switch --flake ~/nixos#asus"),
		terraform = string.format("cd %s && tofu validate", dir),

		kotlin = string.format(
			'cd "%s" && kotlinc "%s" -include-runtime -d "/tmp/%s.jar" && java -jar "/tmp/%s.jar"',
			dir,
			file,
			outfile,
			outfile
		),
	}

	if filetype == "kotlin" and extension == "kts" then
		commands.kotlin = string.format('cd "%s" && kotlinc -script "%s"', dir, file)
	end

	local gradlew = vim.fs.find("gradlew", { upward = true, path = dir })[1]
	if gradlew then
		local root = vim.fs.dirname(gradlew)
		local is_android = vim.fs.find("AndroidManifest.xml", { upward = true, path = dir })[1] ~= nil

		if filetype == "kotlin" and not is_android then
			commands.kotlin = string.format('cd "%s" && ./gradlew run', root)
		else
			commands.android = string.format('cd "%s" && runapp', root)
			filetype = "android"
		end
	end

	local cmd = commands[filetype]
	if cmd then
		vim.cmd("update")
		require("toggleterm").exec(cmd)
		vim.cmd("wincmd j")
	else
		vim.notify("Filetype not supported for running", vim.log.levels.WARN)
	end
end
