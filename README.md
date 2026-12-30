# learn-azure-container-registry

Lab repo for **Learn Azure, Part 12** on [vikigandhi.com](https://vikigandhi.com/blog/): a tiny Node.js app in a **private Azure Container Registry**, run on Azure Container Apps, pulled with a **managed identity**. No registry password is stored anywhere.

- `registry.bicep`: the registry, a user-assigned identity and its AcrPull role. Deployed once, by you.
- `main.bicep`: the Container Apps environment and the app. Deployed by the pipeline.
- `.github/workflows/deploy.yml`: builds the image, pushes it to the registry and deploys, signing in to Azure with OIDC.
