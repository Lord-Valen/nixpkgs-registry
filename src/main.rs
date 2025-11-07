// SPDX-FileCopyrightText: 2025 Lord Valen
//
// SPDX-License-Identifier: MIT

use anyhow::{Context, Error, Result, bail};
use aws_config::{BehaviorVersion, meta::region::RegionProviderChain};
use aws_sdk_s3 as s3;
use serde::Serialize;
use std::collections::BTreeMap;

#[derive(Serialize)]
struct Registry {
    #[serde(flatten)]
    entries: RegistryEntries,
}

type RegistryEntries = BTreeMap<String, RegistryEntryData>;

#[derive(Serialize)]
struct RegistryEntryData {
    to: BTreeMap<String, String>,
}

#[tokio::main]
async fn main() -> Result<(), Error> {
    let region_provider = RegionProviderChain::default_provider().or_else("us-east-1");
    let config = aws_config::defaults(BehaviorVersion::latest())
        .region(region_provider)
        .no_credentials()
        .load()
        .await;
    let client = s3::Client::new(&config);

    let mut channels = Vec::new();
    let mut continuation_token: Option<String> = None;

    loop {
        let resp = client
            .list_objects_v2()
            .bucket("nix-channels")
            .delimiter("/")
            .set_continuation_token(continuation_token.clone())
            .send()
            .await
            .context("Failed to fetch from s3")?;

        if let Some(prefixes) = resp.common_prefixes {
            for common_prefix in prefixes {
                if let Some(prefix) = common_prefix.prefix {
                    let channel = prefix.trim_end_matches('/').to_string();
                    if channel.starts_with("nixos-") || channel.starts_with("nixpkgs-") {
                        channels.push(channel);
                    }
                }
            }
        }

        continuation_token = resp.next_continuation_token;
        if continuation_token.is_none() {
            break;
        }
    }

    if channels.is_empty() {
        bail!("No channels found in S3 bucket");
    };

    let mut entries = BTreeMap::new();
    for channel in channels {
        let mut to = BTreeMap::new();
        to.insert("type".to_string(), "tarball".to_string());
        to.insert(
            "url".to_string(),
            format!("https://channels.nixos.org/{}/nixexprs.tar.xz", channel),
        );

        entries.insert(
            channel.replace(".", "_").to_string(),
            RegistryEntryData { to },
        );
    }

    let registry = Registry { entries };
    let json = serde_json::to_string_pretty(&registry)?;

    let registry_file: String =
        std::env::var("REGISTRY_FILE").unwrap_or("modules/registry/registry.json".to_string());

    std::fs::write(&registry_file, json).context("Failed to write registry file")
}
