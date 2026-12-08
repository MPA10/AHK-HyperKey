const { MarkdownView, Plugin, View } = require("obsidian");

class HyperKeyFileExplorerContext extends Plugin {
    onload() {
        this.focusedArea = this.detectFocusedArea() || "editor";
        this.lastFocusedExplorerItem = null;
        this.explorerMenu = null;

        this.registerDomEvent(window, "keydown", (event) => {
            if (this.explorerMenu && event.key === "Escape"
                && !event.ctrlKey && !event.altKey && !event.shiftKey && !event.metaKey) {
                // Obsidian's menu scope already handled Escape. Prevent the
                // workspace from also using it to focus the note editor.
                event.preventDefault();
            }
        }, true);

        this.registerDomEvent(document, "focusin", (event) => {
            this.rememberFocus(event.target);
        }, true);

        this.registerDomEvent(document, "mousedown", (event) => {
            this.rememberFocus(event.target);
        }, true);

        this.registerDomEvent(document, "keydown", () => {
            this.rememberFocus(document.activeElement);
        }, true);

        this.addCommand({
            id: "toggle-file-explorer-focus",
            name: "File Explorer: Toggle focus",
            callback: () => this.toggleFileExplorerFocus()
        });

        this.addCommand({
            id: "open-context-menu-on-focused-item",
            name: "File Explorer: Open context menu on focused item",
            callback: () => this.openContextMenu()
        });

        // Keep hotkeys assigned to the helper's reveal command working.
        this.addCommand({
            id: "reveal-current-file-in-navigation",
            name: "File Explorer: Reveal current file in navigation (HyperKey)",
            callback: () => this.app.commands.executeCommandById("file-explorer:reveal-active-file")
        });
    }

    toggleFileExplorerFocus() {
        const currentArea = this.detectFocusedArea() || this.focusedArea;

        if (currentArea === "explorer") {
            const workspace = this.app.workspace;
            const noteLeaf = workspace.getMostRecentLeaf();
            if (!noteLeaf) {
                return;
            }

            // Reveal can leave the Explorer as the active workspace leaf
            // even after Obsidian's editor:focus command runs.
            workspace.setActiveLeaf(noteLeaf, { focus: true });

            const noteView = noteLeaf.view;
            if (noteView instanceof MarkdownView && noteView.getMode() === "source"
                && !noteView.editor.hasFocus()) {
                // The active note can still lack keyboard focus in CodeMirror.
                noteView.containerEl
                    .querySelector('.markdown-source-view .cm-content[contenteditable="true"]')
                    ?.focus({ preventScroll: true });
            }

            this.focusedArea = "editor";
            this.lastFocusedExplorerItem = null;
        } else {
            this.app.commands.executeCommandById("file-explorer:open");
            this.focusedArea = "explorer";
        }
    }

    openContextMenu() {
        if (this.explorerMenu) {
            this.explorerMenu.hide();
            return;
        }

        const item = this.findFocusedExplorerItem();

        if (!item) {
            // Preserve the normal note-editor behavior when the File Explorer
            // does not contain the keyboard focus.
            this.app.commands.executeCommandById("editor:context-menu");
            return;
        }

        const rect = item.getBoundingClientRect();
        const clientX = Math.round(rect.left + Math.min(32, rect.width / 2));
        const clientY = Math.round(rect.top + rect.height / 2);

        const event = new MouseEvent("contextmenu", {
            bubbles: true,
            cancelable: true,
            view: window,
            button: 2,
            buttons: 2,
            clientX,
            clientY,
            screenX: clientX,
            screenY: clientY
        });

        const workspace = this.app.workspace;
        const rememberMenu = (menu, _files, source) => {
            if (source !== "file-explorer-context-menu") {
                return;
            }
            this.explorerMenu = menu;
            menu.onHide(() => {
                // Keep the menu reference through the rest of the Escape event.
                window.setTimeout(() => {
                    if (this.explorerMenu === menu) {
                        this.explorerMenu = null;
                    }
                }, 0);
            });
        };
        const fileMenu = workspace.on("file-menu", rememberMenu);
        const filesMenu = workspace.on("files-menu", rememberMenu);
        try {
            item.dispatchEvent(event);
        } finally {
            workspace.offref(fileMenu);
            workspace.offref(filesMenu);
        }
    }

    findFocusedExplorerItem() {
        const explorer = this.getActiveExplorerView();
        // Reveal and keyboard navigation can focus a tree item while the
        // browser's activeElement is still the editor or the pane container.
        const focusedRow = explorer?.tree?.focusedItem?.selfEl;
        if (this.getExplorerItem(focusedRow) && this.isVisible(focusedRow)) {
            return focusedRow;
        }

        const activeItem = this.getExplorerItem(document.activeElement);
        if (activeItem && this.isVisible(activeItem)) {
            return activeItem;
        }

        const area = this.detectFocusedArea() || this.focusedArea;
        if (area !== "explorer") {
            return null;
        }

        const selectors = [
            ".nav-file-title.has-focus",
            ".nav-folder-title.has-focus",
            ".nav-file-title.is-selected",
            ".nav-folder-title.is-selected"
        ];

        const scope = explorer?.containerEl || document;
        for (const selector of selectors) {
            const item = Array.from(scope.querySelectorAll(selector))
                .find((element) => this.isVisible(element));
            if (item) {
                return item;
            }
        }

        return this.lastFocusedExplorerItem && this.isVisible(this.lastFocusedExplorerItem)
            ? this.lastFocusedExplorerItem
            : null;
    }

    getActiveExplorerView() {
        const view = this.app.workspace.getActiveViewOfType(View);
        return view?.getViewType() === "file-explorer" ? view : null;
    }

    rememberFocus(target) {
        const explorerItem = this.getExplorerItem(target);
        if (explorerItem) {
            this.focusedArea = "explorer";
            this.lastFocusedExplorerItem = explorerItem;
            return;
        }

        if (this.isExplorerElement(target)) {
            this.focusedArea = "explorer";
            return;
        }

        if (this.isEditorElement(target)) {
            this.focusedArea = "editor";
            this.lastFocusedExplorerItem = null;
        }
    }

    detectFocusedArea() {
        const activeElement = document.activeElement;
        if (this.getActiveExplorerView() || this.isExplorerElement(activeElement)) {
            return "explorer";
        }
        if (this.isEditorElement(activeElement)
            || this.app.workspace.getActiveViewOfType(MarkdownView)) {
            return "editor";
        }
        return null;
    }

    getExplorerItem(element) {
        return element?.closest?.(".nav-file-title, .nav-folder-title") || null;
    }

    isExplorerElement(element) {
        return Boolean(element?.closest?.(
            '[data-type="file-explorer"], .nav-files-container, .nav-file-title, .nav-folder-title'
        ));
    }

    isEditorElement(element) {
        return Boolean(element?.closest?.(
            ".cm-editor, .cm-content, .markdown-source-view, .markdown-preview-view, .markdown-reading-view"
        ));
    }

    isVisible(element) {
        const style = window.getComputedStyle(element);
        return style.display !== "none"
            && style.visibility !== "hidden"
            && element.getClientRects().length > 0;
    }
}

module.exports = HyperKeyFileExplorerContext;
