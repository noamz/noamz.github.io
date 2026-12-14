all: README.html

README.html: README.md
	pandoc -s --metadata pagetitle="CSE301" --css=common/style.css $< -o $@
