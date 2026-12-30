{
  // Transforms each element using the function f.
  mapItemTemplates(f): { itemTemplates: std.map(f, super.itemTemplates) },
  // Deploy Argo CD Applications within this helm release (default: `{}` (See [values.yaml]))
  withApplications(applications): { applications: applications },
  // Deploy Argo CD Applications within this helm release (default: `{}` (See [values.yaml]))
  //
  // **Note:** This function merges passed data with existing values
  withApplicationsMixin(applications): { applications+: applications },
  // Deploy Argo CD ApplicationSets within this helm release (default: `{}` (See [values.yaml]))
  withApplicationsets(applicationsets): { applicationsets: applicationsets },
  // Deploy Argo CD ApplicationSets within this helm release (default: `{}` (See [values.yaml]))
  //
  // **Note:** This function merges passed data with existing values
  withApplicationsetsMixin(applicationsets): { applicationsets+: applicationsets },
  // DEPRECATED - Please refer [Deprecation Notice](https://github.com/argoproj-labs/argocd-extensions?tab=readme-ov-file#deprecation-notice) for more info. (default: `{}` (See [values.yaml]))
  withExtensions(extensions): { extensions: extensions },
  // DEPRECATED - Please refer [Deprecation Notice](https://github.com/argoproj-labs/argocd-extensions?tab=readme-ov-file#deprecation-notice) for more info. (default: `{}` (See [values.yaml]))
  //
  // **Note:** This function merges passed data with existing values
  withExtensionsMixin(extensions): { extensions+: extensions },
  // Deploy Argo CD Applications/ApplicationSets/Projects within this helm release (default: `[]` (See [values.yaml]))
  withItemTemplates(itemTemplates): { itemTemplates: if std.isArray(v=itemTemplates) then itemTemplates else [itemTemplates] },
  // Deploy Argo CD Applications/ApplicationSets/Projects within this helm release (default: `[]` (See [values.yaml]))
  //
  // **Note:** This function appends passed data to existing values
  withItemTemplatesMixin(itemTemplates): { itemTemplates+: if std.isArray(v=itemTemplates) then itemTemplates else [itemTemplates] },
  // Deploy Argo CD Projects within this helm release (default: `{}` (See [values.yaml]))
  withProjects(projects): { projects: projects },
  // Deploy Argo CD Projects within this helm release (default: `{}` (See [values.yaml]))
  //
  // **Note:** This function merges passed data with existing values
  withProjectsMixin(projects): { projects+: projects },
}
