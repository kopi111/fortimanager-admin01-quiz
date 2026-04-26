import '../models/models.dart';

// Study topics for the FortiManager 7.6 Administrator-01 exam.
// Each topic has a detailed readable lesson and a list of indices into the
// practiceTests[0].questions list (0-indexed) for the per-topic mini-quiz.

const _topic1 = StudyTopic(
  id: 'adoms_workflow',
  title: 'ADOMs, Workspace & Workflow Mode',
  subtitle: 'Multi-tenant administration and change control',
  lesson: """
**ADOMs (Administrative Domains)** group managed devices logically so different teams or customers see only their own slice of FortiManager. A device belongs to one ADOM, and admins are scoped to one or more ADOMs. Accounts with the **Super_User** profile see every ADOM.

**ADOM modes (device assignment)**
- **Normal mode** — a FortiGate plus all its VDOMs lives in a single ADOM.
- **Advanced mode** — required to put a single FortiGate's VDOMs in different ADOMs (e.g., VDOM root in Site1, VDOM HR in Site2).

**Concurrency / change-control modes** (System Settings > All ADOMs > More > Workspace, or `config system global / set workspace-mode <mode>`):
- **Disabled** — no locking, free-for-all editing (not recommended for teams).
- **Workspace (ALL ADOMs)** = `workspace-mode normal` — admin must lock an ADOM to edit it; other admins get read-only. Different admins can lock different ADOMs in parallel.
- **Workspace (per-ADOM)** = `workspace-mode per-adom` — same idea but locking is configurable per ADOM. Also enables **policy package locking** so an admin can lock a single package instead of the whole ADOM.
- **Workflow (ALL ADOMs)** = `workspace-mode workflow` — every change becomes a session that must be **submitted and approved** by an authorized approver before it can be installed. Pick this when an exam answer talks about "central approval" or "second pair of eyes before install".

Workflow and workspace are mutually exclusive. **Workflow + ADOM lock** is the answer for change-governance questions; **workspace** is the answer for pure concurrency.

**Global ADOM** owns global header and footer policies. When a global policy package is **assigned** to a regular ADOM, every new policy package in that ADOM automatically inherits it. Customer admins scoped only to their own ADOM **cannot** edit global header/footer policies — only an admin with global-ADOM access can.

**ADOM upgrade gotcha**: when you upgrade FortiManager firmware, ADOM database versions are **not** automatically upgraded — you must upgrade them manually afterward. Trim ADOM revisions first to avoid extremely slow upgrades.

**ADOM move best practice**: when you move a FortiGate to a different ADOM, shared **policy packages and objects do NOT move with it**. You must re-import the device's policies into the new ADOM via the Import Configuration wizard.

**Key takeaways**
- Four concurrency modes: **Disabled / Workspace ALL ADOMs (normal) / Workspace Per-ADOM / Workflow ALL ADOMs**.
- Workflow = approval-based change control. Workspace = pure locking.
- Per-ADOM workspace adds **policy package locking**.
- **Advanced ADOM mode** is required to split a FortiGate's VDOMs across ADOMs.
- Global header/footer policies need **global-ADOM access** to edit.
- Firmware upgrade does **not** auto-upgrade ADOM versions; trim revisions first.
- Moving a device to a new ADOM **leaves policies/objects behind** — re-import them.
""",
  questionIndices: [0, 4, 14, 15, 18],
);

const _topic2 = StudyTopic(
  id: 'high_availability',
  title: 'FortiManager High Availability',
  subtitle: 'Cluster modes, what syncs, failover behaviour',
  lesson: """
FortiManager **HA** is a cluster of one **primary** and up to **four secondary** units that share the configuration database. The primary handles all writes; secondaries hold a continuously synced copy and are ready to take over. Configure under **System Settings > HA**.

**Operation modes**
- **Standalone** — HA disabled, single unit.
- **Primary** — active node serving GUI/API and all writes.
- **Secondary** — passive node, syncs from primary, ready to take over.

**Failover modes**
- **Manual mode** (default) — uses **heartbeat** between members. If the **primary** fails, an admin manually promotes a secondary. If a **secondary** fails, the primary keeps trying to sync to the dead peer; the admin must **remove the failed peer's IP** from the primary's HA configuration to clean up. **Promoting a secondary in manual mode does not require a reboot.**
- **Automatic / VRRP mode** — VRRP is enabled and a virtual IP floats between members. If the primary's **monitored interface** fails, a healthy secondary is promoted automatically. **Failover is transparent to administrators** — no reboot, no peer-IP change. The recovered unit rejoins as a secondary and resyncs.

**Heartbeat**
- Heartbeat traffic uses **TCP port 5199**.
- Default **Heartbeat Interval** = 10s, **Failover Threshold** = 30 (missed heartbeats before failover triggers).

**What synchronises across the HA cluster**
- Configuration database (ADOMs, policy packages, objects, device DB).
- Scripts, reports, ADOM revisions.
- System settings (admins, profiles, certificates).

**What does NOT synchronise** (each member must download its own copy):
- **FortiGuard packages** — antivirus / IPS database, web filter, antispam.
- That's why the cluster status panel can show **Module Data Synchronized = 0.0 KB** — packages aren't shared, by design.

**Common exam patterns**
- "Monitored interface fails on primary" → automatic mode handles it transparently; admin does nothing.
- "Secondary device fails (manual mode)" → admin removes the failed peer IP from the primary.
- "Promote secondary to primary" → no reboot needed in manual mode.

**Key takeaways**
- Cluster = **1 primary + up to 4 secondaries**.
- **Manual** mode (heartbeat-only) vs **Automatic** mode (VRRP) — pick based on whether failover should be hands-on or transparent.
- Heartbeat = **TCP/5199**, default 10s interval, 30 threshold.
- **FortiGuard packages do NOT sync** between HA members.
- Monitored-interface failure on the primary in automatic mode = **transparent failover**.
- Failed secondary in manual mode = **remove its peer IP** on the primary.
""",
  questionIndices: [1],
);

const _topic3 = StudyTopic(
  id: 'policy_packages',
  title: 'Policy Packages & Installation',
  subtitle: 'Central policy editing, Install Wizard, install statuses',
  lesson: """
A **policy package** is FortiManager's container for the firewall policies, NAT rules, and security profiles that get installed onto one or more target FortiGates/VDOMs. Packages live in **Policy & Objects**. One device can be the install target of multiple packages, and one package can target multiple devices.

**Install Wizard** (Device Manager > Install Wizard, or Policy & Objects > Install) previews changes before pushing them. It can install:
- The **policy package** (firewall policies + ADOM-shared objects), or
- **Device settings only** (device-level DB), or
- Both at once.

**Importing** a FortiGate's existing config creates a policy package named **<device>_<vdom>** (e.g., `Remote-FortiGate_root`) and pulls in the referenced objects. With default settings, interfaces used in those policies are auto-created as **normalized interfaces** at the ADOM layer.

**Import report outcomes** (per object): NEW (created), UPDATED (value changed), **SKIPPED / DUPLICATE** (object already exists with same value — FortiManager keeps its existing entry and does NOT update its database).

**Policy package status values** to know:
- **Never Installed** — package exists in the ADOM but has never been pushed to the device. Run the Install Wizard for the first time.
- **Installed** — last install succeeded.
- **Modified** — admin edited the package after install; needs reinstall.
- **Out of Sync** — device-level DB or revision differs from package.

**Backup-mode ADOMs** do NOT support full policy management. The supported way to push configuration in a backup-mode ADOM is via **CLI scripts** against the device DB, NOT the Install Wizard.

**Approval workflow** (workflow mode) forces a reviewer to approve every install — the recommended way to stop admins from repeating a config mistake.

**Install previews surface "extra" changes**: when you assign a new policy package to a device, the install will also push the **CA certificate used for the FGFM tunnel** and configure the FortiGate to use FortiManager as a **local FortiGuard FDS** for AV/IPS updates — both are normal onboarding.

**Install failures to recognise**
- *Object reference fails (e.g., user/local 'student' missing LDAP server)* → the dependency must resolve before the policy installs; the policy is skipped entirely.
- *"Port6" vs "port6"* → FortiGate physical interface names are lowercase; rename the normalized/per-device mapping to match.

**Key takeaways**
- Install Wizard = the supported way to push or re-push a package.
- Status **Never Installed** = exists in ADOM, never pushed to device yet.
- Import creates a **<device>_<vdom>** package; SKIPPED/DUPLICATE means no DB change.
- **Backup-mode ADOMs** support scripts only, not policy packages.
- **Workflow mode** adds approval before every install.
- Installs may also push **FGFM CA cert + FDS settings** — normal.
- Install fails on **object dependencies** (missing LDAP server, lowercase interface names, etc.).
""",
  questionIndices: [3, 6, 10, 26, 28, 29],
);

const _topic4 = StudyTopic(
  id: 'per_device_mapping',
  title: 'Per-Device Mapping, Metadata & Normalized Interfaces',
  subtitle: 'Reusing one object across many different devices',
  lesson: """
FortiManager keeps shared objects (addresses, interfaces, users) **once** in the ADOM database and reuses them across many devices.

**Per-device mapping** lets the same shared object resolve to a *different value* on a specific device or VDOM. Examples:
- A single LAN address object installs as **172.16.5.0/24** on Remote-Firewall[VDOM1] but a different subnet elsewhere — the per-device mapping overrides the default value.
- A normalized interface "LAN" that maps to **port4** on a 100F but to **lan1** on a Rugged-70F.

Configure under **Policy & Objects > Object Configurations > <object type> > Per-Device Mapping**.

**Normalized interfaces** are abstract interface names (LAN, WAN, DMZ) that exist at the ADOM layer. The default ADOM object setting auto-creates a normalized interface for any FortiGate port that an imported policy references, with a per-device mapping back to the physical port.

**Metadata variables** (also called custom fields) attach extra attributes to objects — devices, addresses, users, policies. Two practical uses:
1. **Tag** objects with descriptive data (owner, region, ticket number).
2. **Substitute per-device values** inside provisioning/system templates. For example, a system template can reference a metadata variable for the **FortiAnalyzer source interface**, and each FortiGate substitutes its own value (LAN vs WAN) at install time — keeping a single template usable across the fleet.

**FortiTokens** are NOT something per-device mapping or metadata can fix. FortiTokens are **hardware-bound credentials** registered to a specific FortiGate (or to FortiAuthenticator). FortiManager **cannot create or push** a FortiToken serial that doesn't already exist on the target FortiGate. The admin must register the token on the FortiGate first.

**Key takeaways**
- **Per-device mapping** = same shared object, different value per device/VDOM.
- Auto-creates **normalized interfaces** from imported policies by default.
- Use mapping to bridge ADOM "LAN" to a device's real port (lan1, port4, etc.).
- **Metadata variables** = custom attributes, also usable as per-device substitution in **system templates**.
- **FortiTokens are device-bound**; FortiManager can only reference a token that already exists on the FortiGate.
""",
  questionIndices: [2, 7, 21],
);

const _topic5 = StudyTopic(
  id: 'scripts',
  title: 'CLI and TCL Scripts',
  subtitle: "Targets, syntax pitfalls, and FortiOS version handling",
  lesson: """
FortiManager scripts (Device Manager > Scripts, or Policy & Objects > Scripts) push CLI or **Tcl** logic to managed FortiGates. The single biggest cause of script failures on the exam is **picking the wrong run target.**

**Three run targets**
- **Device database** — applies to the device-level DB. Required for **system-level commands** like `config system netflow`, `config system snmp`, interface tweaks. If a script fails with "object unrecognized" against a policy package, switch the run target to **device database**.
- **Policy package, ADOM database** — runs in the ADOM context so the script can resolve **shared object references**. Required for things like an IPsec **phase2-interface** that refers to a phase1 — the phase1 lives in the ADOM, so phase2 must run in the same scope to find it.
- **Remote FortiGate directly (via CLI)** — pushes raw CLI to the live FortiGate, bypassing FortiManager's object model. Commands that depend on ADOM objects (phase2 → phase1, for example) will fail with **"object mismatch"** in this mode.

**FortiOS version differences break scripts.** Command syntax changes between FortiOS releases. The recommended fix is:
1. **Group devices by firmware version into separate ADOMs** (so one ADOM contains one FortiOS version).
2. Build **version-specific CLI script groups** and assign them to the right devices.
Bolting `if version == X` checks into one giant script is unmaintainable and not how FortiManager scripts are designed to work.

**Backup-mode ADOMs** support only scripts (not policy packages) for pushing configuration.

**Useful diagnostics**
- `diagnose test deploymanager reloadconf <device-id>` re-pulls the running config from the live FortiGate. **Will fail on a model device** — the device hasn't connected yet, so there's nothing to read.
- `diagnose dvm check-integrity` validates the device-management DB.
- `diagnose cdb check adom-integrity` inspects ADOM consistency.

**Key takeaways**
- Pick the **run target** that matches the commands: device DB for system, ADOM for object-aware, remote CLI for raw push.
- "object unrecognized" / "object mismatch" → wrong run target.
- Mixed FortiOS versions → **separate ADOMs per version**, version-specific script groups.
- Backup-mode ADOMs require **scripts** for any config push.
- `reloadconf` won't run against a model device.
""",
  questionIndices: [11, 25, 27],
);

const _topic6 = StudyTopic(
  id: 'provisioning_templates',
  title: 'Provisioning & System Templates',
  subtitle: 'Reusable device-level configuration profiles',
  lesson: """
**Provisioning templates** (Device Manager > Provisioning Templates) hold device-level configuration that can be reused across many FortiGates. The catalogue includes:
- **System template** — DNS, NTP, SNMP, admin, log, SMTP, FortiAnalyzer settings.
- **IPsec template** — VPN config.
- **BGP template** — BGP routing config.
- **SD-WAN template** — SD-WAN zones, members, performance SLAs, rules.
- **CLI template** — arbitrary CLI fragments.
- **Certificate, NSX-T, threat weight** — specialised templates.

Assign a template to a device (or model device) and its values get installed alongside the policy package.

**System templates are stored in the ADOM policy database.** The CLI command `execute fmprofile export-profile <ADOM> <id> <path>` exports a system template profile **from the ADOM policy DB** to a backup file — useful for migrating templates between FortiManagers. (`/tmp/...` in the command is the destination, not the source.)

**Templates override device-level edits at install time.** If you assign a **BGP template** to a FortiGate and then add a BGP peer directly in the device-level database, reinstalling the package overwrites your manual peer with the template's values. The fix:
- Add the peer **inside the BGP template**, OR
- **Unassign the template** from the device.

**Per-device values inside templates** — use **metadata variables**. Example: a system template can reference a metadata variable for the FortiAnalyzer source interface, and each FortiGate substitutes its own value at install time. This avoids creating a separate template per device.

**Mass provisioning** = templates + model devices. Pre-stage branch FortiGates as **model devices** (serial number only), bind them to templates, and the moment the real hardware phones home it gets fully configured.

**Key takeaways**
- Template types: **system, IPsec, BGP, SD-WAN, CLI, certificate, NSX-T, threat weight**.
- System template = **DNS / NTP / SNMP / admin / log / SMTP / FAZ** — stored in **ADOM policy DB**.
- `execute fmprofile export-profile` exports from the **ADOM policy DB**.
- An assigned template **overrides** device-level edits on install.
- Use **metadata variables** for per-device template values (e.g., FAZ source interface).
- Combine with **model devices** for zero-touch mass provisioning.
""",
  questionIndices: [16, 24],
);

const _topic7 = StudyTopic(
  id: 'device_management',
  title: 'Device Management, Discovery & NAT',
  subtitle: 'Adding, authorising, and reaching FortiGates',
  lesson: """
Devices are added in **Device Manager > Add Device**. You can:
- **Discover** a real FortiGate by IP/credentials, or
- Pre-stage a **model device** using only its serial number and platform — the placeholder for zero-touch provisioning before the hardware ships.

**Model devices are placeholders.** Until the real FortiGate connects and is authorised over the FGFM tunnel, diagnostic operations like `diagnose test deploymanager reloadconf <id>` will error because there is no live config to read. Once the real device authenticates, the model entry binds to it and `reloadconf` works normally.

**FGFM tunnel** is the management protocol between FortiManager and FortiGate, on **TCP/541**. The first install also pushes a **CA certificate** so FortiGate can validate FortiManager's certificate.

**NAT scenarios** — the most exam-tested part:

**FortiManager behind NAT** (FMG private IP 10.x, public/NATed 100.x):
- Configure the **NATed IP** under FortiManager system admin settings.
- Discovery pushes the **NATed IP** to FortiGate so FGFM can call back across the NAT.
- FortiManager pushes a **single** management IP, not both private and NAT.

**FortiGate behind NAT**:
- Configure the FortiGate's **NATed IP and FGFM port** on FortiManager (the device record).
- Configure a **VIP on the NAT device** that translates that public IP/port back to the FortiGate's internal IP on the FGFM port.
- Without both, FortiManager-initiated push updates fail.

**Both sides behind NAT** (the worst-case scenario):
- Discovery uses the FortiGate's **NATed IP** to reach it.
- The FortiManager NATed IP is **not pushed by default** — admin must configure it under central management on the FortiGate so FortiGate can call home.

**Key takeaways**
- **Model devices** are added by serial number; bind to the real device on first contact.
- `reloadconf` won't run against an unbound model device.
- FGFM = **TCP/541**; install pushes the **CA cert** for the tunnel.
- FortiManager behind NAT → push the **NATed IP** to FortiGate at discovery.
- FortiGate behind NAT → configure NATed IP/port in FMG **and** a VIP on the NAT device.
- Both behind NAT → admin must manually set the FortiManager NATed IP on the FortiGate.
""",
  questionIndices: [17, 30],
);

const _topic8 = StudyTopic(
  id: 'adom_revisions',
  title: 'ADOM Revisions & Configuration History',
  subtitle: 'Snapshots, rollback, and what they really restore',
  lesson: """
FortiManager keeps **two distinct kinds** of history. Conflating them is a common exam trap.

**ADOM revision** (Policy & Objects > ADOM Revisions)
- Snapshot of **all policy packages and objects** in the ADOM.
- Used to roll the entire ADOM back to a known-good state.
- Created on demand or on a schedule.

**Configuration Revision History** (per device)
- Snapshot of one FortiGate's **device-level database** only.
- Reverting from Configuration Revision History reinstalls **only the device-level configuration** — policy packages and ADOM objects are NOT touched.

**Two events trigger a new device configuration revision:**
1. FortiManager **installs device-level changes** to the device.
2. FortiManager **auto-syncs in changes made directly on the device** (auto-update).

Editing the device-level DB on FortiManager only **stages** changes; no revision is created until install or auto-sync occurs. Assigning a provisioning template alone does not create a revision either.

**Reading device sync status**
- "Latest revision history matches the FortiManager **policy database**" but "does not match the **device-level database**" = policies were installed, but device-level edits are still pending an install.
- Status names: **Synchronized**, **Modified**, **Out of Sync**, **Never Installed**.

**ADOM revisions can pile up fast** — one per change, retained for 90 days, can become thousands. Before a major firmware upgrade (e.g., to 7.6) **trim ADOM revisions** to avoid extremely slow ADOM upgrades. (And remember: firmware upgrades do not auto-upgrade ADOM versions — that's a manual step too.)

**Database integrity hygiene**
- **Scheduled backups run database integrity checks automatically.**
- `diagnose cdb check adom-integrity` — ADOM DB consistency.
- `diagnose dvm check-integrity` — device-management DB consistency.
- **Skipping firmware upgrade paths** (e.g., jumping multiple major versions) is a documented cause of database inconsistencies.

**Key takeaways**
- **ADOM revision** = snapshot of all policy packages + ADOM objects.
- **Configuration Revision History** = per-device device-level DB snapshot only.
- Reverting Config Revision History = **device-level only**, not policies.
- Revisions created on **install to device** and on **auto-sync from device**.
- **Trim ADOM revisions** before firmware upgrades.
- Scheduled backups run integrity checks; **skipping upgrade paths** corrupts DBs.
""",
  questionIndices: [12, 20, 22, 23],
);

const _topic9 = StudyTopic(
  id: 'fortiguard_fgfm_nat',
  title: 'FortiGuard FDS, FGFM & NAT',
  subtitle: 'Updates, management tunnel, override modes',
  lesson: """
FortiManager can act as a **local FortiGuard Distribution Server (FDS)** so managed FortiGates pull AV/IPS/AppCtrl updates from FortiManager instead of from the public FortiGuard network. The FortiGate must list FortiManager's IP as its FortiGuard server.

**Critical rule:** the **IPS database version** on FortiManager must match what FortiGate expects. If the local IPS DB is out of sync, the FortiGate **won't recognize** newly pushed signatures — even if the policy install succeeds.

**Server Override Mode** (FortiGuard Settings on FortiManager) controls how FortiManager itself reaches public FortiGuard servers:
- **Strict** — only the configured override server is used. No fallback to public FDN. If you set override server `10.0.1.50`, FortiManager pulls AV/IPS only from `10.0.1.50`.
- **Loose** — try the override servers first, fall back to public FortiGuard servers if the override is unreachable.

**HA gotcha**: FortiGuard packages (AV/IPS, web filter, antispam) are **NOT synchronised between HA cluster members**. Each member downloads its own copy. The cluster status panel showing **Module Data Synchronized = 0.0 KB** is normal.

**FGFM (FortiGate-FortiManager protocol)**
- Management traffic on **TCP/541**.
- Install pushes a **CA certificate** so FortiGate can validate FortiManager's certificate when establishing the tunnel.
- The install preview shows this CA cert push and the FDS configuration as expected onboarding actions.

**NAT scenarios** (covered in detail under Device Management, summarised here)
- **FortiGate behind NAT**: configure the NATed IP/ports on FortiManager + a VIP on the NAT device translating to the FortiGate's FGFM port.
- **FortiManager behind NAT**: set the NATed IP under FMG admin settings; discovery pushes the NATed (public) IP to the FortiGate.
- **Both behind NAT**: discovery uses the FortiGate's NATed IP; FortiManager's NATed IP is NOT pushed automatically — set it manually on the FortiGate.

**Key takeaways**
- FortiManager as **local FDS** saves bandwidth and centralises FortiGuard delivery.
- **IPS DB versions** on FMG and FGT must match for new signatures to register.
- Server Override Mode: **Strict** = only override server, **Loose** = override + public fallback.
- **FortiGuard packages do NOT sync** in an HA cluster — each member downloads its own.
- FGFM = **TCP/541**; install pushes the **CA cert** for the tunnel.
- FortiGate behind NAT = NATed IP/port in FMG + VIP on NAT device.
- FortiManager behind NAT = NATed IP set under admin settings → pushed at discovery.
""",
  questionIndices: [8, 13, 29],
);

const _topic10 = StudyTopic(
  id: 'logging_faz',
  title: 'Logging & FortiAnalyzer Integration',
  subtitle: 'Where logs should live for big environments',
  lesson: """
FortiManager has **FortiAnalyzer features built in** — Log View, FortiView, Incidents & Events, Reports — that you can enable on the same appliance. For small networks this is fine and convenient.

**For high log volumes the recommended design is different:** deploy a dedicated **FortiAnalyzer** for logging and analytics, and **add and manage that FortiAnalyzer from FortiManager** (Device Manager > Add Device > FortiAnalyzer). This gives you:
- One pane of glass for policy + analytics management.
- Centralised log forwarding, storage policies, and ADOM mappings configured from FortiManager.
- Managed FortiGates send logs straight to FortiAnalyzer, so FortiManager stays focused on management.

**Anti-patterns the exam tests for** (all wrong answers):
- Storing high log volumes on FortiManager and using FortiView locally.
- Forwarding logs from FortiAnalyzer back to FortiManager.
- Enabling advanced ADOM mode "to handle log volume" (advanced ADOM mode is about per-VDOM ADOM placement, not logging).

**Key takeaways**
- FortiManager has built-in FortiAnalyzer features — fine for small networks.
- **High log volume** → use a dedicated **FortiAnalyzer**, **manage it from FortiManager**.
- Wrong answers: FAZ → FMG forwarding, FMG-only FortiView, advanced ADOM mode for logs.
- Use a **system template metadata variable** for the per-device FAZ source interface.
""",
  questionIndices: [19],
);

const _topic11 = StudyTopic(
  id: 'mass_provisioning',
  title: 'Mass Provisioning',
  subtitle: 'Pushing the same config to many devices at once',
  lesson: """
Mass provisioning is FortiManager's ability to configure many FortiGates with the same settings simultaneously. The mechanism is **provisioning templates** under **Device Manager > Provisioning Templates**: system templates, CLI templates, IPsec templates, SD-WAN templates, BGP templates, certificate templates, NSX-T, threat weight.

**Workflow**
1. Build a template once.
2. Assign it to a group of devices (real or **model devices** staged by serial number).
3. The template installs to every assigned device on the next install — same configuration, all devices, single click.

**Combine with model devices** for true zero-touch rollout:
- Pre-stage branch FortiGates as model devices (serial + platform).
- Bind them to the right templates.
- The moment the real hardware connects, FGFM authenticates, the model binds to the device, and the templates install — branch ready with no on-site CLI work.

**Don't confuse the definition.** The exam's distractors include FDS, email alerts, and firmware upgrades — those are real FortiManager features, but the **definition** of mass provisioning is "**templates configuring the same settings on many devices simultaneously**".

**Key takeaways**
- Mass provisioning = **templates pushed to many FortiGates at once**.
- Built from **Provisioning Templates** (system, CLI, IPsec, SD-WAN, BGP, etc.).
- Combine with **model devices** (serial-staged) for zero-touch rollouts.
- Definition of mass provisioning ≠ FDS, alerts, or firmware upgrades.
""",
  questionIndices: [9],
);

const List<StudyTopic> studyTopics = [
  _topic1,
  _topic2,
  _topic3,
  _topic4,
  _topic5,
  _topic6,
  _topic7,
  _topic8,
  _topic9,
  _topic10,
  _topic11,
];
