BUNDLE= /opt/homebrew/opt/ruby/bin/bundle
LOCAL= _site
RM= rm -rf

help:
	@echo "install -- install the Gemfile"
	@echo "upgrade -- update ignoring Gemfile.lock"
	@echo "build   -- build a one-off localhost version at '${LOCAL}'"
	@echo "serve   -- serve at 0.0.0.0:80 from '${LOCAL}'"
	@echo "prod    -- build a one-off production version at '${LOCAL}'"
	@echo "clean   -- remove '${LOCAL}'"

install:
	$(BUNDLE) config set --local path "vendor/bundle"
	$(BUNDLE) install

upgrade:
	$(BUNDLE) update --all

build:
	$(BUNDLE) exec jekyll build --destination $(LOCAL)

serve:
	$(BUNDLE) exec jekyll serve --destination $(LOCAL) -P 80 -H 0.0.0.0 --livereload

prod:
	JEKYLL_ENV=production $(BUNDLE) exec jekyll build --destination $(LOCAL)

clean :
	$(RM) $(LOCAL)
