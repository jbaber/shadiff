INSTALL_LOC ?= $$HOME/bin
VIM_COLOR_LOC ?= $$HOME/.vim/colors
VIM_PLUGINS_LOC ?= $$HOME/.vim/pack/plugins/start

all:
	@echo "'make install' to put the executable in ${INSTALL_LOC},"
	@echo "                 vim-fugitive plugin in ${VIM_PLUGINS_LOC},"
	@echo "             and diffing colorscheme in ${VIM_COLOR_LOC}"
	@echo
	@echo "Change where these are installed by setting these environment"
	@echo "variables:"
	@echo
	@echo "INSTALL_LOC"
	@echo "VIM_COLOR_LOC"
	@echo "VIM_PLUGINS_LOC"

install: shadiff just_for_diffing.vim
	mkdir -p ${INSTALL_LOC}
	cp -i $< ${INSTALL_LOC}
	chmod u+x ${INSTALL_LOC}/$<
	mkdir -p ${VIM_COLOR_LOC}
	cp -i $(word 2, $^) ${VIM_COLOR_LOC}
	mkdir -p ${VIM_PLUGINS_LOC}
	-cd ${VIM_PLUGINS_LOC} && git clone https://github.com/tpope/vim-fugitive.git
	@echo
	@echo Make sure ${INSTALL_LOC} is in your $$'PATH'
