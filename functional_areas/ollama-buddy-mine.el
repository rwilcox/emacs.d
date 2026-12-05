(provide 'ollama-buddy-mine)

(use-package ollama-buddy
  :load-path "~/.emacs.d/vendor/ollama-buddy"
  :ensure t
  :bind
  ("C-c o" . ollama-buddy-menu)
  ("C-c O" . ollama-buddy-transient-menu-wrapper)
  :config
    (require 'ollama-buddy-provider)
   (ollama-buddy-provider-create
   :name "Gemini" :prefix "g:" :api-type 'gemini
   :api-key (lambda () (auth-source-pick-first-password
                        :host "ollama-buddy-gemini" :user "apikey"))
   :endpoint "https://generativelanguage.googleapis.com/v1beta/models/%s:generateContent"
   :models-endpoint "https://generativelanguage.googleapis.com/v1/models"
   :models-filter (lambda (id) (string-match-p "gemini" id)))
   ;; Free ? for typing; menu remains on C-c O
   (define-key ollama-buddy-mode-map (kbd "?") #'self-insert-command)
   )

(require 'ollama-buddy)
