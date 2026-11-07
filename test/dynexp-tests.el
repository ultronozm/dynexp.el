;;; -*- lexical-binding: t; -*-
;;; dynexp-tests.el --- Tests for dynexp

(require 'ert)
(require 'dynexp)

(ert-deftest dynexp-mode-expansion-and-navigation ()
  (with-temp-buffer
    (text-mode)
    (setq-local local-abbrev-table (make-abbrev-table))
    (define-abbrev local-abbrev-table "snippet" "\\(<+++>\\)<++>" #'dynexp)
    (abbrev-mode -1)
    (let ((space (key-binding (kbd "SPC")))
          (tab (key-binding (kbd "TAB"))))
      (dynexp-mode 1)
      (insert "snippet")
      (call-interactively (key-binding (kbd "SPC")))
      (should (equal (buffer-string) "\\(\\)<++>"))
      (insert "x")
      (call-interactively (key-binding (kbd "TAB")))
      (should (equal (buffer-string) "\\(x\\)"))
      (should (eobp))
      (dynexp-mode -1)
      (should (eq (key-binding (kbd "SPC")) space))
      (should (eq (key-binding (kbd "TAB")) tab))
      (should abbrev-mode))))

;;; dynexp-tests.el ends here
