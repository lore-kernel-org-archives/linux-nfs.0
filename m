Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797116400;
	b=PouSsLNCiy7NSTpssmm23nrX6AXRBp2UnijWM/KYytVuAkzzDnaR2hkoCcLP1DJzvtnx
	 NKvuyAgiIHiBSTf5RYiVwng9LqBrNglL/Sze2c2/Cwj+0K01VT04ZlHy8lVGI0Nch3yuS
	 hx2hlAo84vW/YIdcPBJO9VXmLJoslqYQqN0q7C4VkHpBjRIB856/OMDZavL6r9b4zXpCm
	 RQLxpzK1NWNq2XfRcrrsaVvaWSLUl0lIUn3JiS6wmxEYcOmEsOjilIE4XBnH3kgkTOcjT
	 zhAYdUJCgP7zhZhSU2Y4HSDFXdgxu35meV2YTcjf5bKhAvopcX4oomz6/xJL5wrRTbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116400;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kJvL+leUakN7VPbLWIOV+FQJEWQ9zwZfJo3KOQ8Gn9I=;
	b=xnni2L972O+dMYBpiLZ6j50qGLLF9suV9wF9EcSOmIVTf10dvEq3mzoIJFsbI5kCilnO
	 Vl3hBkjNyJReeqcQDi/SRaECsypdvDl58Ucsn6zrwxB5gXznDOf2BrmX4xkeG+66CGtOv
	 SlulzhHTuan8OLqBt9P/orwyEEvN3QiqXl7M0JVYj9MZGnqpHSuUYnulAP3HyePTHnRNn
	 TJxUVT1f4xH59gpqYQnrzLovS1NEMNbVAQqg8Zhd8acA01pK9wFER6cZhzP8AbK0POwj7
	 NihZdJ8YBII3tUxldToopD99BJi+fLep4lEngMwaGn6K9+R9rHDl0tK6rL3xPcM6Dog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVhgukc+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3D377606A31A;
	Sat, 12 Dec 2026 23:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVhgukc+
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2CC911F00936;
	Sat, 12 Dec 2026 22:59:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797116399;
	bh=kJvL+leUakN7VPbLWIOV+FQJEWQ9zwZfJo3KOQ8Gn9I=;
	h=From:To:Cc:Subject:Date;
	b=cVhgukc+hL3ARvUPMlJvH9QfphqZ9Nv8nnD6wUE3OcFSe/TQRr3gMmSdF+OpT8XMe
	 hj5lSgqmBuh747zaOc8/U4Z5X4WZ/QE+SlR1Ax5sGnkP3GcBQBm2GuaXHOxajMMZN3
	 IDY5T7JdjMr0rdEIQbIYXKB759/GRy8B/2H1GKPoFb76SaaHRppTycPitbDfAzN6rF
	 CfXZ4uGkXXGZzslDehBZdxOXNe3vQ/iBvWlctLmvi6TyGDhJ6dfaaY9HGIAtGBcM+O
	 P1MgS4lVykeLOPrscFgfhaaD7gAA8eNwnt83j4Vir8bHGyI3xi92oIZ90ChWlNSd8q
	 pKsKhWQe1RFOQ==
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
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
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
Subject: [PATCH v8 00/14] KEYS: Drop key_type_dead
Date: Sun, 13 Dec 2026 00:56:38 +0200
Message-ID: <20261212225653.4053928-1-jarkko@kernel.org>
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

When an LKM unregisters a key type, the garbage collector makes multiple
passes over the serial tree for collecting live keys of that type, changes
their type to key_type_dead and destroy the payloads.

Let  keys and keyring restrictions pin the module that provides their key
type until the garbage collector releases them. This removes the need for
key_type_dead and its multi-pass teardown. The user-visible change is that
rmmod fails while keys or restrictions still pin to the module.

Subsystems caching their keys need to release them before module unload.
For keys that can outlive their users, move the key type into a disjoint
LKM so that the keys do not pin the client module. Reviews of the
individual subsystem changes would be particularly helpful.

CHANGES
=======

v8:
- Update after v7.5 keys PR, which replaced assoc_array with rhashtable.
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
Cc: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Keith Busch <kbusch@kernel.org>
Cc: Marc Dionne <marc.dionne@auristor.com>
Cc: "Marek Behún" <kabel@kernel.org>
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
 arch/s390/kernel/cert_store.c               | 178 ++++-----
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
 security/keys/key.c                         | 237 +++++------
 security/keys/keyring.c                     |  90 ++---
 security/keys/permission.c                  |   7 +-
 security/keys/proc.c                        |   2 +-
 security/keys/trusted-keys/trusted_tee.c    |  16 +-
 42 files changed, 1255 insertions(+), 1021 deletions(-)
 create mode 100644 drivers/nvme/common/psk_key.c


base-commit: 0caf783ff13f7742f816097f9beab830026a5983
--
2.47.3

