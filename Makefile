# Nama modul sesuai di go.mod
MODULE = github.com/bintangaldian17/hris-proto

# Gunakan cmd.exe sebagai shell di Windows
ifeq ($(OS),Windows_NT)
    SHELL = cmd.exe
    # Perintah untuk Windows (menggunakan cmd builtin del)
    RM = del /Q /S
    SLASH = \\
else
    # Perintah untuk Linux/Mac/Git Bash
    RM = rm -f
    SLASH = /
endif

.PHONY: generate clean

generate:
	@echo "Cleaning old files..."
	-$(RM) auth$(SLASH)*.pb.go master$(SLASH)*.pb.go 2>NUL
	@echo "Generating proto for Auth and Master..."
	protoc --go_out=. --go_opt=paths=source_relative --go-grpc_out=. --go-grpc_opt=paths=source_relative auth/auth.proto master/master.proto
	@echo "Done! Check your folders."

clean:
	-$(RM) auth$(SLASH)*.pb.go master$(SLASH)*.pb.go 2>NUL