;;; github-permalink.el --- Copy GitHub permalink for current line -*- lexical-binding: t -*-

;; Copyright (C) 2026 knwoop

;; Author: knwoop
;; Version: 0.1.0
;; Package-Requires: ((emacs "25.1"))
;; Keywords: convenience, vc, github
;; URL: https://github.com/knwoop/github-permalink.el

;; This file is not part of GNU Emacs.

;; This program is free software: you can redistribute it and/or modify
;; it under the terms of the MIT License.

;;; Commentary:

;; This package provides a simple command to copy a GitHub permalink
;; for the current file and line to the clipboard.
;;
;; The permalink uses the commit hash, ensuring the link remains valid
;; even after branch deletion.
;;
;; Usage:
;;   M-x github-permalink-copy
;;
;; Or bind it to a key:
;;   (global-set-key (kbd "C-c g l") #'github-permalink-copy)
;;
;; When a region is active, the permalink will include a line range
;; (e.g., #L10-L20).

;;; Code:

(defgroup github-permalink nil
  "Copy GitHub permalink for current line."
  :group 'convenience
  :prefix "github-permalink-")

;;;###autoload
(defun github-permalink-copy ()
  "Copy GitHub permalink for current file and line to clipboard.
When a region is active, include the line range in the URL."
  (interactive)
  (if-let ((file-path (buffer-file-name)))
      (let* ((git-root (string-trim (shell-command-to-string "git rev-parse --show-toplevel")))
             (remote-url (string-trim (shell-command-to-string "git remote get-url origin")))
             (commit (string-trim (shell-command-to-string "git rev-parse HEAD")))
             (relative-path (file-relative-name file-path git-root))
             (line-num (line-number-at-pos))
             (line-spec (if (use-region-p)
                            (format "L%d-L%d"
                                    (line-number-at-pos (region-beginning))
                                    (line-number-at-pos (region-end)))
                          (format "L%d" line-num)))
             (github-url (github-permalink--convert-remote-url remote-url))
             (full-url (format "%s/blob/%s/%s#%s" github-url commit relative-path line-spec)))
        (kill-new full-url)
        (message "Copied: %s" full-url))
    (message "Buffer is not visiting a file")))

(defun github-permalink--convert-remote-url (remote-url)
  "Convert REMOTE-URL to GitHub HTTPS URL format."
  (cond
   ((string-match "git@github\\.com:\\(.+\\)\\.git" remote-url)
    (format "https://github.com/%s" (match-string 1 remote-url)))
   ((string-match "ssh://git@github\\.com/\\(.+\\)\\.git" remote-url)
    (format "https://github.com/%s" (match-string 1 remote-url)))
   ((string-match "https://github\\.com/\\(.+\\)\\.git" remote-url)
    (format "https://github.com/%s" (match-string 1 remote-url)))
   ((string-match "https://github\\.com/\\(.+\\)" remote-url)
    (format "https://github.com/%s" (match-string 1 remote-url)))
   (t remote-url)))

(provide 'github-permalink)
;;; github-permalink.el ends here
