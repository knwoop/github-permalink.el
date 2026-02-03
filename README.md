# github-permalink.el

Copy GitHub permalink for current file and line to clipboard in Emacs.

The permalink uses the commit hash, ensuring the link remains valid even after branch deletion.

## Installation

### use-package with vc (Emacs 29+)

```elisp
(use-package github-permalink
  :vc (:fetcher github :repo "knwoop/github-permalink.el")
  :bind ("C-c g l" . github-permalink-copy))
```

### Manual

1. Clone this repository
2. Add to your `load-path`
3. `(require 'github-permalink)`

## Usage

- `M-x github-permalink-copy` - Copy permalink for current line
- With active region - Copies permalink with line range (e.g., `#L10-L20`)

### Suggested keybinding

```elisp
(global-set-key (kbd "C-c g l") #'github-permalink-copy)
```

## Example

When you run `github-permalink-copy` on line 42, it copies:

```
https://github.com/user/repo/blob/abc123def.../path/to/file.el#L42
```

With a region selected from line 10 to 20:

```
https://github.com/user/repo/blob/abc123def.../path/to/file.el#L10-L20
```

## Supported Remote URL Formats

- `git@github.com:user/repo.git`
- `ssh://git@github.com/user/repo.git`
- `https://github.com/user/repo.git`
- `https://github.com/user/repo`

## License

MIT
