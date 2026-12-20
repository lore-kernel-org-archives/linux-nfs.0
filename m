Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796997;
	b=h5ttNbK3zp48xUd+eFcz/Acb4WdUBocDWLnJXRboXYHeY7ckDnZlAx7F5Un/jmhYW6br
	 61HQrvbTQZfEJ4L7RnGQDBQgEJGvvPNZMgQbT/BCytf+GUJMToprIPk2MZcZqBPbWWGqj
	 YbWSOuD8cK3n2e9z+xmd1wPpeZWPQ3vnTAM4fraNzyz32nIy4qyqznKrv5JMc7rD1uKoM
	 ar0R66SUcWtdgP22TgSLqJySGpMqeIa0PBnjNpZiGoLE6Z2dP4Bk/+OsDdVaDoWfzKLZ2
	 zJCx4TNHMhuDTPpKnbMX8t1yx4AM7dUqODrddWo58PakEZNEg3yazlnm4XigM5IwrAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3IhQvOuXYiBQjYIm8ObRiY3RwgHh/nY9qEaOZj8Zq3E=;
	b=tChdEs0XfMVkfah8DM527Gqcx25M83SkRGnq1JT91/Z/M5IKWPBUWG6h+1bTiy/uag39
	 55M0fy9ZnSUj7tSHY/3ZGUeakghap2MRGTftGeGQD3IyI9Su70NoJIfqLI7MGU4slYeWG
	 huhNpG0BgRK9kQublhq5GxTeZ5B4QJE0affyuP2je+u+SCv2oGSaa7VAvEHVxTGjoEDTG
	 YC1wXbzFId0pLeLdgA4yqvUWXarMiSA2MHHXzYrCA6ouJrWXZp67vQx6TwOPXZmQMtZpz
	 b2WK6M4MtwwHnhxXw+OaBVJfnTyoB8LdpBrQVt7QqAjU92ALU/uyfVjkssihsPyahVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbvZBpXB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1E080606A333;
	Sun, 20 Dec 2026 20:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbvZBpXB
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 184D21F000DA;
	Sun, 20 Dec 2026 20:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797796996;
	bh=3IhQvOuXYiBQjYIm8ObRiY3RwgHh/nY9qEaOZj8Zq3E=;
	h=From:To:Cc:Subject:Date;
	b=KbvZBpXB9AK6HDgXikBN525pSnUA9gK+dAZ0FB/7GTbfIi8dObSef67+VigJCQxGi
	 sWxkEUb/JHsB20xv1+pIBAqINlKwrLTr7i7Sf8RRFDrao8bTAcmzh6Lf5KJSC0kN/0
	 fPeqd0MllF+1UNruf4oiNZF8SJ8620S07Jw+uOlxTDb/LmIYxgbJRF1P/b0UiQlOkJ
	 8SHfc4Xs6EF+SGU27XlPLp7BcqcAFc7lAdpeibmzKezTQNG87YP+gm0MxoHSljJzZ4
	 tEk4Juitpa5/tI3ciFwcNyCjbhzi7aCAI5R7PV18IJnX1XPbEg2RAO9UrAbCOgf7+m
	 XvVYZmo1WptGQ==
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
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Christoph Hellwig <hch@lst.de>,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jens Axboe <axboe@kernel.dk>,
	Jonathan Corbet <corbet@lwn.net>,
	Keith Busch <kbusch@kernel.org>,
	Marc Dionne <marc.dionne@auristor.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Sagi Grimberg <sagi@grimberg.me>,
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
Subject: [PATCH v9 00/15] KEYS: Drop key_type_dead
Date: Sun, 20 Dec 2026 22:02:53 +0200
Message-ID: <20261220200308.2963925-1-jarkko@kernel.org>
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

When a module unregisters a key type, the garbage collector makes several
passes over the serial tree to find live keys of that type, change their
type to key_type_dead and destroy their payloads.

Let keys and keyring restrictions pin the module that provides their key
type. This removes the need for key_type_dead. While a key or restriction
pins the module, rmmod fails.

Release cached keys before module unload. Where keys can outlive their
users, move the key type into a separate module so that the keys do not
pin the client module.

CHANGES
=======

v9:
- Hopefully this is a better success than v8, and this would become
  ready for v7.6 review pipeline.
- Split the quota fix out of the s390 patch and moved both fixes to the
  start of the series. The quota update now holds a keyring reference
  to prevent a double refund.
- Avoided queueing another GC pass when one is already pending.
- Changed key_gc_flush() to accept multiple key types and serialize
  flushes per type. It now reaps keyrings first and waits for index
  cleanup.
- Limited last-user cache clearing to unloadable NFSv4 and SMB modules
  and moved GC flushes outside the cache and session mutexes.
- Distinguished -EPERM from an uninitialized s390 certificate store.
- Detached the device from Turris signing keys on unbind.
- Added cleanup of the trusted key type on TEE driver registration
  failure.
- Hid key types from lookup until module initialization completes.
- Flushed pending keys in unregister_key_type().
- Reserved the former 'D' column in /proc/keys.

v8:
- Updated the series for the switch from assoc_array to rhashtable.
- Rebased on next-20261210.
- Updated the keygcbench results.
- Checked KEY_FLAG_USER_ALIVE before reading keyring restrictions in
  key_gc_flush() to avoid racing with restriction changes (Guicai Ma).
- Protected the restriction reference drop on keyring allocation failure
  with RCU. In unregister_key_type(), wait for outstanding RCU readers
  before warning about a nonzero key count (Guicai Ma).
- Unlinked the s390 cert_store keyring from its parent before invalidating
  it so that GC cannot remove the link first (Anastasia Eskova).
- Refunded link quota in keyring_gc() when removing invalidated keys
  (Anastasia Eskova). After 50 invalidations, an empty keyring no longer
  accounts for an extra 200 bytes.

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
- Moved TEE session lifetime synchronization before suppression of the
  sysfs bind attributes.
- Released conn->key in rxrpc_process_event() on failure of
  init_connection_security().
- Updated Documentation/networking/rxrpc.rst to reference
  net/rxrpc/security.c instead of net/rxrpc/server_key.c.
- Stored the delay-adjusted reap timestamp in gc->end in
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
- Adapted the client subsystems to module pinning.

VERSIONS
========

- v8:
  https://lore.kernel.org/keyrings/20261212225653.4053928-1-jarkko@kernel.org/
- v7:
  https://lore.kernel.org/keyrings/20261129170543.2915157-1-jarkko@kernel.org/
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
Cc: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Anna Schumaker <anna@kernel.org>
Cc: Benjamin Coddington <bcodding@hammerspace.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Christoph Hellwig <hch@lst.de>
Cc: David Howells <dhowells@redhat.com>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: James Morris <jmorris@namei.org>
Cc: Jens Axboe <axboe@kernel.dk>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Keith Busch <kbusch@kernel.org>
Cc: Marc Dionne <marc.dionne@auristor.com>
Cc: Mimi Zohar <zohar@linux.ibm.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Sagi Grimberg <sagi@grimberg.me>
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

Jarkko Sakkinen (15):
  KEYS: Refund quota for links removed by keyring_gc()
  rxrpc: Release conn->key when init_connection_security() fails
  KEYS: Move key garbage collection to a dedicated workqueue
  KEYS: key_garbage_collector(): process in chunks
  KEYS: Add key_gc_flush() for draining RCU callbacks
  dns_resolver: Move the key type into a separate module
  NFSv4: Clear idmap keyring cache when the last client unloads
  smb: client: Clear idmap/SPNEGO caches when the last session is
    unloaded
  s390/cert_store: Start tracking subsystem keys
  rxrpc: Move key types to their own module
  nvme-keyring: Move the PSK key type into a separate module
  platform/cznic: turris-signing-key: Flush key GC on key release
  KEYS: trusted: Unregister key type on module exit in TEE backend
  KEYS: Pin the backing kernel module for a key type
  KEYS: Remove key_type_dead

 Documentation/networking/dns_resolver.rst   |   8 +-
 Documentation/networking/rxrpc.rst          |   2 +-
 Documentation/security/keys/core.rst        |  36 +-
 arch/s390/kernel/cert_store.c               | 190 ++++-----
 drivers/nvme/common/Kconfig                 |   9 +-
 drivers/nvme/common/Makefile                |   2 +
 drivers/nvme/common/keyring.c               |  63 +--
 drivers/nvme/common/psk_key.c               |  74 ++++
 drivers/platform/cznic/turris-signing-key.c |  24 +-
 fs/nfs/nfs4idmap.c                          |  49 +++
 fs/smb/client/cifs_spnego.c                 |   7 +
 fs/smb/client/cifsacl.c                     |   7 +
 fs/smb/client/cifsfs.c                      |   4 +
 fs/smb/client/cifsproto.h                   |  10 +
 fs/smb/client/misc.c                        |  45 +-
 include/linux/key-type.h                    |  12 +-
 include/linux/key.h                         |   7 +-
 include/linux/nvme-keyring.h                |   4 +
 net/Makefile                                |   4 +-
 net/dns_resolver/Kconfig                    |  15 +
 net/dns_resolver/Makefile                   |   4 +-
 net/dns_resolver/dns_key.c                  |  65 +--
 net/dns_resolver/dns_query.c                |  64 +++
 net/dns_resolver/internal.h                 |   7 -
 net/rxrpc/Kconfig                           |  20 +
 net/rxrpc/Makefile                          |   7 +-
 net/rxrpc/af_rxrpc.c                        |  19 +-
 net/rxrpc/ar-internal.h                     |  53 ++-
 net/rxrpc/conn_event.c                      |   7 +-
 net/rxrpc/key.c                             | 128 ++----
 net/rxrpc/proc.c                            |   6 +-
 net/rxrpc/rxgk.c                            |  69 +---
 net/rxrpc/rxkad.c                           |  47 ---
 net/rxrpc/security.c                        | 185 +++++++++
 net/rxrpc/server_key.c                      | 260 +++++++-----
 security/keys/gc.c                          | 428 +++++++++++---------
 security/keys/internal.h                    |  22 +-
 security/keys/key.c                         | 241 +++++------
 security/keys/keyring.c                     |  95 ++---
 security/keys/permission.c                  |   7 +-
 security/keys/proc.c                        |   2 +-
 security/keys/trusted-keys/trusted_tee.c    |  30 +-
 42 files changed, 1303 insertions(+), 1035 deletions(-)
 create mode 100644 drivers/nvme/common/psk_key.c


base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
--
2.47.3

