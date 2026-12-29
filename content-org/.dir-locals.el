;; Applies to every .org file under content-org/.
;; Emacs asks once whether these `eval' forms are safe: answer `!' to remember.
((org-mode
  . ((org-hugo-section . "blog")
     ;; The Hugo root is the closest parent folder containing hugo.toml,
     ;; so posts can be nested at any depth without #+hugo_base_dir.
     (eval . (setq-local org-hugo-base-dir
                         (locate-dominating-file default-directory "hugo.toml")))
     ;; Re-export the post to content/ every time the file is saved.
     (eval . (org-hugo-auto-export-mode)))))
