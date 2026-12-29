##############################################################################
# LOGBREW CLI - INSTALL & UPDATE
##############################################################################

npm install -g logbrew-cli@latest                # Install native binary via npm (no install scripts)
npx logbrew-cli@latest --version                 # Run once without a global install
cargo install logbrew-cli                        # Build and install from crates.io (Rust 1.87+)
brew trust --formula LogBrewCo/tap/logbrew && brew install LogBrewCo/tap/logbrew  # Install via Homebrew
sudo snap install logbrew                        # Install on Linux via Snap
scoop bucket add logbrew https://github.com/LogBrewCo/scoop-bucket && scoop install logbrew  # Install on Windows via Scoop
mise use -g github:LogBrewCo/cli                 # Install via mise
nix profile install github:LogBrewCo/cli         # Install via Nix flakes
logbrew version --json                           # Print installed CLI version as JSON


##############################################################################
# LOGBREW CLI - AUTHENTICATION & HEALTH
##############################################################################

logbrew login                                    # Sign in via browser callback (default provider: GitHub)
logbrew login --provider gitlab                  # Sign in with a specific provider
logbrew login --device                           # Device code sign-in for containers, CI, or remote shells
logbrew whoami                                   # Show the authenticated account identity
logbrew status                                   # Check API reachability and current auth state
logbrew doctor --project <project_id>            # Verify project credentials and ingest health
logbrew usage --json                             # Check current monthly plan usage
logbrew logout                                   # Revoke the stored session and remove local credentials


##############################################################################
# LOGBREW CLI - PROJECT SETUP & KEYS
##############################################################################

logbrew setup                                    # Detect framework, install SDK, write env key, send test event
logbrew setup --json                             # Preview a non-mutating SDK installation plan as JSON
logbrew setup --yes --json                       # Non-interactive setup for scripts and coding agents
logbrew projects --json                          # List projects accessible to the current account
logbrew projects create "Checkout API" --kind server --runtime node --environment production --ingest-key-file ~/.logbrew/checkout.key --json  # Create a project and write its one-time key to an owner-only file
logbrew projects keys list <project_id> --json   # List project keys (prefixes and status only, never full keys)
logbrew projects keys create <project_id> --kind read --label "CI read key" --ingest-key-file ~/.logbrew/ci-read.key --json  # Create a scoped key (sdk, browser, server, cli, artifact, read)
logbrew projects keys revoke <project_id> <key_id> --yes --json  # Revoke a project key immediately
logbrew projects filters <project_id> --message "*ResizeObserver*" --bots on --json  # Configure inbound filters to drop noisy events before storage
logbrew projects archive <project_id> --yes --json  # Soft-archive an inactive project
logbrew projects restore <project_id> --json     # Restore an archived project


##############################################################################
# LOGBREW CLI - LOGS, ISSUES, TRACES & METRICS
##############################################################################

logbrew read logs --severity error --environment production --since 24h --json  # Query error logs over the last 24 hours
logbrew logs error checkout failed --release checkout@1 --environment production  # Search logs by severity, text, release, and environment
logbrew search checkout --environment production --json  # Full-text log search with JSON output
logbrew issues open --release checkout@1 --environment production --json  # List unresolved issues for a release
logbrew issue <issue_id> --json                  # Inspect an issue and its metadata
logbrew explain issue <issue_id> --json          # Explain an issue with correlated stack frames, logs, and traces
logbrew traces --service checkout-api --status error --since 24h --json  # List failing distributed traces for a service
logbrew trace <trace_id> --json                  # Inspect all spans in a trace
logbrew explain trace <trace_id> --json          # Summarize slow spans and failure points in a trace
logbrew read metrics --name http.server.duration --since 24h --json  # Query application metrics
logbrew read actions --name checkout_failed --environment production --json  # Query structured user or system actions
logbrew watch --severity error,critical --json   # Stream live error and critical events over WebSocket


##############################################################################
# LOGBREW CLI - ISSUE TRIAGE & OWNERSHIP
##############################################################################

logbrew resolve <issue_id> --json                # Mark an issue resolved
logbrew reopen <issue_id> --json                 # Reopen a resolved or ignored issue
logbrew ignore <issue_id> --json                 # Ignore an issue
logbrew issues priority high <issue_id> --json   # Set issue priority (high, medium, low)
logbrew issues assign me <issue_id> --json       # Assign an issue to yourself, a user ID, or team:<team_id>
logbrew issues archive <issue_id> --until escalating --json  # Archive an issue until it escalates again
logbrew issues ownership set --project <project_id> --codeowners CODEOWNERS --json  # Import ownership routing rules from CODEOWNERS


##############################################################################
# LOGBREW CLI - RELEASES, DEPLOYS & PRODUCT ANALYTICS
##############################################################################

logbrew read releases --environment production --json  # List recorded releases for an environment
logbrew deploy ci-run-42 --project <project_id> --release checkout@1 --environment production --service checkout-api --status succeeded --started-at 2026-08-10T12:00:00Z --finished-at 2026-08-10T12:02:00Z --json  # Record a deployment marker
logbrew explain release checkout@1 --project <project_id> --environment production --service checkout-api --json  # Compare release health against the previous release
logbrew debug-artifacts upload dist --project <project_id> --release checkout@1 --environment production --service checkout-web --json  # Upload source maps or native debug symbols
logbrew analytics funnel --project <project_id> --since 24h --step page-view /pricing --step interaction signup_completed --json  # Compute a conversion funnel
logbrew analytics retention --project <project_id> --since 30d --start-kind page-view --start-event /signup --return-kind interaction --return-event dashboard_opened --json  # Compute returning user retention


##############################################################################
# LOGBREW CLI - LOCAL COLLECTOR & MCP FOR AI CODING AGENTS
##############################################################################

logbrew local                                    # Run a loopback-only OTLP/HTTP collector on 127.0.0.1:4318 with no account
logbrew local --port 4318 --json                 # Stream local SDK telemetry as newline-delimited JSON
logbrew mcp install --dry-run                    # Preview hosted MCP server config changes for detected agent clients
logbrew mcp install --client claude --yes        # Configure hosted MCP (https://logbrew.co/mcp) for claude, cursor, vscode, codex, or opencode
logbrew mcp serve                                # Run a read-only local stdio MCP server reusing stored CLI credentials
logbrew mcp serve --project <project_id>         # Restrict the local stdio MCP server to specific projects
logbrew mcp grants --json                        # List connected OAuth MCP clients and approved projects
logbrew mcp revoke <grant_id> --yes              # Revoke a connected MCP client grant


##############################################################################
# LOGBREW CLI - HELP & EXAMPLES
##############################################################################

logbrew examples                                 # Print common first-run, troubleshooting, and JSON workflow examples
logbrew help json                                # Show JSON output and agent detection rules

# Docs: https://docs.logbrew.co/guides/cli
# Source: https://github.com/LogBrewCo/cli
# Every command verified against logbrew 0.1.102 (`logbrew --help`).
