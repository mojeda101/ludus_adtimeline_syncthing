# Ansible Role: ludus_adtimeline_syncthing ([Ludus](https://ludus.cloud))

An Ansible Role that installs [ADTimeline](https://splunkbase.splunk.com/app/4897) Splunk app in a [Splunk Docker Container](https://hub.docker.com/r/splunk/splunk) and to sync the automatic ingestion folder aditonally [Syncthing](https://hub.docker.com/r/linuxserver/syncthing) is added.

It is used for personal testing and learning ADTimeline in a Lab.


> [!WARNING]
> Permissions are set in syncthing for the user debian with id 1000:1000 
> The webgui is at the moment not setup with authentication you have to set it up yourself.


> [!NOTE]
> You can put the ADTimeline files in /opt/adtimeline/adtimeline_input and skip the whole syncthing part.
> Default Splunk Webgui credentials are admin:forensics

You have to setup syncthing to sync the files into the  folder `/opt/adtimeline/adtimeline_input`. 

For how to get the ADTimeline files to ingest lookup the [ADTimeline Repo.](https://github.com/ANSSI-FR/ADTimeline?tab=readme-ov-file#files)

- timeline_%DOMAINFQDN%.csv: The timeline generated with the AD replication metadata of objects retrieved.
- logfile_%DOMAINFQDN%.log: Script log file. You will also find various information on the domain. (This file is not imported.)
- ADobjects_%DOMAINFQDN%.xml: Objects of interest retrieved via LDAP.
- gcADobjects_%DOMAINFQDN%.xml: Objects of interest retrieved via the Global Catalog.

More Info:

- [ADTimeline - Threathunting with Active Directory Data](https://www.youtube.com/watch?v=N7tnKuXbpiQ)
- [Hunting with Active Directory Replication Metadata](https://posts.specterops.io/hunting-with-active-directory-replication-metadata-1dab2f681b19)
- [Active Directory replication Metadata - Infosec Notes]( https://notes.qazeer.io/dfir/windows/ttps_analysis/activedirectory_replication_metadata)


## Requirements

You have to setup `geerlingguy.docker`
Check the Ludus range Config Example below.

## Role Variables

Available variables are listed below, along with default values (see `defaults/main.yml`):

~~~yaml
# Syncthing conf
ludus_adtimeline_sync_puid: 1000
ludus_adtimeline_sync_pgid: 1000
ludus_adtimeline_sync_tz: "Etc/UTC"
ludus_adtimeline_sync_gui_port: 8384
ludus_adtimeline_sync_port_tcp: 22000
ludus_adtimeline_sync_port_udp: 22000
ludus_adtimeline_sync_discovery_port: 21027

# Splunk ports
ludus_adtimeline_splunk_web_port: 8000

# .env values (also exposed to Splunk in compose)
ludus_adtimeline_splunk_password: "forensics"  # override in inventory/group_vars
~~~

## Dependencies

Galaxy collection:
- Community.docker

## Example Playbook

```yaml
- hosts: adtimelinehost
  roles:
    - mojeda101.ludus_adtimeline_syncthing
  vars:
    ludus_adtimeline_sync_puid: 1000
    ludus_adtimeline_sync_pgid: 1000
    ludus_adtimeline_sync_tz: "UTC"
    ludus_adtimeline_sync_gui_port: 8384
    ludus_adtimeline_sync_port_tcp: 22000
    ludus_adtimeline_sync_port_udp: 22000
    ludus_adtimeline_sync_discovery_port: 21027

# Splunk ports
    ludus_adtimeline_splunk_web_port: 8000

# .env values (also exposed to Splunk in compose)
    ludus_adtimeline_splunk_password: "forensics"  # override in inventory/group_vars
```

## Example Ludus Range Config

~~~yaml
ludus:
  - vm_name: "{{ range_id }}-docker-host"
    hostname: "{{ range_id }}-docker"
    template: debian-12-x64-server-template
    vlan: 10
    ip_last_octet: 11
    ram_gb: 8
    cpus: 4
    linux: true
    roles:                  # This key is an array of user-defined roles that will be installed on this VM. Roles must exist on the Ludus server and can be installed with `ludus ansible role add`
      - geerlingguy.docker
      - mojeda101.ludus_adtimeline_syncthing
    role_vars:              # This key contains `key: value` pairs of variables that are passed to ALL user-defined roles.
      docker_edition: ce    # Arbitrary variables for user-defined roles. Do *not* use hyphens to prefix these variables, the role_vars key *must* be a dictionary!
      docker_users:         # You can use lists or dicts here
        - debian
~~~


## License

[//]: # (If you change the License type, be sure to change the actual LICENSE file as well)
GPLv3

## Author Information

This role was created by [mojeda101](https://github.com/mojeda101), for [Ludus](https://ludus.cloud/).
