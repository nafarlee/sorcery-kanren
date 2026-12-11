#!/usr/bin/env -S guix shell --pure -m manifest.scm dash -- dash
guile -L src/ tests/*.scm
