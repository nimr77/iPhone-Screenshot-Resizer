/// Top-level actions available from the main menu.
enum MenuAction {
  startWizard,
  viewDeviceCatalog,
  help,
  about,
  checkForUpdates,
  quit;

  String get description => switch (this) {
    MenuAction.startWizard =>
      'Batch-resize screenshots for App Store / Play Store submission',
    MenuAction.viewDeviceCatalog => 'See every supported device resolution',
    MenuAction.help => 'Keyboard shortcuts and usage tips',
    MenuAction.about => 'Version & project information',
    MenuAction.checkForUpdates =>
      'Compares the bundled nocterm version against pub.dev',
    MenuAction.quit => 'Exit the application',
  };

  String get label => switch (this) {
    MenuAction.startWizard => 'Resize Screenshots',
    MenuAction.viewDeviceCatalog => 'Browse Device Catalog',
    MenuAction.help => 'Help',
    MenuAction.about => 'About',
    MenuAction.checkForUpdates => 'Check for nocterm Updates',
    MenuAction.quit => 'Quit',
  };
}
