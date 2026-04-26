import '../models/models.dart';

// FortiManager 7.6 Administrator-01 — Attempt 1 transcript
// 31 questions with per-option rationale grounded in the FortiManager 7.6
// Administrator Study Guide (lessons cited inline).

const _test1 = PracticeTest(
  id: 'fmg_admin01_attempt1',
  title: 'FortiManager 7.6 Admin-01',
  subtitle: '31 questions • full exam attempt with per-option rationale',
  questions: [
    PracticeQuestion(
      question:
          'You want multiple administrators to work in the same ADOM without causing configuration conflicts. What is the best and most effective solution?',
      options: [
        'Configure RADIUS authentication to assign ADOM roles to each user.',
        'Enable workflow mode to prevent concurrent configuration conflicts.',
        'Activate workspace mode in the ADOM settings.',
        'Assign administrators with JSON API access to the FortiManager.',
      ],
      correctIndices: [1],
      explanation:
          'Workflow mode enforces a change-approval flow so only one admin at a time commits changes, preventing conflicting edits.',
      optionRationales: [
        "**Incorrect.** RADIUS handles authentication and can map remote users to FortiManager admin profiles, but it does nothing to serialize concurrent edits inside an ADOM.",
        "**Correct.** Workflow mode forces every change to go through a session that must be submitted and approved before it is committed to the ADOM, so two admins cannot push conflicting configurations at the same time.",
        "**Incorrect.** Workspace mode does provide an ADOM/device lock that blocks simultaneous edits, but the question asks for the \"best and most effective\" solution — workflow adds the structured submit-and-approve flow needed for true team editing.",
        "**Incorrect.** JSON API access is a programmatic interface for automation tools; it grants no concurrency protection and would actually make conflicting changes more likely.",
      ],
    ),
    PracticeQuestion(
      question:
          'If the monitored interface on the primary FortiManager HA device fails, what must you do to maintain HA?',
      options: [
        'Check the integrity database on the primary to force a secondary to take over.',
        'Reconfigure the primary to remove the peer IP of the failed device.',
        'Nothing — HA failover is transparent to administrators.',
        'Manually promote a working secondary and reboot the original primary.',
      ],
      correctIndices: [2],
      explanation:
          'FortiManager HA handles monitored-interface failure automatically — failover is transparent and needs no admin intervention.',
      optionRationales: [
        "**Incorrect.** There is no \"integrity database check\" that triggers HA failover on FortiManager; the cluster uses heartbeat and monitored-interface state to elect a new primary automatically.",
        "**Incorrect.** Removing the peer IP would actually break the HA cluster — peer IPs of all members must remain so the cluster can re-form once the failed link recovers.",
        "**Correct.** When a monitored interface on the primary fails, FortiManager HA promotes a healthy secondary automatically and the management role moves with it. Failover is transparent — no admin action is required.",
        "**Incorrect.** Manual promotion and a reboot are not part of the FortiManager HA failover procedure; the cluster handles role change on its own.",
      ],
    ),
    PracticeQuestion(
      question:
          'Which operation can you perform with metadata variables / custom parameters?',
      options: [
        'Use them as variables in scripts.',
        'Invoke them using the \$ character.',
        'Export them to be used in other ADOMs.',
        'Add them to objects as custom attributes.',
      ],
      correctIndices: [3],
      explanation:
          'Metadata fields attach extra attributes to objects such as devices, addresses, or policies, tagging them with custom data.',
      optionRationales: [
        "**Incorrect.** Metadata fields are not script variables — they are custom attributes attached to objects. Script variables are a separate construct invoked with the \$ syntax inside CLI/TCL scripts.",
        "**Incorrect.** The \$ prefix is reserved for FortiManager script variables, not for metadata fields. Metadata is referenced through the object's properties, not through \$ substitution at install time.",
        "**Incorrect.** Metadata fields live within the ADOM where they are defined and are not exportable to other ADOMs as a portable artifact.",
        "**Correct.** Metadata variables are user-defined custom attributes that you attach to objects such as devices, addresses, users, or policies to tag them with extra information.",
      ],
    ),
    PracticeQuestion(
      question:
          'An admin adds a FortiGate (HQ-NGFW-1) to FortiManager with default ADOM object settings. What can you conclude from the import policy package process?',
      options: [
        'FortiManager will create LAN, port4, and port6 as normalized interfaces at the ADOM layer.',
        'FortiGate may not work as expected when the administrator does not import all objects.',
        'The administrator must select Per-Platform for all interfaces to detect them.',
        'The administrator must manually create port4 at the ADOM layer to avoid import errors.',
      ],
      correctIndices: [0],
      explanation:
          'With default settings, the interfaces used in the imported policies are auto-created as normalized interfaces at the ADOM layer.',
      optionRationales: [
        "**Correct.** With the default ADOM object setting (Per-Device Mapping enabled), any FortiGate interface referenced by an imported policy is auto-created as a normalized interface at the ADOM layer with a per-device mapping back to the physical port.",
        "**Incorrect.** The import wizard pulls the objects that the policies actually use; not importing every unrelated object does not break the FortiGate, because policy installation only requires the referenced objects.",
        "**Incorrect.** \"Per-Platform\" mapping is an option for normalized interfaces but is not required for detection — the default Per-Device behavior is what auto-creates them on import.",
        "**Incorrect.** FortiManager creates normalized interfaces automatically during import; the admin does not need to pre-create port4 manually for the import to succeed.",
      ],
    ),
    PracticeQuestion(
      question:
          'After fixing a policy-package config issue, you want to stop admins from repeating the mistake. Which approach best fits?',
      options: [
        'Restrict admins via administration profile from viewing revision history.',
        'Configure a TCL script to run locally on FortiManager for each FortiGate.',
        'Enable the change note to require admins to note object changes.',
        'Enable a workflow requiring approval before installing policy packages.',
      ],
      correctIndices: [3],
      explanation:
          'Approval-based workflow forces a second pair of eyes on every install, catching mistakes before they reach FortiGate.',
      optionRationales: [
        "**Incorrect.** Hiding revision history removes admins' ability to audit and roll back changes — it does not prevent the underlying mistake from being installed again.",
        "**Incorrect.** A TCL script that runs locally can automate configuration but provides no review gate; an admin can still install a bad policy package without it being inspected.",
        "**Incorrect.** Change notes are documentation prompts; they record intent but do not block a flawed install or require approval before pushing changes to FortiGate.",
        "**Correct.** Workflow mode with approval forces every policy-package install to be submitted to a reviewer before it is committed and pushed, which catches the recurring mistake before it reaches FortiGate.",
      ],
    ),
    PracticeQuestion(
      question:
          'Looking at a FortiManager device status, which two statements are true? (Choose two.)',
      options: [
        'The latest revision history for the managed FortiGate matches the FortiManager policy database.',
        'The latest revision history for the managed FortiGate does not match the device-level database.',
        'The system template default will override device-level database configurations.',
        'Configuration changes have been installed on FortiGate, updating policy and device-level database.',
      ],
      correctIndices: [0, 1],
      explanation:
          'Revision matches the policy DB (policies installed) but differs from the device-level DB (device-level changes not yet installed).',
      optionRationales: [
        "**Correct.** When the policy-package install has succeeded, the latest device revision matches what is in FortiManager's policy database for that FortiGate, so the policy DB is in sync.",
        "**Correct.** The same revision can still differ from the device-level DB when device-level edits (system settings, interfaces, routing) have been made in FortiManager but not yet installed; the policy and device-level databases are tracked independently.",
        "**Incorrect.** A system template does not silently override the device-level DB — templates are merged into the install only when assigned and explicitly pushed via the Install Wizard.",
        "**Incorrect.** If both databases had been installed, the device revision would match both, not differ from the device-level DB; the status shown indicates an unfinished device-level install.",
      ],
    ),
    PracticeQuestion(
      question:
          'An admin created a firewall address object used in multiple policy packages. After installation, which IP/netmask is installed on Remote-Firewall[VDOM1] for the LAN address?',
      options: [
        '10.10.10.5/255.255.255.255',
        '172.16.5.0/255.255.255.0',
        '172.16.5.20/255.255.255.255',
        '21.21.2.5/255.255.255.255',
      ],
      correctIndices: [1],
      explanation:
          'Per-device mapping for Remote-Firewall[VDOM1] overrides the default object value with 172.16.5.0/24 for that VDOM.',
      optionRationales: [
        "**Incorrect.** 10.10.10.5/32 is the default value of the address object, which is what installs only on devices that have no per-device mapping; Remote-Firewall[VDOM1] has its own mapping that takes precedence.",
        "**Correct.** A per-device mapping is configured for Remote-Firewall on VDOM1 with 172.16.5.0/24, and per-device mapping always overrides the default object value when installing to that specific device/VDOM.",
        "**Incorrect.** 172.16.5.20/32 is not the configured mapping for VDOM1; the per-device mapping uses the /24 subnet, not a single host address.",
        "**Incorrect.** 21.21.2.5/32 belongs to a different per-device mapping (a different FortiGate or VDOM) and is not what installs on Remote-Firewall[VDOM1].",
      ],
    ),
    PracticeQuestion(
      question:
          'Installing a policy package fails because a FortiToken needs to be pushed to a user on HQ-NGFW-1. Why can\'t the admin push the token?',
      options: [
        'The admin must use a valid FortiToken that already exists on HQ-NGFW-1.',
        'The admin must use a metadata variable to assign the token to multiple users.',
        'The admin must use per-device mapping to assign the token to HQ-NGFW-1.',
        'The admin must use a local user meta field to assign the token.',
      ],
      correctIndices: [0],
      explanation:
          'FortiTokens are device-bound entries. The token must already be registered on the target FortiGate; FortiManager cannot push a non-existent token.',
      optionRationales: [
        "**Correct.** FortiTokens are hardware-bound credentials registered to a specific FortiGate (or to FortiAuthenticator); FortiManager cannot create or push a FortiToken serial that doesn't already exist on HQ-NGFW-1, so the admin must reference one that is already registered there.",
        "**Incorrect.** Metadata variables tag objects with custom attributes — they cannot create or assign FortiToken serial numbers, which are physical/seed-bound credentials.",
        "**Incorrect.** Per-device mapping reconciles object differences (interfaces, addresses) across devices; it does not register a new FortiToken serial on the FortiGate.",
        "**Incorrect.** A local-user meta field is just a tag on the user object; it has no mechanism to provision a FortiToken serial on the FortiGate.",
      ],
    ),
    PracticeQuestion(
      question:
          'Push updates are failing on a FortiGate behind a NAT device. Which two settings should you check? (Choose two.)',
      options: [
        'NAT device IP address and correct ports are configured on FortiManager.',
        'Virtual IP address and correct ports are configured on the NAT device.',
        'FortiGuard updates and web service are enabled on the FortiGuard interface.',
        'Bind to IP Address on FortiGuard interface set to the NAT virtual IP.',
      ],
      correctIndices: [0, 1],
      explanation:
          'FortiManager must know the NATed IP:port of the FortiGate, and the NAT device must have a VIP translating that public IP/port back to the FortiGate\'s FGFM port.',
      optionRationales: [
        "**Correct.** FortiManager has to push to the public (NATed) IP and port that reach the FortiGate, so the NAT IP and translated FGFM port must be configured on the FortiManager side of the device record.",
        "**Correct.** The NAT device must hold a virtual IP that translates that public IP/port back to the FortiGate's internal IP on the FGFM port (TCP/541), otherwise FortiManager-initiated push updates never reach the FortiGate.",
        "**Incorrect.** FortiGuard service settings on the FortiGuard interface relate to FDS distribution, not to FGFM push updates through a NAT.",
        "**Incorrect.** \"Bind to IP Address\" on the FortiGuard interface controls which local IP FortiManager uses for outbound FortiGuard traffic — it has nothing to do with reaching a FortiGate hidden behind a remote NAT device.",
      ],
    ),
    PracticeQuestion(
      question:
          'What best explains how FortiManager helps with mass provisioning?',
      options: [
        'It provides local FortiGuard Distribution Server (FDS) services.',
        'It sends email alerts when new devices connect.',
        'It upgrades the OS of each FortiGate device.',
        'It uses templates to configure the same settings on many devices simultaneously.',
      ],
      correctIndices: [3],
      explanation:
          'Provisioning/system templates let one configuration set be pushed to many FortiGate devices at once.',
      optionRationales: [
        "**Incorrect.** Acting as a local FDS lets FortiManager distribute FortiGuard updates, which is a content-delivery role, not a provisioning mechanism for pushing baseline configuration to many devices.",
        "**Incorrect.** Email alerts on new device connections are an event-notification feature; they do not configure or provision the new devices.",
        "**Incorrect.** Firmware upgrades are a separate workflow (firmware templates / upgrade jobs); upgrading the OS is not what \"mass provisioning\" refers to.",
        "**Correct.** Provisioning templates (system, IPsec, SD-WAN, CLI, etc.) let one configuration set be assigned and installed to many FortiGates at once, which is the core mass-provisioning capability.",
      ],
    ),
    PracticeQuestion(
      question:
          'An admin re-installs a central policy package on BR1-FGT-1 (already added as a target). What should they do?',
      options: [
        'Assign only one policy package because FortiManager only allows one package per device.',
        'Import the policy package to clear unknown status and sync.',
        'Resolve the modified status in the provisioning templates first.',
        'Use the Install Wizard to install the central policy package on BR1-FGT-1.',
      ],
      correctIndices: [3],
      explanation:
          'The Install Wizard is the standard path to (re-)push a policy package to a target FortiGate.',
      optionRationales: [
        "**Incorrect.** FortiManager allows a single policy package to target multiple FortiGates and a FortiGate can be a target of multiple packages over time; the \"one package per device\" claim is wrong.",
        "**Incorrect.** Importing pulls the running config from the FortiGate back into FortiManager, which would overwrite the central package edits — the wrong direction for re-installing the package onto the device.",
        "**Incorrect.** Provisioning templates with a modified status do not block a policy-package install; the two install flows are independent and the admin doesn't need to clear template state first.",
        "**Correct.** The Install Wizard is the standard, supported path to (re-)push a central policy package to a target FortiGate that is already added as an installation target.",
      ],
    ),
    PracticeQuestion(
      question:
          'An admin must create a policy and install it on a FortiGate in an ADOM running in backup mode. How?',
      options: [
        'Enable workflow mode to allow policy creation and approval.',
        'Use a FortiManager script to apply the configuration changes.',
        'Use the Install Wizard in Device Manager.',
        'Match ADOM and FortiGate firmware versions and use the ADOM policy package.',
      ],
      correctIndices: [1],
      explanation:
          'Backup-mode ADOMs don\'t support full policy management — scripts are the supported way to push configuration.',
      optionRationales: [
        "**Incorrect.** Workflow mode only adds an approval pipeline to a normal-mode ADOM; it does not enable policy-package management inside a backup-mode ADOM, which by design only stores device configuration.",
        "**Correct.** A backup-mode ADOM has no ADOM-level policy package or shared object database, so the supported method to push configuration changes is to write and run a FortiManager CLI script against the device DB.",
        "**Incorrect.** The Install Wizard pushes a policy package or device-DB changes from a normal-mode ADOM; in backup mode there is no policy package for the wizard to install.",
        "**Incorrect.** Matching firmware versions does not convert a backup-mode ADOM into one that supports policy packages — backup ADOMs simply lack an ADOM-level policy package regardless of firmware.",
      ],
    ),
    PracticeQuestion(
      question: 'What is the purpose of ADOM revisions?',
      options: [
        'Show specific changes in a policy package when it is installed.',
        'Save the current state of all policy packages and objects for an ADOM.',
        'Find unused, duplicate, and unnecessary firewall policies and objects.',
        'Compare previous snapshots of the Policy Package and ADOM objects with the device-level DB.',
      ],
      correctIndices: [1],
      explanation:
          'An ADOM revision is a snapshot of all policy packages and objects in the ADOM for rollback/restore.',
      optionRationales: [
        "**Incorrect.** Per-install change detail is provided by the Install Preview and Install Log, not by ADOM revisions, which capture full state rather than a per-install diff.",
        "**Correct.** An ADOM revision is a point-in-time snapshot of every policy package and object in the ADOM, used to roll back or restore the ADOM.",
        "**Incorrect.** Finding unused, duplicate, or unnecessary policies and objects is the job of Policy Check and Policy Block tools, not ADOM revisions.",
        "**Incorrect.** Comparing snapshots against the device-level DB is what the install preview / re-install workflow does; ADOM revisions store ADOM-layer state and are not auto-diffed against device DBs.",
      ],
    ),
    PracticeQuestion(
      question:
          'FortiManager acts as a local FDS. After pushing a new IPS profile, FortiGate does not recognise the new IPS signature. Most likely reason?',
      options: [
        'Admin must enable the fortiguard-anycast option to download all signatures.',
        'Admin must enable IPv6 for FortiGuard services on FortiManager.',
        'FortiManager and FortiGate have different IPS database versions.',
        'FortiGate must enable rating for the FortiManager IP in server list 1.',
      ],
      correctIndices: [2],
      explanation:
          'If FortiManager\'s local IPS database is older/newer than FortiGate expects, the new signature won\'t match — the two DB versions must be in sync.',
      optionRationales: [
        "**Incorrect.** The fortiguard-anycast option only affects how FortiManager reaches public FortiGuard servers; it does not change the IPS DB version delivered to a managed FortiGate.",
        "**Incorrect.** Enabling IPv6 for FortiGuard services only affects transport to FDS, not synchronisation of the IPS database between FortiManager (acting as local FDS) and FortiGate.",
        "**Correct.** When FortiManager is the local FDS, the FortiGate IPS engine can only match signatures whose package version aligns with what FortiManager has downloaded; mismatched IPS DB versions leave the new signature unknown to FortiGate.",
        "**Incorrect.** Enabling rating on a FortiGuard server entry governs web/AV rating queries, not IPS signature delivery.",
      ],
    ),
    PracticeQuestion(
      question:
          'A FortiGate with VDOMs (root/HR/Facilities) is managed in ADOM Site1. Moving VDOM HR to ADOM Site2 fails. Why?',
      options: [
        'FortiManager is in ADOM normal mode, which does not allow per-VDOM management in different ADOMs.',
        'FortiGate-HQ must be managed under ADOM root to allow VDOM moves.',
        'Admin needs full device-layer access on VDOM root first.',
        'Admin must delete FortiGate-HQ from FortiManager and re-add it before moving.',
      ],
      correctIndices: [0],
      explanation:
          'Splitting a FortiGate\'s VDOMs across multiple ADOMs requires advanced (not normal) ADOM mode.',
      optionRationales: [
        "**Correct.** In normal ADOM mode a FortiGate and all its VDOMs must live in a single ADOM; advanced ADOM mode is required to assign individual VDOMs to different ADOMs.",
        "**Incorrect.** There is no concept of managing a device under an 'ADOM root'; ADOM placement is by ADOM membership and the root VDOM is just one VDOM on the device.",
        "**Incorrect.** Device-layer access on the root VDOM is an RBAC concern; the block here is structural to ADOM normal mode, not a permissions issue.",
        "**Incorrect.** Deleting and re-adding the FortiGate does not bypass the normal-mode restriction — the same one-ADOM-per-device rule applies on re-add.",
      ],
    ),
    PracticeQuestion(
      question:
          'You want a setup where all object changes made by team members go through a central check before installation. How?',
      options: [
        'Enable workflow mode and the ADOM lock feature.',
        'Enable workspace for all ADOMs.',
        'Enable a prompt to accept firewall policy changes before saving.',
        'Enable device lock and advanced mode in the ADOM.',
      ],
      correctIndices: [0],
      explanation:
          'Workflow + ADOM lock gives central approval of every change before it reaches a device.',
      optionRationales: [
        "**Correct.** Workflow mode forces every ADOM change through a submit / approve / install sequence, and the ADOM lock ensures only one admin edits at a time so the change cleanly enters that approval path.",
        "**Incorrect.** Workspace mode adds per-ADOM and per-device locking for concurrency, but it has no approval stage, so changes still install without central review.",
        "**Incorrect.** A save-time confirmation prompt is only a local UI safeguard for the editing admin; it is not a centralised review by an approver before installation.",
        "**Incorrect.** Device lock plus advanced ADOM mode handles concurrent edits and per-VDOM management, not centralised approval of changes before install.",
      ],
    ),
    PracticeQuestion(
      question:
          'Running "execute fmprofile export-profile ADOM 3547 /tmp/Backup_File" — where does the command export the system template profile from?',
      options: [
        'FortiManager ADOM policy database',
        'ADOM device database',
        'FortiManager configuration backup file',
        'FortiManager /tmp/Backup_File folder',
      ],
      correctIndices: [0],
      explanation:
          'The fmprofile export pulls the system template profile from the ADOM\'s policy database.',
      optionRationales: [
        "**Correct.** execute fmprofile export-profile pulls the system template (provisioning template) directly out of the ADOM policy database, where all ADOM-level objects and templates reside.",
        "**Incorrect.** The ADOM device database stores per-device configuration imported from managed FortiGates; system template profiles are not kept there.",
        "**Incorrect.** A FortiManager configuration backup file is produced by execute backup, not by fmprofile, and it is not the source the fmprofile command reads from.",
        "**Incorrect.** /tmp/Backup_File is the destination path the command writes to, not the source it reads from.",
      ],
    ),
    PracticeQuestion(
      question:
          'Running "diagnose test deploymanager reloadconf 262" produces an error. Why?',
      options: [
        'FortiManager requires the FortiGate serial number instead of the ID.',
        'Admin must use the FortiGate name instead of the ID.',
        'FortiGate HQ-NGFW was just recently added as a model device.',
        'FortiManager does not support FortiOS 7.0.',
      ],
      correctIndices: [2],
      explanation:
          'Model devices are not yet fully bound — reloadconf cannot run against them until the real device is connected and authorised.',
      optionRationales: [
        "**Incorrect.** reloadconf takes the FortiManager device ID (oid), not a serial number, so substituting a serial would not resolve the error.",
        "**Incorrect.** The command expects the numeric device ID; using the device name would be the wrong argument and is not what triggered this error.",
        "**Correct.** reloadconf reads the running config from the live FortiGate, which is impossible for a model device because no real device has yet connected and authorised over the FGFM tunnel.",
        "**Incorrect.** FortiManager 7.6 supports FortiOS 7.0 managed devices, so a FortiOS version mismatch is not what produces this reloadconf error.",
      ],
    ),
    PracticeQuestion(
      question:
          'A service-provider admin assigned a global policy package to ADOM My_ADOM. A customer admin has access only to My_ADOM. How can the customer admin edit the global header policy?',
      options: [
        'Edit it by using workflow mode on the global ADOM and My_ADOM.',
        'They cannot — only the service-provider admin can edit global header policies from the global ADOM.',
        'Service provider unlocks the global policy from the global ADOM to authorise the customer admin.',
        'Use workspace mode on the global ADOM.',
      ],
      correctIndices: [1],
      explanation:
          'Global header/footer policies are owned by the global ADOM and only administrators with global-ADOM access can modify them.',
      optionRationales: [
        "**Incorrect.** Workflow mode controls the approval chain inside an ADOM the admin can already access; it cannot grant a customer admin write rights into the global ADOM.",
        "**Correct.** Global header and footer policies live in the Global Database / global ADOM and can only be modified by administrators with global-ADOM privileges; an admin scoped to My_ADOM may see them but not edit them.",
        "**Incorrect.** Unlocking a policy in workflow or workspace mode controls concurrency, not ownership; releasing a lock does not delegate global-ADOM editing rights to a customer admin.",
        "**Incorrect.** Workspace mode on the global ADOM is a locking mechanism for concurrent edits; it does not grant a customer admin without global-ADOM access the ability to edit global header policies.",
      ],
    ),
    PracticeQuestion(
      question:
          'What is recommended when managing a high volume of logs in the network?',
      options: [
        'Store logs on FortiManager and use FortiView.',
        'Forward logs from FortiAnalyzer to FortiManager daily.',
        'Add and manage FortiAnalyzer from FortiManager.',
        'Enable advanced ADOM mode on FortiManager.',
      ],
      correctIndices: [2],
      explanation:
          'For large log volumes, let FortiAnalyzer handle logging/analytics and use FortiManager to centrally manage it.',
      optionRationales: [
        "**Incorrect.** Storing high log volumes on FortiManager and using FortiView is not recommended; FortiManager is optimised for management, not large-scale log ingestion and analytics.",
        "**Incorrect.** Forwarding logs from FortiAnalyzer back to FortiManager duplicates storage and defeats the purpose of FortiAnalyzer's dedicated log database.",
        "**Correct.** Best practice is to deploy FortiAnalyzer as the dedicated logging and analytics platform and add it to FortiManager so it can be centrally managed alongside the FortiGates.",
        "**Incorrect.** Advanced ADOM mode governs per-VDOM ADOM placement; it has no bearing on log volume handling or logging architecture.",
      ],
    ),
    PracticeQuestion(
      question:
          'An ADOM revision is created for every change and held 90 days. Upgrading to 7.6 — how to avoid slow ADOM upgrades?',
      options: [
        'Check and repair the global configuration database before upgrading.',
        'Limit ADOM revisions before upgrading.',
        'Find unused firmware templates and delete them before upgrading.',
        'Export policies to Excel, delete, re-import after upgrade.',
      ],
      correctIndices: [1],
      explanation:
          'Large numbers of retained ADOM revisions dramatically slow upgrades — trim them first.',
      optionRationales: [
        "**Incorrect.** Check-and-repair on the global configuration database is good general hygiene, but it does not address upgrade slowness caused by the volume of retained ADOM revisions.",
        "**Correct.** Each retained ADOM revision is a full snapshot that must be carried through the upgrade, so trimming the revision count or shortening retention before upgrading dramatically reduces ADOM upgrade time.",
        "**Incorrect.** Firmware templates are small provisioning objects and are not the bottleneck during an ADOM upgrade; the cost here comes from the revision snapshots themselves.",
        "**Incorrect.** Exporting policies to Excel and re-importing after the upgrade is not a supported FortiManager workflow and would lose object references, per-device mappings, and revision history.",
      ],
    ),
    PracticeQuestion(
      question:
          'Replacing the source LAN interface on a FortiGateRugged-70F policy fails during install. What should the admin do?',
      options: [
        'Create a per-device mapping for the LAN interface.',
        'Replace LAN with lan1, supported by FortiGateRugged-70F models.',
        'Use a metadata variable to dynamically assign an interface.',
        'Use the API to assign a system template interface for FortiGateRugged-70F.',
      ],
      correctIndices: [0],
      explanation:
          'The Rugged-70F physical ports differ from the normalized ADOM interface — per-device mapping reconciles the difference.',
      optionRationales: [
        "**Correct.** The Rugged-70F's physical port names differ from the ADOM's normalized 'LAN' interface, so a per-device mapping must be created to bind the normalized interface to a real port on that platform.",
        "**Incorrect.** Renaming the normalized interface to 'lan1' breaks the mapping for every other model in the ADOM and still doesn't create the missing per-device binding the Rugged-70F needs.",
        "**Incorrect.** Metadata variables substitute per-device values (IPs, strings) inside objects; they do not resolve a missing physical-to-normalized interface mapping.",
        "**Incorrect.** The JSON API can automate the fix but does not address the root cause — the Rugged-70F still needs a per-device mapping for the LAN normalized interface.",
      ],
    ),
    PracticeQuestion(
      question:
          'Which two conditions trigger FortiManager to create a new revision history? (Choose two.)',
      options: [
        'When FortiManager installs device-level changes on a managed device.',
        'When FortiManager is auto-updated with changes made directly on a managed device.',
        'When a provisioning template is assigned to a managed device on the device-level DB.',
        'When changes to the device-level database are made on FortiManager.',
      ],
      correctIndices: [0, 1],
      explanation:
          'Revisions are created when FortiManager installs to a device, and when it auto-syncs in local changes from a device.',
      optionRationales: [
        "**Correct.** Every successful install from FortiManager to a managed FortiGate's device-level DB generates a new revision entry so the prior state can be rolled back.",
        "**Correct.** When FortiManager auto-updates after detecting out-of-band changes made directly on the FortiGate, it stores the imported configuration as a new revision.",
        "**Incorrect.** Simply assigning a provisioning template updates the device-level DB metadata but does not by itself create a configuration revision until an install or auto-update occurs.",
        "**Incorrect.** Editing the device-level DB on FortiManager only stages changes; a revision is created when those changes are installed to the FortiGate, not on save.",
      ],
    ),
    PracticeQuestion(
      question:
          'After reverting a user-related configuration using Configuration Revision History, what can you conclude from the CLI output?',
      options: [
        'The administrator reinstalled the policy package.',
        'The admin needs to retrieve the device to detect the firmware version.',
        'The admin set the flag to 0 to prevent configuration overrides.',
        'The administrator installed only the device-level configuration.',
      ],
      correctIndices: [3],
      explanation:
          'Reverting from Configuration Revision History installs only the device-level database — policy packages are unaffected.',
      optionRationales: [
        "**Incorrect.** Configuration Revision History reverts the device-level database only; it does not reinstall the policy package, which lives in the ADOM policy DB.",
        "**Incorrect.** Firmware version is detected automatically by FGFM at registration and is not refreshed by reverting a configuration revision.",
        "**Incorrect.** No 'flag = 0' override toggle is set during a revision revert — the revert simply restores a saved snapshot of the device DB.",
        "**Correct.** Reverting from Configuration Revision History pushes only the device-level configuration snapshot back to the FortiGate; policy packages and ADOM objects are untouched.",
      ],
    ),
    PracticeQuestion(
      question:
          'After reinstalling the policy package, a new BGP peer configured in the device-level DB does not appear on FortiGate. Most likely reason?',
      options: [
        'FortiGate has a BGP template assigned on the FortiManager database.',
        'Admin must run a sanity check — DB may be corrupted.',
        'FortiGate firmware is different from the ADOM version.',
        'Admin must use Install Wizard with "Install device settings only".',
      ],
      correctIndices: [0],
      explanation:
          'When a BGP provisioning template is assigned, it overrides device-level BGP edits on install.',
      optionRationales: [
        "**Correct.** When a BGP provisioning template is bound to the device, the template's BGP settings overwrite anything edited under the device-level DB at install time.",
        "**Incorrect.** A corrupted DB would surface as install failures or sanity errors, not silently drop one new BGP neighbor while installing everything else.",
        "**Incorrect.** A firmware mismatch between FortiGate and the ADOM would block or warn during install, not selectively omit a BGP peer.",
        "**Incorrect.** 'Install device settings only' would still apply BGP from the device DB, but the BGP template assignment is what is actually overriding the manual edit.",
      ],
    ),
    PracticeQuestion(
      question:
          'A CLI script pushed using "Remote FortiGate Directly (via CLI)" fails on "config vpn ipsec phase2-interface" with "object mismatch". Fix?',
      options: [
        'Run the script using the policy package or ADOM database method.',
        'Add the end command after the phase1-interface block.',
        'Add a second phase2-interface block without linking to phase1.',
        'Use IPsec templates to deploy provisioning templates.',
      ],
      correctIndices: [0],
      explanation:
          'Direct-CLI scripts can\'t resolve ADOM object references. Running the script against the policy package or ADOM DB lets phase2 find its phase1.',
      optionRationales: [
        "**Correct.** Direct-to-FortiGate scripts cannot resolve ADOM object references such as the phase1-interface name; running the script against the policy package or ADOM DB lets phase2 resolve its phase1 parent.",
        "**Incorrect.** A missing 'end' would produce a parser/syntax error, not an 'object mismatch' on the phase2 reference.",
        "**Incorrect.** A phase2 tunnel must be linked to a phase1 — adding an unlinked phase2 block is invalid IPsec configuration and will not deploy.",
        "**Incorrect.** IPsec provisioning templates are a separate feature; they do not 'fix' a CLI script that needs to be run against the correct database scope.",
      ],
    ),
    PracticeQuestion(
      question:
          'Reviewing an import report from Remote-FortiGate. What can you conclude?',
      options: [
        'A new policy package named Remote-FortiGate_root will appear in the FortiManager ADOM DB.',
        'FortiManager will create a new firewall address called REMOTE_SUBNET in the ADOM DB.',
        'FortiManager will change the REMOTE_SUBNET config to match the interface mapping from Remote-FortiGate.',
        'FortiManager does not support per-device mapping for firewall addresses.',
      ],
      correctIndices: [0],
      explanation:
          'The import creates a policy package named <device>_<vdom> (Remote-FortiGate_root) holding the imported policies.',
      optionRationales: [
        "**Correct.** When a FortiGate is imported, FortiManager creates a policy package named '<device>_<vdom>' (here Remote-FortiGate_root) in the ADOM to hold the imported policies.",
        "**Incorrect.** REMOTE_SUBNET would only appear as a new ADOM address if it does not already collide with an existing one — the import report indicates the package creation, not unconditional address creation.",
        "**Incorrect.** FortiManager preserves the imported address values; per-device mapping (not rewriting the object) is how interface differences are reconciled.",
        "**Incorrect.** FortiManager fully supports per-device mapping for firewall address objects, including dynamic addresses with per-VDOM values.",
      ],
    ),
    PracticeQuestion(
      question:
          'Pushing a NetFlow configuration script through a policy package fails with "object unrecognized" on line 4. How to apply the script successfully?',
      options: [
        'Use metadata variables when VDOMs are referenced.',
        'Create a normalized interface on the policy layer before running.',
        'Ensure the script user has full VDOM access.',
        'Run the script on the device database.',
      ],
      correctIndices: [3],
      explanation:
          'NetFlow system commands operate at the device level. Running the script against the device DB gives it access to the system objects it needs.',
      optionRationales: [
        "**Incorrect.** Metadata variables resolve per-device values but do not change the database scope the script runs against, which is the actual problem.",
        "**Incorrect.** NetFlow lives under 'config system', not under the policy layer — creating a normalized interface there does not expose system-level commands to the script.",
        "**Incorrect.** Script user permissions are not the cause; the policy-package scope simply does not expose 'config system netflow' commands.",
        "**Correct.** NetFlow ('config system ...') is a device-level configuration, so the script must be executed against the device database to access those system objects.",
      ],
    ),
    PracticeQuestion(
      question:
          'A global policy package is assigned to ADOM1. What happens when the admin creates a new policy package in ADOM1?',
      options: [
        'The admin must assign the global policy package from the global ADOM.',
        'FortiManager automatically installs policies on the new package in ADOM1.',
        'The admin will be able to select the option to assign the global policy package.',
        'FortiManager automatically assigns the global policy package to the new policy package.',
      ],
      correctIndices: [3],
      explanation:
          'When a global package is assigned to an ADOM, every new policy package in that ADOM inherits it automatically.',
      optionRationales: [
        "**Incorrect.** Once a global policy package is assigned to an ADOM, it is inherited automatically; the admin does not need to re-assign it from the global ADOM each time.",
        "**Incorrect.** FortiManager does not auto-install policies on a brand-new package; installation is always an explicit Install Wizard action.",
        "**Incorrect.** The assignment is automatic — there is no per-package opt-in selector for the global package on a new package within an already-assigned ADOM.",
        "**Correct.** Because a global policy package is assigned at the ADOM level, every new policy package created in ADOM1 automatically inherits that global header/footer policy.",
      ],
    ),
    PracticeQuestion(
      question:
          'An install preview shows unexpected changes. Which two things will happen if they continue? (Choose two.)',
      options: [
        'FortiGate HQ-NGFW-1 will use root_CA3 in firewall address objects or policies.',
        'FortiManager will install the CA certificate root_CA3 to authenticate the FGFM tunnel.',
        'FortiGate HQ-NGFW-1 can contact FortiManager acting as an FDS to download FortiGuard updates.',
        'FortiGate HQ-NGFW-1 can use FortiManager firmware templates to upgrade.',
      ],
      correctIndices: [1, 2],
      explanation:
          'The install pushes the CA cert used for the FGFM tunnel and enables FortiGuard updates from FortiManager acting as an FDS.',
      optionRationales: [
        "**Incorrect.** Pushing a CA certificate (root_CA3) does not insert it into firewall address objects or policies — CA certs are used for trust validation, not as policy match criteria.",
        "**Correct.** The install pushes the CA certificate root_CA3 to FortiGate so it can validate FortiManager's certificate when establishing the FGFM management tunnel.",
        "**Correct.** The install also configures FortiGate to use FortiManager as a local FortiGuard Distribution Server (FDS), allowing FortiGuard updates to be pulled from FortiManager instead of the public FDS.",
        "**Incorrect.** Firmware templates are a separate provisioning feature and are not enabled merely by pushing a CA certificate and FortiGuard override settings during this install.",
      ],
    ),
    PracticeQuestion(
      question:
          'FortiManager (10.0.13.120) is behind NAT at 100.65.0.120. The admin configured the NATed IP in FortiManager\'s system admin settings. What happens during FortiGate discovery?',
      options: [
        'FortiManager sets 100.65.0.101 on FortiGate.',
        'FortiManager sets both 100.65.0.120 and 10.0.13.120 on FortiGate.',
        'FortiManager sets 100.65.0.120 on FortiGate.',
        'FortiManager sets both 100.65.0.120 and 100.65.0.101 on FortiGate.',
      ],
      correctIndices: [2],
      explanation:
          'Discovery pushes the publicly reachable (NATed) FortiManager IP to the FortiGate so FGFM can call back to it through the NAT device.',
      optionRationales: [
        "**Incorrect.** 100.65.0.101 is not the FortiManager address at all; FortiGate would never be told to call back to an unrelated IP.",
        "**Incorrect.** FortiManager pushes a single reachable IP to the FortiGate for FGFM call-home; it does not configure both the private and the NATed IP.",
        "**Correct.** With the NATed IP configured under system admin settings, discovery pushes 100.65.0.120 (the publicly reachable address) to FortiGate so FGFM can traverse the NAT device back to FortiManager.",
        "**Incorrect.** Only the configured public/NAT IP is pushed; FortiManager will not configure two unrelated public addresses on the FortiGate.",
      ],
    ),
  ],
);

// Practice Test 2 — additional questions extracted from brave-dumps screenshots
// (Q#32-Q#62), with correct answers and rationales grounded in the
// FortiManager 7.6 Administrator Study Guide (page references inline).
const _test2 = PracticeTest(
  id: 'fmg_admin01_question_bank',
  title: 'Brave-Dumps Question Bank',
  subtitle: '29 additional questions (Q#32-Q#62) from screenshots',
  questions: [
    PracticeQuestion(
      question:
          "Refer to the exhibit. FortiManager # config system global / (global) # set workspace-mode normal / (global) # end. What are two results from the configuration shown in the exhibit? (Choose two answers)",
      options: [
        "Ungraceful closed sessions will keep the ADOM in a locked state until the administrator session times out.",
        "The administrator can lock policy blocks and FortiManager global ADOM.",
        "The same administrator can lock more than one ADOM at the same time.",
        "The administrator must have access to the ADOM to approve changes.",
      ],
      correctIndices: [0, 2],
      explanation:
          "set workspace-mode normal enables Workspace (ALL ADOMs) — locks persist until session timeout if interrupted, and one admin can hold locks on multiple ADOMs concurrently.",
      optionRationales: [
        "**Correct.** When a workspace session is interrupted (browser crash, lost connection), FortiManager keeps the lock until the configured session timeout expires or the session is manually deleted.",
        "**Incorrect.** Workspace mode lets you lock ADOMs/devices/packages/objects, but global header/footer policy editing is governed by global ADOM access rights, not by enabling workspace.",
        "**Correct.** Workspace mode does not restrict an admin to a single lock — the same admin can hold locks on multiple ADOMs concurrently as long as no one else holds them.",
        "**Incorrect.** Approval of changes is workflow-mode behaviour; workspace normal serializes read/write via locking and has no approval stage.",
      ],
    ),
    PracticeQuestion(
      question:
          "Refer to the exhibit. Which two results occur if you run the script using the Device Database option? (Choose two answers)",
      options: [
        "The device Config Status is tagged as Modified.",
        "The script history shows the successful installation of the script on the remote FortiGate.",
        "The successful execution of a script on the Device Database creates a new revision history.",
        "The administrator must install these changes on a managed device using the Install Wizard.",
      ],
      correctIndices: [0, 3],
      explanation:
          "Running a script against the device DB only stages the changes; the device shows Modified and the admin must run the Install Wizard to push to the FortiGate.",
      optionRationales: [
        "**Correct.** Editing the device-level DB (which the script does) flags the device's Config Status as Modified, exactly like any device-level edit in FortiManager.",
        "**Incorrect.** Running on Device Database does not push to the live FortiGate, so script history will not show successful remote installation.",
        "**Incorrect.** Revisions are created when changes are installed on the FortiGate, not when the device DB is staged with a script.",
        "**Correct.** Because the script only updates the device DB, the admin must run the Install Wizard afterwards to push the staged config to the managed FortiGate.",
      ],
    ),
    PracticeQuestion(
      question:
          "Refer to the exhibits. What can you conclude, based on the configuration shown in the exhibit? (Choose one answer)",
      options: [
        "The administrator needs to retrieve the Local-FortiGate configuration to sync with the Security Fabric group, Training.",
        "Policy sequence #1 will be installed on the internal segmentation firewall (ISFW) device root [NAT] and Trainer [NAT] VDOMs.",
        "Policy sequence #3 must have devices or VDOMs listed in the Install On column; otherwise, it will cause errors.",
        "The global policy package will be added to the top of the ISFW policy package.",
      ],
      correctIndices: [1],
      explanation:
          "The Install On column on policy sequence #1 lists ISFW root [NAT] and Trainer [NAT], so the install scope is exactly those two VDOMs.",
      optionRationales: [
        "**Incorrect.** Security Fabric membership has no bearing on policy install targets — install targets are read directly from each policy's Install On column.",
        "**Correct.** Per-rule installation targets in the Install On column control which devices/VDOMs receive a given policy; the exhibit shows ISFW root [NAT] and Trainer [NAT] for sequence #1.",
        "**Incorrect.** A policy with the default 'Installation Targets' in the Install On column installs to all package targets — this is normal and does not cause errors.",
        "**Incorrect.** Whether a global header/footer is added depends on whether a global policy package is assigned to the ADOM, not on device-level install targets.",
      ],
    ),
    PracticeQuestion(
      question:
          "Which output is displayed right after moving the ISFW device from one ADOM to another ADOM? (Choose one answer)",
      options: [
        "STATUS: dev-db: not modified; conf: in sync; cond: OK; dm: retrieved; conn: up",
        "STATUS: dev-db: not modified; conf: in sync; cond: OK; dm: autoupdated; conn: up; vdom flags:0 adom:ADOM76 pkg:[out-of-sync]ISFW",
        "STATUS: dev-db: not modified; conf: in sync; cond: OK; dm: installed; conn: up; vdom flags:0 adom:ADOM76 pkg:[never-installed]",
        "STATUS: dev-db: unknown; conf: out of sync; cond: OK; dm: installed; conn: up; vdom flags:0 adom:ADOM76 pkg:[imported]ISFW",
      ],
      correctIndices: [2],
      explanation:
          "When a device moves to a new ADOM, the policy package and objects do not move with it — the device shows pkg [never-installed] until a package is imported or installed.",
      optionRationales: [
        "**Incorrect.** A line with no ADOM/pkg field is not what you see immediately after a cross-ADOM move; the new ADOM and pkg state must appear.",
        "**Incorrect.** out-of-sync indicates a previously-installed package whose policies have drifted; that state cannot exist immediately after a move because no package is yet associated.",
        "**Correct.** Policies and objects do not move with the device; in the new ADOM the device has no associated policy package, so the package status is [never-installed] until import or install.",
        "**Incorrect.** [imported]ISFW would only appear after the admin runs Import Configuration in the new ADOM.",
      ],
    ),
    PracticeQuestion(
      question:
          "Refer to the exhibits. An administrator admin used the Configuration Revision History window to revert the FortiGate device configuration to revision ID 6. After running the reinstall policy package, the administrator noticed problems with the firewall policy — they could not see the unset comment on policy ID 1. Why did FortiManager not remove the comment from policy ID 1 when the administrator ran reinstall policy package? (Choose one answer)",
      options: [
        "Because the administrator student must install the configuration changes to correctly see the expected results.",
        "Because the administrator must import the firewall policies to update the firewall policy package.",
        "Because every time the administrator uses the revert config file, they must use the Install Wizard instead of running the reinstall policy package.",
        "Because the administrator used the Revision Diff view, which shows what changed, not what will be installed.",
      ],
      correctIndices: [1],
      explanation:
          "Reverting from Configuration Revision History only restores the device-level DB; the ADOM policy package is not refreshed, so the admin must Import Configuration to make the package match the reverted device state.",
      optionRationales: [
        "**Incorrect.** Installing the configuration is exactly what the admin already did via reinstall policy package — the install ran, but the package itself still carried the comment because the revert never touched it.",
        "**Correct.** A device-revision revert restores the device-level DB but does not import its policies into the ADOM policy package; to make the package match the reverted state, run Import Configuration so the package picks up the unset comment.",
        "**Incorrect.** Re-install Policy and the Install Wizard both push the same ADOM policy package to the device — choosing one over the other does not change the outcome.",
        "**Incorrect.** Revision Diff is a read-only comparison view; viewing it has no effect on what gets installed.",
      ],
    ),
    PracticeQuestion(
      question:
          "What allows FortiManager to run CLI scripts on FortiGate devices without prompting for SSH authentication each time? (Choose one answer)",
      options: [
        "FortiGate devices using the legacy login method.",
        "The secure management tunnel between FortiManager and FortiGate devices.",
        "The script using the Remote FortiGate Directly (via CLI) option.",
        "The script on the FortiManager device database.",
      ],
      correctIndices: [1],
      explanation:
          "The FGFM management tunnel between FortiManager and FortiGate is already authenticated, so scripts ride that tunnel without re-prompting for SSH credentials.",
      optionRationales: [
        "**Incorrect.** A 'legacy login method' is not the management mechanism FortiManager uses; FortiManager uses the FGFM tunnel established at registration.",
        "**Correct.** The FGFM secure management tunnel is established and authenticated when the FortiGate is registered; subsequent CLI scripts ride that tunnel without re-prompting for SSH credentials.",
        "**Incorrect.** Remote FortiGate Directly chooses the script target but is not the underlying reason no SSH prompt appears.",
        "**Incorrect.** A script run against the device DB stages changes inside FortiManager and never opens a session to the FortiGate, so SSH authentication is irrelevant to that scope.",
      ],
    ),
    PracticeQuestion(
      question:
          "An administrator assigned the Training global policy package to the Branches policy package in ADOM1. Later, the administrator created a new policy package named Remotes on ADOM1. What should the administrator do to sync the Training global policy package with the Remotes policy package in ADOM1? (Choose one answer)",
      options: [
        "Manually add and assign the Remotes policy package to the Training global policy package.",
        "Use the automatically install policies to ADOM devices method to sync from the Training global policy package to the Remotes policy package.",
        "Assign the Training global policy package to the Remotes policy package.",
        "Unassign the Training global policy package and reassign it to all policy packages within ADOM1.",
      ],
      correctIndices: [2],
      explanation:
          "Global policy packages are assigned per ADOM policy package; you must explicitly add Remotes to the Training global package's assignment list.",
      optionRationales: [
        "**Incorrect.** Wording is reversed — you assign the global package to the local policy package, not the local package to the global package.",
        "**Incorrect.** Automatically Install Policies pushes the policy package to devices, but it does not change the assignment matrix between global and a new local package.",
        "**Correct.** Global policy packages are assigned per ADOM policy package via Assignment > Add ADOM > select the package; to extend it to Remotes, assign the global package to that new package.",
        "**Incorrect.** Unassigning would temporarily remove the global header/footer from Branches and is unnecessary; only Remotes needs the assignment.",
      ],
    ),
    PracticeQuestion(
      question:
          "An administrator receives the import report after importing policies into the policy package layer. Based on the import report, how did FortiManager handle the profile-protocol-options object named default? (Choose one answer)",
      options: [
        "FortiManager deleted the duplicate value from its database.",
        "FortiManager created a new service category in its database.",
        "FortiManager did not update its database with the value.",
        "FortiManager updated the duplicate value in the FortiGate database.",
      ],
      correctIndices: [2],
      explanation:
          "DUPLICATE in the import log means the object exists in the ADOM with the same name and FortiManager kept its existing copy — neither overwriting nor adding a new entry.",
      optionRationales: [
        "**Incorrect.** A DUPLICATE flag preserves the existing ADOM object; FortiManager does not delete duplicate values.",
        "**Incorrect.** Service categories are created only for genuinely new objects, not for items already present and flagged DUPLICATE.",
        "**Correct.** DUPLICATE means the object already exists in the ADOM with the same value, so FortiManager skips it and does not update its database with the value coming from the FortiGate.",
        "**Incorrect.** Import flows from FortiGate to FortiManager, not the other way around.",
      ],
    ),
    PracticeQuestion(
      question:
          "Refer to the exhibit. Which two statements about the configuration shown in the exhibit are true? (Choose two answers)",
      options: [
        "An administrator can lock the Local-FortiGate_root policy package.",
        "The administrator created a snapshot of the Remote-FortiGate policy package.",
        "The FortiManager ADOM workspace mode is set to normal.",
        "The FortiManager is in workflow mode.",
      ],
      correctIndices: [0, 2],
      explanation:
          "The padlock icons on individual policy packages indicate Workspace ALL ADOMs (workspace-mode normal) is enabled, which lets an admin lock one policy package at a time.",
      optionRationales: [
        "**Correct.** In Workspace ALL ADOMs / per-ADOM mode, the lock icon next to a policy package allows an admin to lock that single package independently.",
        "**Incorrect.** A snapshot is captured with ADOM Revisions, not by locking a policy package; the lock icon is concurrency control, not a snapshot indicator.",
        "**Correct.** Per-package lock icons are only available when workspace mode is enabled (set workspace-mode normal); this is the configuration that produces the icons shown.",
        "**Incorrect.** In workflow mode, panes are read-only until a session is locked and edits go through submit/approve; the per-package padlock here is a workspace feature.",
      ],
    ),
    PracticeQuestion(
      question:
          "An administrator notices that CLI scripts are failing on some FortiGate devices because they use different FortiOS versions. Which two actions should the administrator take to fix the failing CLI scripts? (Choose two answers)",
      options: [
        "Create separate ADOMs for each FortiOS version.",
        "Disable CLI scripts for devices using older firmware.",
        "Modify the CLI scripts to include conditional commands based on FortiOS version.",
        "Create version-specific CLI script groups and assign them to the appropriate devices.",
      ],
      correctIndices: [0, 3],
      explanation:
          "Group FortiGates by firmware version into their own ADOMs; combined with version-specific scripts, this avoids syntax mismatches that fail mixed-firmware installs.",
      optionRationales: [
        "**Correct.** The Study Guide recommends grouping devices by firmware version into separate ADOMs because valid CLI syntax varies by version.",
        "**Incorrect.** Disabling CLI scripts for older firmware leaves those devices unmanaged and does not solve the syntax-mismatch problem.",
        "**Incorrect.** TCL/CLI scripts have limited conditional logic and are not the recommended remediation; align ADOM with firmware version instead.",
        "**Correct.** Pairing version-specific CLI scripts with matching version-specific ADOMs guarantees each script uses syntax accepted by the target FortiOS version.",
      ],
    ),
    PracticeQuestion(
      question:
          "Refer to the exhibits. An administrator ran the Install Wizard and selected to install both the policy package and device settings. Why can the administrator not install the policy package on HQ-NGFW-1? (Choose one answer)",
      options: [
        "The administrator must change the Install on column from Installation Targets to HQ-NGFW-1.",
        "The administrator must replace the interface Port6 with port6.",
        "The administrator must use the admin user to install the policy package.",
        "The administrator must remove the policy block assigned to HQ-NGFW-1.",
      ],
      correctIndices: [1],
      explanation:
          "FortiGate physical interface names are lowercase — a normalized interface or per-device mapping referencing 'Port6' fails dynamic interface validation; rename it to lowercase 'port6'.",
      optionRationales: [
        "**Incorrect.** Installation Targets in the Install On column means the policy applies to all package targets; that does not block HQ-NGFW-1 specifically.",
        "**Correct.** The 'dynamic interface check' / 'object not exist' install error indicates the normalized interface name is not mapped to the FortiGate's actual port6 — renaming Port6 to port6 (or adding the per-device mapping) is the standard fix.",
        "**Incorrect.** The admin's role/user is unrelated to the validation error.",
        "**Incorrect.** Removing a policy block discards rules instead of fixing the interface-mapping mismatch causing the install to fail.",
      ],
    ),
    PracticeQuestion(
      question:
          "If one of the secondary FortiManager devices fails, which action must be performed to return the FortiManager HA manual mode to a working state? (Choose one answer)",
      options: [
        "The FortiManager high availability (HA) state transition is transparent to administrators and does not require any reconfiguration.",
        "Run a sanity check on the failed device to make sure HA heartbeat packets are using TCP port 5199.",
        "Manually promote one of the working secondary devices to the primary role.",
        "Remove the peer IP of the failed device on the primary device.",
      ],
      correctIndices: [0],
      explanation:
          "When a secondary fails in manual HA mode, the primary remains primary and continues serving devices — no manual reconfiguration is required to keep the cluster working.",
      optionRationales: [
        "**Correct.** Manual HA failover applies only when the primary fails; if a secondary fails, the primary continues normally and the cluster still functions, so no admin action is needed.",
        "**Incorrect.** TCP 5199 is the heartbeat port, but verifying it does not bring back a failed secondary; the cluster keeps working without that secondary.",
        "**Incorrect.** Promoting a secondary to primary is the procedure when the primary fails, not when a secondary fails.",
        "**Incorrect.** Removing the peer IP of a failed secondary is not part of any recovery procedure.",
      ],
    ),
    PracticeQuestion(
      question:
          "Refer to the exhibit. How does FortiManager get antivirus and IPS updates? (Choose one answer)",
      options: [
        "It uses all URLs in the list that contain the fds host name.",
        "It gets updates from the server with IP address 10.0.1.50.",
        "It connects to all servers marked as FortiGuard Distribution Network (FDN) sources.",
        "It connects to the public FortiGuard servers listed in the configuration.",
      ],
      correctIndices: [1],
      explanation:
          "The exhibit shows index *0 with address 10.0.1.50 source CLI — the asterisk marks the active server, and Strict mode plus a CLI override forces FortiManager to use only that server.",
      optionRationales: [
        "**Incorrect.** FortiManager does not aggregate URLs by hostname pattern; it uses the active server entry indicated by the asterisk in fmupdate view-serverlist.",
        "**Correct.** The exhibit's `*0 10.0.1.50 ... CLI` line indicates 10.0.1.50 is the manually configured override server FortiManager is currently using to fetch antivirus and IPS updates.",
        "**Incorrect.** With Server Override Mode set to Strict, FortiManager does not fall back to other FDN sources.",
        "**Incorrect.** The active server is 10.0.1.50 (a private/override IP), not a public FortiGuard server.",
      ],
    ),
    PracticeQuestion(
      question:
          "Refer to the exhibit. What percentage of the available RAM is being used by the process in charge of downloading the web and email filter databases from the public FortiGuard servers? (Choose one answer)",
      options: [
        "1.5",
        "3.1",
        "4.1",
        "2.9",
      ],
      correctIndices: [2],
      explanation:
          "fgdlinkd is the FortiManager process that downloads web filter and email filter databases from public FortiGuard servers; in the exhibit it is consuming 4.1% of system memory.",
      optionRationales: [
        "**Incorrect.** 1.5 corresponds to a different process line, not fgdlinkd.",
        "**Incorrect.** 3.1 belongs to fmsvrd / a similar service process, not the fgdlinkd downloader.",
        "**Correct.** fgdlinkd is the process that downloads web filter and email filter databases from public FortiGuard servers; the top output shows 4.1% MEM next to it.",
        "**Incorrect.** 2.9 is the %MEM of a different daemon line and is not the web/email filter downloader.",
      ],
    ),
    PracticeQuestion(
      question:
          "An administrator added BR1-FGT-1 to FortiManager and started importing the policy package. During the process, they saw that they need to choose values from FortiGate or FortiManager. Which conclusion is most clearly supported by the exhibits? (Choose one answer)",
      options: [
        "BR1-FGT-1 does not support the SSL/SSH profile with HTTPS on port 443.",
        "The administrator must match the FortiOS firmware version with the FortiManager ADOM firmware version to resolve the conflict status.",
        "The default Firewall Profile-Protocol-Options object is the only profile that does not significantly affect any configuration changes on either FortiManager or FortiGate.",
        "FortiManager has a different FortiGuard database compared to FortiGate BR1-FGT-1 for the QUIC protocol.",
      ],
      correctIndices: [1],
      explanation:
          "Object Conflicts during import are most often caused by ADOM/FortiOS firmware version mismatches that produce different default values; aligning ADOM and device firmware resolves the conflict.",
      optionRationales: [
        "**Incorrect.** FortiOS supports SSL/SSH inspection on HTTPS/443; the conflict shown is a value mismatch on imported objects, not unsupported features.",
        "**Correct.** ADOM and FortiGate firmware mismatch is a primary cause of value conflicts during import — defaults differ between FortiOS releases.",
        "**Incorrect.** Profile-Protocol-Options changes do affect inspection behaviour; calling them inconsequential is incorrect.",
        "**Incorrect.** FortiGuard databases are separate from configuration objects and would not surface as object-value conflicts on import.",
      ],
    ),
    PracticeQuestion(
      question:
          "Refer to the exhibits. Which IP/netmask will be present in the LAN firewall address object on the Remote-Firewall? (Choose one answer)",
      options: [
        "172.16.0.0/255.255.255.0",
        "10.0.0.0/255.255.255.0",
        "192.168.1.0/255.255.255.0",
        "172.16.10.0/255.255.255.0",
      ],
      correctIndices: [1],
      explanation:
          "The address object's default value is 10.0.0.0/24 and the per-device mappings cover only BR1-FGT-1 and HQ-NGFW-1; Remote-Firewall has no per-device mapping, so it installs with the default.",
      optionRationales: [
        "**Incorrect.** 172.16.0.0/24 is the per-device mapping for BR1-FGT-1, not for Remote-Firewall.",
        "**Correct.** Devices without a per-device mapping receive the address object's default value; Remote-Firewall has no mapping, so it gets 10.0.0.0/255.255.255.0.",
        "**Incorrect.** 192.168.1.0/24 corresponds to a different per-device mapping (HQ-NGFW-1).",
        "**Incorrect.** 172.16.10.0/24 is another per-device mapping value; it does not apply to Remote-Firewall.",
      ],
    ),
    PracticeQuestion(
      question:
          "Refer to the following configuration. FortiManager # config system global / set workspace-mode normal / end. What are two results from the configuration shown in the exhibit? (Choose two answers)",
      options: [
        "The same administrator can lock more than one ADOM at the same time.",
        "Multiple administrators can lock and work on separate ADOMs at the same time.",
        "All changes must be approved before they can be installed on a device.",
        "Concurrent read-write access to an ADOM is disabled.",
      ],
      correctIndices: [1, 3],
      explanation:
          "Workspace ALL ADOMs disables concurrent read/write to a locked ADOM and lets different admins lock different ADOMs and work in parallel.",
      optionRationales: [
        "**Incorrect.** While one admin can hold multiple locks, the better-paired answers describe how different admins coexist and how read-write is serialized.",
        "**Correct.** With workspace mode enabled, multiple administrators can each lock and work on different ADOMs concurrently.",
        "**Incorrect.** Approval-before-install is a workflow-mode behaviour, not workspace.",
        "**Correct.** Workspace mode disables concurrent read/write to any locked item — only the lock holder has write, all others get read-only.",
      ],
    ),
    PracticeQuestion(
      question:
          "Refer to the exhibit. Which two actions will occur if you run the script using the Remote FortiGate Directly (via CLI) option? (Choose two answers)",
      options: [
        "FortiManager will provide a preview of CLI commands before executing this script on a managed FortiGate.",
        "FortiManager will create a new revision history.",
        "FortiGate will auto-update the FortiManager device-level database.",
        "You will have to install these changes using the Install Wizard.",
      ],
      correctIndices: [1, 2],
      explanation:
          "Remote FortiGate Directly pushes CLI to the live FortiGate; the device then triggers FortiManager auto-update of the device DB and creates a new revision — no Install Wizard step needed.",
      optionRationales: [
        "**Incorrect.** Remote FortiGate Directly executes the script immediately; there is no install-preview step before commands run on the live FortiGate.",
        "**Correct.** Auto-update (sync of out-of-band changes from FortiGate) triggers a new revision history entry; running the script directly causes that auto-update flow.",
        "**Correct.** Once the script runs on the FortiGate, the changes flow back to FortiManager via FGFM auto-update, refreshing the device-level DB.",
        "**Incorrect.** The Install Wizard would only be required if the script had run against the device DB; running directly bypasses the staged DB.",
      ],
    ),
    PracticeQuestion(
      question:
          "An administrator created a new ADOM named Training for FortiGate devices only. Then, the administrator added the root FortiGate device of a Security Fabric group to the Training ADOM. Which statement correctly describes the expected result for the downstream devices in the Security Fabric? (Choose one answer)",
      options: [
        "The downstream devices are automatically authorized.",
        "The downstream devices will appear in the Managed FortiGate section of the root ADOM.",
        "The downstream devices show as unauthorized in the root ADOM.",
        "The downstream devices must be added using the Add Device wizard.",
      ],
      correctIndices: [2],
      explanation:
          "After the root FortiGate of a Security Fabric is added, all downstream devices are automatically discovered as Unauthorized in the root ADOM — they must be authorized before they can be managed.",
      optionRationales: [
        "**Incorrect.** Downstream Security Fabric members are not auto-authorized — they appear as Unauthorized and must be approved.",
        "**Incorrect.** Downstream devices appear in the root ADOM's unauthorized list, not as Managed FortiGate entries.",
        "**Correct.** After adding the root FortiGate, all downstream devices in the fabric are automatically added as Unauthorized in the root ADOM.",
        "**Incorrect.** Downstream members are auto-discovered (no Add Device wizard needed); the admin's job is to authorize them.",
      ],
    ),
    PracticeQuestion(
      question:
          "Refer to the exhibit. An administrator has assigned the default system template to install all devices with the FortiAnalyzer IP address 10.0.13.12. However, not all FortiGate devices can reach FortiAnalyzer using the default interface. Some devices may use the LAN interface, while others may use the WAN interface. How can the administrator change the source interface for FortiGate devices using the default system template? (Choose one answer)",
      options: [
        "Use per-device dynamic object configurations at the ADOM level and apply them in the template.",
        "Configure a metadata variable at the ADOM level and use it in the template.",
        "Create a different system template for each FortiGate, if the configuration is different.",
        "Create a meta field on FortiManager system settings of type Device and use it in the template.",
      ],
      correctIndices: [1],
      explanation:
          "ADOM-level metadata variables resolve to per-device values when the template is installed, so a single system template can use a variable that maps to LAN or WAN depending on the device.",
      optionRationales: [
        "**Incorrect.** Per-device dynamic object mappings handle addresses, IP pools, and VIPs, not the source-interface field of a template.",
        "**Correct.** ADOM-level metadata variables can be used in templates and resolved per device via per-device mappings — exactly the right tool to substitute a different source interface per FortiGate.",
        "**Incorrect.** Creating a separate template per FortiGate defeats the purpose of a default system template; metadata variables exist to avoid template proliferation.",
        "**Incorrect.** Meta fields on system settings are tag-style attributes and cannot be substituted into template configuration values.",
      ],
    ),
    PracticeQuestion(
      question:
          "Refer to the exhibit. Which statement about the environment shown in the exhibit is true? (Choose one answer)",
      options: [
        "You must restart the secondary device if you promote it to primary.",
        "No FortiGuard packages have been synchronized between the cluster members.",
        "A failover will take place after five minutes without receiving heartbeat packets.",
        "FortiAnalyzer features are not enabled on this FortiManager device.",
      ],
      correctIndices: [1],
      explanation:
          "Module Data Synchronized is 0.0 KB on both members — FortiManager HA does not sync FortiGuard antivirus/IPS/web-filter packages between cluster members.",
      optionRationales: [
        "**Incorrect.** Reboot is not required when promoting a secondary to primary in manual mode.",
        "**Correct.** FortiManager HA does not synchronize FortiGuard packages — each member downloads its own — and 0.0 KB Module Data Synchronized confirms it.",
        "**Incorrect.** Failover Threshold and Heartbeat Interval values shown do not configure a five-minute timer.",
        "**Incorrect.** The cluster status panel does not show whether FortiAnalyzer Features are enabled.",
      ],
    ),
    PracticeQuestion(
      question:
          "Refer to the exhibit. What can you conclude from the failed installation log shown in the exhibit? (Choose one answer)",
      options: [
        "Policy ID 2 is installed in the disabled state.",
        "Policy ID 2 will not be installed.",
        "Policy ID 2 is installed without a source address.",
        "Policy ID 2 is installed without the remote user student.",
      ],
      correctIndices: [1],
      explanation:
          "The user/local 'student' edit fails (LDAP server attribute missing); the user object is never created, so the firewall policy referencing it cannot install.",
      optionRationales: [
        "**Incorrect.** The log shows a referenced user object failing, not a policy being toggled to disabled.",
        "**Correct.** Because the 'student' user object fails to install (Attribute 'ldap-server' MUST be set, parse error, return code -3), policy ID 2 referencing it cannot be installed.",
        "**Incorrect.** A missing source address would produce a different validation error.",
        "**Incorrect.** A FortiGate policy referencing a user object will not partially install minus the user — the dependency must resolve first.",
      ],
    ),
    PracticeQuestion(
      question:
          "A FortiManager administrator has moved a FortiGate device to a new ADOM, but they cannot see the policy or object configurations for that FortiGate. What should the administrator do to see the policy or object configurations? (Choose one answer)",
      options: [
        "Use ADOM sync to restore the missing configurations.",
        "Use ADOM shared objects to restore all missing data.",
        "Reset the device and add it to the new ADOM again.",
        "Import the policy package manually using the Import Configuration wizard.",
      ],
      correctIndices: [3],
      explanation:
          "When a device moves between ADOMs, shared policy packages and objects do not move with it — re-import the policies into the new ADOM.",
      optionRationales: [
        "**Incorrect.** There is no 'ADOM sync' feature that pulls a moved device's old policies into the new ADOM.",
        "**Incorrect.** ADOM shared objects belong to the destination ADOM's own object database — they don't retrieve the moved FortiGate's previous package.",
        "**Incorrect.** Resetting and re-adding the FortiGate is destructive and unnecessary.",
        "**Correct.** Per ADOM Best Practices, when a device migrates to a different ADOM, the shared policy package and objects stay behind, so the admin must re-import policies via Import Configuration.",
      ],
    ),
    PracticeQuestion(
      question:
          "An administrator sees that the policy package status of HQ-NGFW-1 is Never Installed. What can you conclude from this status? (Choose one answer)",
      options: [
        "The policies have not yet been retrieved from the HQ-NGFW-1 device-level database of FortiManager.",
        "The policy package was never imported to the revision history after HQ-NGFW-1 was registered on FortiManager.",
        "The firewall policies were created or changed in the ADOM, and they need to be installed on the managed HQ-NGFW-1 for the first time.",
        "The firewall policies exist only in the HQ-NGFW-1 device-level database, and no policy package has been assigned to the firewall.",
      ],
      correctIndices: [2],
      explanation:
          "Never Installed means the policy package exists in the ADOM but the Install Wizard has never pushed it to the FortiGate yet.",
      optionRationales: [
        "**Incorrect.** Retrieval from the device-level DB is tracked under Config Status (Synchronized/Modified), not under Never Installed.",
        "**Incorrect.** Revision history is a per-device repository, not a target of policy-package import.",
        "**Correct.** Never Installed means the policy package exists in the ADOM but has never been pushed to the device, so the admin must run the Install Wizard for the first time.",
        "**Incorrect.** Never Installed is a status on the policy-package side, not a statement that policies exist only in the device-level DB.",
      ],
    ),
    PracticeQuestion(
      question:
          "An administrator upgrades FortiManager with workspace mode (per ADOM) enabled to the latest version but notices that the ADOM versions did not change. Why were the ADOMs not upgraded? (Choose one answer)",
      options: [
        "A FortiManager process task is stuck and blocking the ADOM upgrade, so the administrator must fix it.",
        "A user had all ADOMs locked before the upgrade, which stopped them from being upgraded.",
        "FortiManager does not automatically upgrade ADOMs after a firmware upgrade.",
        "The administrator did not run the database integrity check before performing the upgrade.",
      ],
      correctIndices: [2],
      explanation:
          "When you upgrade FortiManager firmware, the existing ADOMs are not automatically upgraded — administrators must upgrade ADOMs manually.",
      optionRationales: [
        "**Incorrect.** A stuck task would surface as an error in Task Monitor, not as silently unchanged ADOM versions across every ADOM.",
        "**Incorrect.** Workspace locks block edits to a locked item but do not prevent firmware upgrade activity from upgrading the ADOM database schema.",
        "**Correct.** The Supported ADOM Versions slide explicitly states existing ADOMs are not automatically upgraded after a firmware upgrade.",
        "**Incorrect.** Skipping the integrity check is hygiene, not the cause of unchanged ADOM versions.",
      ],
    ),
    PracticeQuestion(
      question:
          "What are two expected results when both FortiManager and FortiGate are behind network address translation (NAT) devices? (Choose two answers)",
      options: [
        "FortiGate is discovered by FortiManager through the FortiGate NATed IP address.",
        "During discovery, the FortiManager NATed IP address is not set by default on FortiGate.",
        "FortiGate can announce itself to FortiManager only if the FortiManager non-NATed IP address is configured on FortiGate under central management.",
        "If the FortiGate-FortiManager communication protocol (FGFM) tunnel is torn down, FortiManager will try to reestablish the FGFM tunnel.",
      ],
      correctIndices: [0, 1],
      explanation:
          "Discovery uses the FortiGate's NATed IP, and the FortiManager NATed IP is not pushed to FortiGate by default — it must be configured manually.",
      optionRationales: [
        "**Correct.** FortiManager reaches the FortiGate over the public/NATed IP that the NAT device translates back to the FortiGate's internal address.",
        "**Correct.** By default, discovery does not set the FortiManager NATed IP on the FortiGate — the admin has to configure it under central management so FortiGate can dial home.",
        "**Incorrect.** FortiGate cannot reach a non-NATed (private) FortiManager IP from across a NAT boundary.",
        "**Incorrect.** FGFM tunnel teardown is reestablished by FortiGate (fgfmd) initiating call-home, not by FortiManager dialing in through the remote NAT.",
      ],
    ),
    PracticeQuestion(
      question:
          "An administrator created a new global policy package that includes both header policies and footer policies. What two things must the administrator know before deploying the global policy package to ADOM2? (Choose two answers)",
      options: [
        "They can promote ADOM2 objects to global objects.",
        "They can assign the global policy package to all or selected policy packages within ADOM2.",
        "They must install from the ADOM2 layer to FortiGate when using the Automatically install policies to ADOM devices option.",
        "They can synchronize policy packages by importing from the ADOM2 policy package into the global ADOM policy package.",
      ],
      correctIndices: [1, 2],
      explanation:
          "Assignment scope inside ADOM2 is configurable (all or selected packages); with Automatically Install Policies enabled, install pushes from ADOM2 down to the FortiGates.",
      optionRationales: [
        "**Incorrect.** Promotion of per-ADOM objects to global objects is not part of global policy package assignment.",
        "**Correct.** The assignment dialog lets the admin pick All Policy Packages or Specify Policy Packages To Assign within the target ADOM.",
        "**Correct.** With Automatically Install Policies to ADOM Devices enabled, the install pipeline pushes from the ADOM2 policy packages to the targeted FortiGates.",
        "**Incorrect.** Global packages flow from the global ADOM down into ADOMs — there is no supported import that pushes ADOM2 policies up.",
      ],
    ),
    PracticeQuestion(
      question:
          "Which two statements about the integrity of databases on FortiManager are correct? (Choose two answers)",
      options: [
        "The diagnose cdb check adom-integrity command can correct issues related to locked devices.",
        "The diagnose dvm check-integrity command attempts to fix a corrupted file system.",
        "Scheduled backups run database integrity commands automatically.",
        "You should fix all database integrity issues before performing a script.",
        "Not following the correct upgrade path may cause inconsistencies in the databases.",
      ],
      correctIndices: [2, 4],
      explanation:
          "Scheduled backups run integrity checks automatically, and skipping the documented upgrade path is a documented cause of database inconsistencies.",
      optionRationales: [
        "**Incorrect.** diagnose cdb check adom-integrity inspects ADOM consistency; it does not correct locked-device states.",
        "**Incorrect.** diagnose dvm check-integrity validates DVM database structure; it does not repair the underlying file system.",
        "**Correct.** Scheduled FortiManager backups run integrity checks as part of the backup pipeline.",
        "**Incorrect.** Running an integrity fix is not a strict prerequisite for executing a script.",
        "**Correct.** Skipping intermediate firmware versions on an upgrade path is a documented cause of database inconsistencies.",
      ],
    ),
    PracticeQuestion(
      question:
          "Which FortiGate configuration setting is part of an ADOM-level database on FortiManager? (Choose one answer)",
      options: [
        "Security profiles",
        "Routing",
        "NSX-T service template",
        "SNMP",
      ],
      correctIndices: [0],
      explanation:
          "Security profiles (AV, IPS, web filter, app control) live in the ADOM-level Policy & Objects database and are shared by all devices in that ADOM.",
      optionRationales: [
        "**Correct.** Security profiles are stored in the ADOM-level Policy & Objects database so they can be shared across every FortiGate and policy package in the ADOM.",
        "**Incorrect.** Routing (static, BGP, OSPF) is per-device configuration in the device-level database.",
        "**Incorrect.** NSX-T service template integration is configured per device under fabric/connector settings.",
        "**Incorrect.** SNMP settings are device-level system configuration stored under the device DB.",
      ],
    ),
  ],
);

const List<PracticeTest> practiceTests = [
  _test1,
  _test2,
];
