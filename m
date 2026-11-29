Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795971950;
	b=WHCUY6ElGTrpWssnh9mHEiDaSL0DhenviwsLtgGdlM3rRwEz4TCA51n3BUyWw7rDz3vw
	 tY2TcrAqdm5TPef0SwZwQEhZ2DX6LIQkVUI+b9RhFPzeZevM2RqPsI7pjeNDdS2+AhsMX
	 wntichWa7ZaEJpsgP7zGKDCy8ortCvmix3D6UKx5KibgOuvdC5ucbwBMx9a0nFZvnE/11
	 5J2Mtim6y5Ay9UcNilJ642ADJGRdkOI/MIpePZjqKnAcRYROlTqlp65hKJBZehOvNY0cC
	 hYrWaBFJfUPevY3t6SAI0YcEWJFKjVGuEkJGgaAeUp4CyDqmzQ8QROLgVQRgB60Vxhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795971950;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KarSrHm+D+fqF95oR5zPKoasZpwoYbaOiWycR6hL01Q=;
	b=XXXqGbZ2I+TLGuZEWf+o0OkP+l4itS0u+UggHzlqJO0JtZRKAY5cjTTfQ0WSUlv6FqXm
	 9bXi8N4wyVfmwpjccKfgLdPFqlxG95nGjkfhHB3OqS2UioZEsA91eRmTMlCA+/90Pr+SV
	 EAqd8tfSlXZw/581Q9nz5DaCgjc01xMRWZzKSXrNb14ERZMi2XO6KSrsxO3btTQhrTcQd
	 CR8+piMOX4g9ThWKRiA/lFEDu4ju8A3SH4Sh+2jI3Tg/fALlNr77i1TW+qnKGNBIU4Syn
	 r2POmhdnyw9I+eV1bM62xrz4M2M7HaEwzJ5zS4L6LS95f8eL1yyRUl2nNIyLrGvd93g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HofmM1Hb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4F0C6606A31C;
	Sun, 29 Nov 2026 17:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HofmM1Hb
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 386DF1F000C1;
	Sun, 29 Nov 2026 17:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795971949;
	bh=KarSrHm+D+fqF95oR5zPKoasZpwoYbaOiWycR6hL01Q=;
	h=From:To:Cc:Subject:Date;
	b=HofmM1HbwuppMv6DqqnqKfhqokucuR/Yy5YJplfYv78TgY0ARokk85vssUd77Ne7M
	 IV0YbQscc91O0cN9YY4WGI7NaCYAgqADTR4FDAa58gQJUea2wDciBL2f1dMyroJCiS
	 lIymXVJ8iDGJEea2ynNr9bgv/PxKcBRjfuI4MC+CXPZ1fKSAb8rTiHRpz4k+BUQ9A6
	 LHEeOgxLq+FpFYNra7ocGK02M2KKT+72ttfBYWoVeNsvITdNnV7BDtvjCWzaaEBf1c
	 lL0cQP8Uj3IxxzotCSnEafRcYtfpyIDJivauBj+b1yrJOfxfJByowHq+hfH9z7CLJ+
	 DjpkXwHqLL7YQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-afs@lists.infradead.org,
	linux-cifs@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-s390@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	netdev@vger.kernel.org,
	samba-technical@lists.samba.org,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Anna Schumaker <anna@kernel.org>,
	Bharath SM <bharathsm@microsoft.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Marc Dionne <marc.dionne@auristor.com>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Simon Horman <horms@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Sven Schnelle <svens@linux.ibm.com>,
	Tom Talpey <tom@talpey.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH v7 00/14] KEYS: Drop key_type_dead
Date: Sun, 29 Nov 2026 19:05:29 +0200
Message-ID: <20261129170543.2915157-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This installation of the series is mainly published due the improved
draining code that filters according to the key type. Teardown is further
softened by a dedicated fail-tolerant WQ and chunked reading.  There is no
rush to merge this but getting the influenced subsystems to review their
part would be important and valuable so that we can start planning
scheduling with likely earliest ETA of v7.6.

Replace key_type_dead retyping in unregister_key_type() with module
reference pinning on struct key_type so live keys and keyring restrictions
keep their backing module loaded until key_gc_unused_keys() completes, and
drop key_type_dead along with its multi-pass garbage collection machinery.
This has a user-space visible effect: rmmod returns -EBUSY while keys or
keyring restrictions still reference the module.

CHANGES
=======

v7:
- Renamed the patch set to "keys: Drop key_type_dead".
- Dropped the three KEYS: trusted TEE fixes merged in v7.4-rc5.
- Reordered the dedicated key_gc workqueue (now WQ_PERCPU without
  WQ_MEM_RECLAIM) and chunked key_garbage_collector() patches to the
  front of the series.
- Filtered key_gc_flush() by struct key_type (including keyring
  restrictions) and serialized flushes in a single bounded pass.
- Deferred NFSv4 and SMB client last-user cache clearing to work items so
  client and noreclaim demux paths do not block on synchronize_rcu().
- Split nvme_tls_psk_key_type into nvme-psk-key.ko, flushed key GC on
  turris-signing-key release, and moved TEE key-type unregistration to
  trusted_tee_exit().
- Hardened rxrpc, s390/cert_store, and KEYS core module reference release
  and dead-keytype cleanup based on pre-review findings.

v6:
- Split "KEYS: trusted: TEE: Synchronize session lifetime" into two
  patches:
  1. "KEYS: trusted: Update static calls before init"
  2. "KEYS: trusted: TEE: Synchronize session lifetime"
  No actual code changes.

v5:
- Another round of fixes resolving Sashiko remarks.
- Reordered TEE session lifetime synchronization patch before suppressing
  sysfs bind attributes.
- Release conn->key in rxrpc_process_event() on init_connection_security()
  failure
- Update Documentation/networking/rxrpc.rst to reference
  net/rxrpc/security.c instead of net/rxrpc/server_key.c.
- Store the delay-adjusted reap timestamp in gc->end in
  key_garbage_collector() instead of recording unadjusted key->expiry and
  adding key_gc_delay a second time.

v4:
- Replaced WARN_ON() around fallible keyring_clear() in CIFS idmap and
  SPNEGO cache-clearing helpers with pr_warn_ratelimited().
- Moved key garbage collection from the shared events workqueue onto a
  dedicated WQ_MEM_RECLAIM | WQ_PERCPU workqueue (key_gc), allocated in
  key_init(), so WQ_MEM_RECLAIM workers (nfsiod/cifsiod) and reclaim paths
  can flush key GC safely.

v3:
- Split dns_resolver and rxrpc key types into dedicated provider modules
  (dns_resolver_key.ko and rxrpc_keys.ko) instead of client refcounting,
  so cached or retained keys do not pin dns_resolver.ko or rxrpc.ko.
- Dropped the standalone nvme-keyring fix as it was picked up by the
  subsystem maintainers.
- Hardened key_gc_flush() to serialize against chunked key_gc_work
  continuations, and fixed a restriction module reference leak on failed
  keyring instantiation.

v2:
- Used v1 as a test probe for Sashiko to detect the corner cases instead
  of trying to resolve even the known ones beforehand.
- Converted the client subsystems to be compatible with the module
  pinning semantics.

VERSIONS
========

- v6:
  https://lore.kernel.org/keyrings/20261112040242.247168-1-jarkko@kernel.org/
- v5:
  https://lore.kernel.org/keyrings/20261108222719.304712-1-jarkko@kernel.org/#t
- v4:
  https://lore.kernel.org/keyrings/20261107131512.3603168-1-jarkko@kernel.org/
- v3:
  https://lore.kernel.org/keyrings/20261105005311.804098-1-jarkko@kernel.org/
- v2:
  https://lore.kernel.org/linux-integrity/20261103030226.2685251-1-jarkko@kernel.org/

Cc: keyrings@vger.kernel.org
Cc: linux-afs@lists.infradead.org
Cc: linux-cifs@vger.kernel.org
Cc: linux-doc@vger.kernel.org
Cc: linux-integrity@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-nfs@vger.kernel.org
Cc: linux-s390@vger.kernel.org
Cc: linux-security-module@vger.kernel.org
Cc: netdev@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Anna Schumaker <anna@kernel.org>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: David Howells <dhowells@redhat.com>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: James Morris <jmorris@namei.org>
Cc: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Marc Dionne <marc.dionne@auristor.com>
Cc: "Marek Behún" <kabel@kernel.org>
Cc: Mimi Zohar <zohar@linux.ibm.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Simon Horman <horms@kernel.org>
Cc: Sumit Garg <sumit.garg@kernel.org>
Cc: Sven Schnelle <svens@linux.ibm.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Trond Myklebust <trondmy@kernel.org>
Cc: Vasily Gorbik <gor@linux.ibm.com>
Cc: Willem de Bruijn <willemb@google.com>

Jarkko Sakkinen (14):
  KEYS: Move key garbage collection to a dedicated workqueue
  KEYS: key_garbage_collector(): process in chunks
  KEYS: Add key_gc_flush() for draining RCU callbacks
  dns_resolver: Move the key type into a separate module
  NFSv4: Clear idmap keyring cache when the last client unloads
  smb: client: Clear idmap/SPNEGO caches when the last session is
    unloaded
  s390/cert_store: Start tracking subsystem keys
  rxrpc: Release conn->key when init_connection_security() fails
  rxrpc: Move key types to their own module
  nvme-keyring: Move the PSK key type into a separate module
  platform/cznic: turris-signing-key: Flush key GC on key release
  KEYS: trusted: Unregister key type on module exit in TEE backend
  KEYS: Pin the backing kernel module for a key type
  KEYS: Remove key_type_dead

 Documentation/networking/dns_resolver.rst   |   8 +-
 Documentation/networking/rxrpc.rst          |   2 +-
 Documentation/security/keys/core.rst        |  29 +-
 arch/s390/kernel/cert_store.c               | 175 ++++----
 drivers/nvme/common/Kconfig                 |   9 +-
 drivers/nvme/common/Makefile                |   2 +
 drivers/nvme/common/keyring.c               |  68 +---
 drivers/nvme/common/psk_key.c               |  74 ++++
 drivers/platform/cznic/turris-signing-key.c |  15 +-
 fs/nfs/nfs4idmap.c                          |  40 ++
 fs/smb/client/cifs_spnego.c                 |  14 +
 fs/smb/client/cifsacl.c                     |  14 +
 fs/smb/client/cifsfs.c                      |   4 +
 fs/smb/client/cifsproto.h                   |   9 +
 fs/smb/client/misc.c                        |  39 +-
 include/linux/key-type.h                    |   8 +-
 include/linux/key.h                         |   7 +-
 include/linux/nvme-keyring.h                |   4 +
 net/Makefile                                |   4 +-
 net/dns_resolver/Kconfig                    |  15 +
 net/dns_resolver/Makefile                   |   4 +-
 net/dns_resolver/dns_key.c                  |  65 +--
 net/dns_resolver/dns_query.c                |  70 ++++
 net/dns_resolver/internal.h                 |   7 -
 net/rxrpc/Kconfig                           |  20 +
 net/rxrpc/Makefile                          |   7 +-
 net/rxrpc/af_rxrpc.c                        |  21 +-
 net/rxrpc/ar-internal.h                     |  53 ++-
 net/rxrpc/conn_event.c                      |   7 +-
 net/rxrpc/key.c                             | 128 +++---
 net/rxrpc/proc.c                            |   6 +-
 net/rxrpc/rxgk.c                            |  69 +---
 net/rxrpc/rxkad.c                           |  47 ---
 net/rxrpc/security.c                        | 185 +++++++++
 net/rxrpc/server_key.c                      | 260 +++++++-----
 security/keys/gc.c                          | 418 +++++++++++---------
 security/keys/internal.h                    |  14 +-
 security/keys/key.c                         | 233 +++++------
 security/keys/keyring.c                     |  87 ++--
 security/keys/permission.c                  |   7 +-
 security/keys/proc.c                        |   2 +-
 security/keys/trusted-keys/trusted_tee.c    |  16 +-
 42 files changed, 1245 insertions(+), 1021 deletions(-)
 create mode 100644 drivers/nvme/common/psk_key.c


base-commit: 822ba3a89c7896b26e4beb70e2ebffb881924dfe
prerequisite-patch-id: 6b9f0c26cb5c2290d5a2a78c18ccf225b09a6bbb
prerequisite-patch-id: 0f71199bbbbaf9fe1fa82afb1926b452c493532e
prerequisite-patch-id: 97be79eb77addef7282d5cb9966c4208cf0e965e
prerequisite-patch-id: 4517a290b914c1a79717aece49041479eca4b399
prerequisite-patch-id: 0b49963321abe30437c8e82ffd64fa235c9746bd
--
2.47.3

