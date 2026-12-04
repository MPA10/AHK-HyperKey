const { Plugin } = require("obsidian");

class HyperKeyFileExplorerContext extends Plugin {
    onload() {
        this.focusedArea = this.detectFocusedArea() || "editor";
        this.lastFocusedExplorerItem = null;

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
    }

    toggleFileExplorerFocus() {
        const currentArea = this.detectFocusedArea() || this.focusedArea;

        if (currentArea === "explorer") {
            this.app.commands.executeCommandById("editor:focus");
            this.focusedArea = "editor";
            this.lastFocusedExplorerItem = null;
        } else {
            this.app.commands.executeCommandById("file-explorer:open");
            this.focusedArea = "explorer";
        }
    }

    openContextMenu() {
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

        item.dispatchEvent(new MouseEvent("contextmenu", {
            bubbles: true,
            cancelable: true,
            view: window,
            button: 2,
            buttons: 2,
            clientX,
            clientY,
            screenX: clientX,
            screenY: clientY
        }));
    }

    findFocusedExplorerItem() {
        const activeItem = this.getExplorerItem(document.activeElement);
        if (activeItem && this.isVisible(activeItem)) {
            return activeItem;
        }

        // Only inspect Explorer selection/focus state when the Explorer is
        // actually the focused area. The current note has .is-active even
        // while the editor is focused, so .is-active must never be used here.
        if (this.detectFocusedArea() !== "explorer" && this.focusedArea !== "explorer") {
            return null;
        }

        const selectors = [
            ".nav-file-title.has-focus",
            ".nav-folder-title.has-focus",
            ".nav-file-title.is-selected",
            ".nav-folder-title.is-selected"
        ];

        for (const selector of selectors) {
            const item = Array.from(document.querySelectorAll(selector))
                .find((element) => this.isVisible(element));
            if (item) {
                return item;
            }
        }

        return this.lastFocusedExplorerItem && this.isVisible(this.lastFocusedExplorerItem)
            ? this.lastFocusedExplorerItem
            : null;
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
        if (this.isExplorerElement(activeElement)) {
            return "explorer";
        }
        if (this.isEditorElement(activeElement)) {
            return "editor";
        }
        return null;
    }

    getExplorerItem(element) {
        return element?.closest?.(".nav-file-title, .nav-folder-title") || null;
    }

    isExplorerElement(element) {
        return Boolean(element?.closest?.(
            ".nav-files-container, .nav-file-title, .nav-folder-title"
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
