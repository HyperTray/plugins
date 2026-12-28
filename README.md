# HyperTray community plugins

Open **Community Plugins** in HyperTray 1.3, select a monitor, review every file and choose **Install & Run**. Each installation gets its own folder and settings. Scripts run with your account permissions. Settings are plain text. Keep credentials in Keychain or an authenticated CLI.

Browse [the plugins](plugins/) or [the scripting reference](https://hypertray.app/docs/scripts). HyperTray reads catalog.json on demand. Installed copies run offline and never update automatically. Remove the monitor before reinstalling to upgrade. Local files and history remain in the installation folder for recovery.

## Contribute a monitor

1. Fork this repo. Copy [disk](plugins/disk) to a new lowercase slug under plugins/. For a configurable monitor with a button, see [preview](plugins/preview).
2. Edit plugin.json. Match id to the folder. Set name, description (include dependencies, network destinations and side effects), semantic version, interval in seconds (30–86400), and entry (a Bash filename). Bump version when behavior changes.
3. List parameters as objects with key (HT_ followed by uppercase letters, digits or underscores), label and value (string default, empty requires input). Read them as quoted environment variables in the monitor and actions. Map action IDs to adjacent Bash filenames in actions. Use [] and {} respectively when unused.
4. Use macOS Bash 3.2 and paths relative to the script. Print one HyperTray JSON object within five seconds. Use status: for action feedback. Avoid eval, remote code, embedded secrets and unrequested writes. Test manually with sample settings and missing dependencies.
5. Run python3 build.py and commit the regenerated catalog.json with your folder. Open a PR with sample output, testing steps and a list of permissions. Contributions are MIT licensed. Reviewers should inspect all scripts, including actions, before merging. CI checks syntax and catalog consistency without launching monitors.

Schema 1 embeds all declared files as UTF-8 strings in each entry’s files map. This keeps preview and installation identical even if main changes. The separate [xbar library](https://github.com/matryer/xbar-plugins) stays upstream under its own licensing terms.
