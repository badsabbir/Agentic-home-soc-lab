# Final demo - the project tour (13:46, voice-over and captions)

Real screen recordings of the lab, plus clean cards made as a slide deck (light background, teal accent): the
cover, the intro, the diagram, a title card for every part, the future additions and the thank-you card.
Every caption is one voice line: the page stays on screen exactly as long as the voice talks about it.
Waits are sped up and marked, for example "x12". Quiet dark-electronic background music that dips under the voice.
Cards: open the deck, press Present and record it with OBS, so the boxes keep their movement.

How it was edited: ffmpeg cuts the recordings into 115 scenes (one page, one caption), a text-to-speech voice
(Kokoro, voice "am_puck") reads the captions, and each scene is timed to its own voice line.
Blurred on purpose: the Admin page behind the Demo panel, other people's names in Discord, personal details in File Explorer.

## The 11 parts

| # | Part | Starts at | Source |
|---|---|---|---|
| 1 | Introduction | 0:00 | cards: cover + the project |
| 2 | The diagram | 0:31 | title card + diagram card (boxes appear one by one) |
| 3 | Start script | 1:36 | title card + recording |
| 4 | The SOC Console | 2:50 | title card + recording |
| 5 | Launching the attack | 4:57 | title card + recording |
| 6 | Catching it | 6:41 | title card + recording |
| 7 | Handling the alert | 9:06 | title card + recording |
| 8 | The AI assistant | 11:02 | title card + recording |
| 9 | Stop script | 12:27 | title card + recording |
| 10 | Future additions | 13:02 | title card + Active Directory / OpenCTI / spam and phishing detector |
| 11 | Thank you | 13:37 | thank-you card |
| | End | 13:46 | |

### Captions (the voice reads the sentence)

**1. Introduction**
- *A complete SOC, on one laptop*: Five virtual machines play the attacker, the victim and the whole security team: logs, alarms, AI triage, cases and chat.
- *Detect, triage, decide*: Attacks are caught in the logs, explained by an AI that runs locally, and handed to a human who makes the final call.
- *27 attack techniques caught*: Every MITRE ATT&CK technique tested so far raised an alarm. None ran unseen.

**2. The diagram**
- *1 · Kali, the attacker*: Caldera, an attack simulation tool, runs real attacker techniques from this machine.
- *2 · win-target, the victim*: A Windows PC where Sysmon records every program, network connection and change.
- *3 · Splunk, the SIEM*: It collects all the logs and checks them against about 20 alarms, every few minutes.
- *4 · The local AI*: An AI model running on the laptop reads each alarm and writes a report. Suricata watches the network.
- *5 · IRIS and Discord*: The report is filed in DFIR-IRIS, and a card with action buttons is posted in Discord.
- *6 · You, the analyst*: A human reads the card and decides: isolate the PC from the network, or dismiss the alarm.
- *The AI stays on the laptop*: No cloud AI ever sees the logs or writes the reports. Only the short alert cards go to Discord.

**3. Start script**
- *One double-click starts it all*: The start script wakes up the five virtual machines in the right order, Splunk first.
- *Waiting for each machine*: It waits until a machine answers before moving on, so nothing starts half-ready.
- *One machine at a time*: The AI server, the case tools, the victim and finally Kali, each one confirmed in green.
- *Every service is checked*: Splunk, the local AI, the SOC Console, DFIR-IRIS, the Discord bot and Caldera must all answer.
- *All systems online*: The green banner only appears when every single check has passed.
- *Warming up the AI*: The model is loaded in advance, so the first alarm gets its report in about a minute instead of four.
- *Press Enter to continue*: One key closes this window and opens the whole control room.
- *Discord opens*: The lab's own server, on the channel where the bot posts every alarm.
- *The terminals open*: One tab for each virtual machine, already connected.
- *Caldera is ready*: The attack tool is running on Kali. No agents and no operations yet, so nothing is attacking the lab.
- *DFIR-IRIS is ready*: The case-management tool, where every alarm is filed for the analyst.
- *And the SOC Console*: The lab's own dashboard, with all five machines online.

**4. The SOC Console**
- *The SOC Console*: A dashboard built for this lab: one place to watch every machine, alarm and log.
- *A light for every service*: Along the top, green means it answers. If anything stops, its light turns red.
- *Live log traffic*: How many events arrive each minute, and what kind: programs, network, files and registry.
- *The latest events*: The most recent Sysmon events from win-target, with the program behind each one.
- *Click any machine*: Kali, the attacker: its address, what it runs, and whether it answers right now.
- *win-target, the victim*: Its logs, its last alarm, the AI's verdict, and whether it is isolated.
- *siem, where Splunk runs*: Each card also checks the network card, to be sure it is really the same machine.
- *ai-mw, the brain*: It runs the triage app, the local AI and this SOC Console.
- *case-bot*: DFIR-IRIS for the cases, and the Discord bot for the decisions.
- *The alerts, in numbers*: Alarms per day, which ones fire most, what the AI decided, and how fast the lab detects.
- *Every alert, one by one*: How serious it is, what the AI suggests, and what was decided in Discord.
- *One alert, opened*: What the AI found, the evidence behind it, and what the analyst should check next.
- *The cases*: Every case from DFIR-IRIS, without switching tools.
- *IP reputation check*: Type a public address, and the console asks AbuseIPDB and VirusTotal about it.
- *All five hosts*: Address, network card, services, isolation and last alert for each machine.
- *Hunt*: Build a search by log, time, host or keyword. The console can only read, never change anything.
- *Live logs*: New events from Windows and from the network, refreshed every 15 seconds.
- *Detection health*: Every alarm, when it last ran and whether it works. A silent alarm is flagged.
- *27 techniques caught, none missed*: On the MITRE ATT&CK map, green means a real test raised an alarm that reached Discord.
- *One could not run*: T1018, the grey box, needs a Windows domain. That is the next build.
- *An AI assistant*: It answers questions about the lab, right here. We will come back to it.

**5. Launching the attack**
- *The Demo button*: From the SOC Console, one click starts a real but harmless attack on win-target.
- *Deploying the agent*: A small Caldera agent starts on win-target. That alone already sets off the Masquerading alarm.
- *Running the attack plan*: One click on Run attack plan, and Caldera begins looking around on win-target.
- *The agent checks in*: In Caldera, the agent on win-target shows up as alive and trusted.
- *The attack, seen from Caldera*: The operation started from the SOC Console appears here, with win-target as its target.
- *The first command*: Identify active user: who is logged in on win-target?
- *One step after another*: The first step succeeded. The second one lists the local users.
- *The Demo panel follows along*: Each step turns to done as Caldera finishes it, with its MITRE technique number next to it.
- *Which programs are running?*: The third step asks win-target for its list of processes.
- *What the lab should notice*: The agent starting, its network traffic seen by Suricata, and a burst of discovery commands.
- *Looking for a domain controller*: The fifth step searches for a Windows domain, which this lab does not have yet.
- *One step fails, as expected*: Discover domain controller failed: there is no Active Directory yet. That is the next build.
- *Which antivirus is running?*: The sixth step looks for security software, just as an intruder would.
- *Real commands, real output*: Every line keeps the command Caldera ran and the answer win-target gave.
- *Who has which rights?*: The seventh step reads the permission groups on win-target.
- *Every step is recorded*: So the attack can be compared with what the lab detected.
- *The last step*: Identify firewalls: the eighth and final command.
- *The attack is finished*: Eight steps, run on win-target. Now the real question: did the lab notice?

**6. Catching it**
- *First stop: Live logs*: Everything the lab records, refreshed every 15 seconds.
- *Every program that started*: With the filter on Program started, win-target's activity shows up line by line.
- *Sysmon sees it all*: Each line has the time, the user and the full command.
- *There is the attack*: This long command is Caldera asking which antivirus is installed. Sysmon kept it.
- *Switching to the network*: The same page can show other logs. Next: everything Suricata saw.
- *Suricata sees the network*: Every connection between the lab machines, with its source and destination.
- *The attack tool, flagged*: Suricata recognises Caldera's agent calling Kali on port 8888, and marks it as malware.
- *Again and again*: Each time the agent calls home, the same alerts come back.
- *Every alarm is running*: Detection health confirms that the lab's alarms are checking the logs.
- *19 healthy alarms*: None silent, none missing a host. Two are retired and switched off on purpose.
- *The cards arrive in Discord*: Splunk's alarms fired. For each one, the local AI wrote a verdict and the bot posted a card.
- *A full report in DFIR-IRIS*: The title of the card opens the same alarm in DFIR-IRIS, with the AI's full report.
- *In plain words*: PowerShell history was cleared on win-target. The AI says medium, and asks for more data.
- *The second card*: Suricata's alarm. The AI rates this one high, and suggests to escalate.
- *What happened, and what to do*: How serious it is, what to do next, and which questions the analyst should answer.
- *Evidence, not guesses*: The report lists the source, the target, the port and the network signatures that matched.
- *The alerts page*: Back in the SOC Console, today's alarms are already counted.
- *Escalate, or need more data*: High alarms are escalated. For medium ones, the AI asks the analyst to collect more facts first.
- *The same report, right here*: Clicking an alert opens the AI's report, with a link to the logs around it.
- *Straight to the evidence*: That link opens Hunt, already set to 15 minutes either side of the alarm.
- *The search behind it*: Hunt shows the exact Splunk search it ran, so every result can be checked by hand.
- *Mapped to MITRE ATT&CK*: The industry-standard map of attack techniques, with what this lab can catch.
- *The attacker was looking around*: Most of this attack sits in the Discovery column, the longest one on the map.
- *Green means proven*: A box only turns green after a real test raised an alarm that reached Discord.

**7. Handling the alert**
- *Before the decision*: win-target is still online, and the alarms are waiting for an answer.
- *The human makes the final call*: The AI suggests what to do, but only the analyst can act.
- *Two buttons on every card*: Isolate cuts the machine off the network. Dismiss closes the alarm as harmless.
- *Isolate, then confirm*: A confirmation step prevents cutting a machine off by accident.
- *The bot goes to work*: Isolating takes up to a minute. Until then, the map still shows win-target online.
- *win-target is isolated*: The map marks it in red. It can still send its logs to Splunk.
- *Confirmed in Discord*: The bot checked that the isolation really worked, and opened case 27 in IRIS.
- *A second card, the same machine*: Alarm 91 comes from the same attack, so the analyst isolates on that card too.
- *Isolating, in progress*: The card shows what the bot is doing, so the analyst knows where it stands.
- *Logs still flow*: The machine is cut off, but its logs keep arriving, so the investigation can go on.
- *Three cards, one machine*: Alarm 89 is isolated as well. Now three cards hold win-target.
- *The decision is written on the card*: Who isolated it, when, and the case number, so the next analyst sees what happened.
- *Releasing the first card*: Now the way back. The bot asks for confirmation here too.
- *It stays isolated*: Card 92 is released, but the map still shows win-target as isolated.
- *The bot explains why*: Cards 89 and 91 still hold it. This safety rule is built into the lab.
- *Releasing the second card*: Now only card 89 still holds win-target.
- *The last release frees it*: Only when every card is released does win-target go back on the network.
- *One card left*: The Suricata alarm was never isolated. The analyst closes it with Dismiss.
- *Released, and checked*: The machine answers again. Its card already says released, and the map follows a moment later.
- *Back online*: The red mark is gone. win-target is healthy again.

**8. The AI assistant**
- *An AI assistant, built in*: Open the AI assistant in the SOC Console, and chat with the lab's own local AI.
- *Ask in plain words*: Is anything wrong in the lab right now? No commands, no query language.
- *It looks before it answers*: The model runs on the laptop itself. It reads the lab's live status, then replies.
- *A plain answer*: Everything is online and running normally.
- *A follow-up question*: What happened on win-target in the last hour? It remembers the conversation.
- *Real numbers, not guesses*: 124 Sysmon events in the last 10 minutes, read from the lab itself.
- *The same assistant in Discord*: A private message to the bot works the same way, from a phone too.
- *Summaries on request*: Tonight's alerts in a few lines, useful at the end of a shift.
- *Check any IP address*: One click asks AbuseIPDB and VirusTotal whether an address is known to be malicious.
- *Two opinions on one address*: AbuseIPDB gives it zero out of 100, and no VirusTotal vendor calls it bad. It belongs to Google.
- *Private addresses stay private*: A lab address is refused. It is never sent to an outside service.
- *Every report is kept*: All AI reports are stored in Splunk too, in their own index.
- *Eight reports in 24 hours*: One search brings back every report the local AI wrote.
- *One event per alarm*: Each report keeps the alarm, the host, the AI's decision and its evidence, all searchable.

**9. Stop script**
- *One double-click shuts it down*: The stop script turns the lab off in the right order.
- *Caldera stops first*: The attack server on Kali is asked to stop, before any machine is turned off.
- *Each machine, cleanly*: Every machine is asked to shut down properly, and the script waits for each one.
- *One by one*: Kali, win-target, case-bot and then the AI server.
- *Splunk goes last*: That way, it can receive logs until the very end.
- *All machines are off*: Even the SOC Console stops answering. Next time, one double-click brings it all back.

**10. Future additions**
- *Active Directory*: A Windows domain with users and logins to attack and defend. It also unlocks T1018, the one technique not tested yet.
- *OpenCTI*: Threat intelligence: every alarm checked against known bad addresses and attacker groups.
- *Spam and phishing detector*: A test mailbox the local AI watches, flagging dangerous emails and checking their links on VirusTotal.

**11. Thank you**
- No voice: the music fades out over the card.

## What was built for the demo
- `scripts\Start-SocLab-Demo.cmd` (runs `Start-SocLab.ps1 -Demo`): title, AI warm-up, and at READY nothing is
  open yet. Press **Enter**: the start window closes, and the SOC Console, Splunk, IRIS, Caldera, Discord and an
  SSH terminal per machine open (only when ALL SYSTEMS ONLINE).
- Discord opens on the lab server when `scripts\config.local.discord.txt` holds the channel link
  (Discord: right-click the channel -> Copy Link). The file is git-ignored.
- AI speed: ai-mw memory 9500 MB, kali 3072 MB (laptop about 26 of 32 GB, room left for OBS). Cold report
  3 min 32 s, warm 62 s, so the demo start warms the AI up and the triage app keeps it loaded 30 minutes.
- Every isolation must be cleared before win-target is released (see docs/04-iris-discord.md).

## Things learned in the rehearsals
- The start takes about 6 minutes: speed it up in the edit.
- Browser zoom 90% (Ctrl and minus): at 100% the MITRE page's right edge is cut off.
- The Discord card takes a while: Splunk checks every 10 minutes, then the AI needs about a minute. Speed it up.
- **Wait at least 1 hour after any rehearsal** (or record on a fresh start): most alarms pause 30-60 minutes
  per machine after a card, so a second Demo run soon after the first gives only 1 card.
- Stop-SocLab: kali says "no answer" first, then the console badge turns grey. Good as the ending.

## Recording checklist (OBS Studio)
**Once: set up OBS** (free, obsproject.com)
1. Settings -> Video: Base and Output resolution **1920x1080**, **30** frames per second.
2. Settings -> Output -> Recording: format **MP4**; a **hardware** encoder if listed (NVIDIA NVENC, AMD or
   Intel Quick Sync), otherwise x264. Quality: "High Quality".
3. Scene "Demo" -> Sources -> + -> **Display Capture** -> the laptop screen.
4. Mute the microphone (the voice is added in the edit). Keep "Desktop Audio" only for Discord's notification sound.
5. Settings -> Hotkeys: Start Recording **Ctrl+Shift+R**, Stop Recording **Ctrl+Shift+S**.
6. Test: record 30 seconds, play it back, check it is sharp and smooth.

**Before each take: privacy and a clean screen**
- Browser: hide the bookmarks bar (**Ctrl+Shift+B**), close every tab not in the demo, zoom **90%**.
  Log in to the SOC Console BEFORE recording, and do not open the Admin page on camera.
- Discord: show only the lab server's alert channel; close DMs and other servers.
- Windows: **Do not disturb** on, other apps closed, personal desktop icons hidden.
- The lab: off, and no Demo run in the last hour.

**Record part by part** (one OBS file per part, parts 3 to 9): stop OBS between parts, keep the lab running.
Mistake during a take? Keep going: it can be cut in the edit.
