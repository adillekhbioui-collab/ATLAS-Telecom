| Step | Work                                                                                                                                                  | Done when                                                          | Hours |
| ---- | ----------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------ | ----- |
| 0.1  | Turn the project folder into a Git repository: check what `.gitignore` excludes, make the first commit, optionally create a private GitHub repository | First commit exists and `_archive/` is not in it                   | 0.5   |
| 0.2  | Build the Ubuntu VM in VMware; reach it from Windows by SSH and from VS Code                                                                          | You edit a file in the VM from VS Code                             | 1.5   |
| 0.3  | Install Docker and Containerlab; switch on the kernel's MPLS support; start a two-node test lab                                                       | Two containers ping each other                                     | 1     |
| 0.4  | Mini-lab: edge, core, edge. Routing and label distribution between them                                                                               | The edges have a label session through the core                    | 1.5   |
| 0.5  | Add one VPN with a host on each side                                                                                                                  | Host reaches host; a capture on the core link shows two labels     | 1     |
| 0.6  | Measure memory and VM responsiveness; check the reverse-path filter question and the traffic-control tool; write the R0 result                        | `verification.md` has the R0 entries and a go or fallback decision | 0.5   |

## Step 0.1: set up GitHub repo
we have connected the GitHub repo to our project folder https://github.com/adillekhbioui-collab/ATLAS-Telecom ,making sure that the designated component are ignored and not tracked or staged at all.

## Step 0.2: set up the VM machine


