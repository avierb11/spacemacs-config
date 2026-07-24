(require 'org-roam-node)

(defun my/title-from-link (link)
  "Get the note title from a link with the form [[id:...][Note Title]]"
  (let* (
         (tokens (string-split link (regexp-quote "][")))
         (link-token (nth 1 tokens))
         (final-token (string-replace "]]" "" link-token)))
    final-token))


(defun my/org-roam-get-children-by-title (parent-title)
  "Return a list of node IDs whose PARENT property contains PARENT-TITLE."
  (org-roam-db-query
   (concat "SELECT * FROM nodes WHERE properties LIKE '%%PARENT%%" parent-title "%%'")))
