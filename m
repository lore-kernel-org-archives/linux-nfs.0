Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039855;
	b=2EDaXC8QBsK/QMKAZeRxXDIMaHHCH2nCkUjhkN3gVOmcc83S+9UAGfvhnpexm0g8p+tM
	 q1EVHB7WMbsUp+EmKQUXQgGfzUlBggNsEg5VclaATgKnTasGAUG4gdgB1gPTapnFBpovY
	 sWb8HA9EwmpRxb6udBjCKGAQCZyuY+zXNg37tvh0/4MZMOLiBQrTH0Vuox9KTagbLylKJ
	 wLXAQcikjdkV5hIvqsfbO3Ff6HOAgKNhy3Pwnl29TF/480VMKsyj0SsYBlFQwo83VvyuU
	 lyS0Hp8EFQLkAs92oFuK1umjXrAO9Oa9hdzjabgjt91hD7N2Ifo+dblu7FyxIrYbjeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GjleTMdqUwbrhba6dkydeKoxDm7RnIV73wCbuwkaSYY=;
	b=O9uSYRD9RSbs4QiC1euJKucN7AOkwJdn4ooZ/mlIg2F/GbF0J/FF/0VJSsDu8HpUgH4K
	 reubap8yUjvSFuGzyFqnUOfzC8oJURGghAwdg9bS6D7STqWdRUr9J4Z54iUfnk+iXUf9q
	 4McAvVrVQQ9/E6IuCxy3WsbI1Ne2IBnN3a4idsY7brlrTolJU4/EMR2spk6EOBB4ZXOu6
	 DThcZrbDQeijc85hQiJU9Ksfn36G7v9JCe1JzKLsjGsE5XfiDp9fAAlLN7lUBZhx4y+Cs
	 A9JvUb/ojlcScrmt0t/O49JrBDdbdu/IW0LIzB+1p0VWAwJs8uOnXJ0v0yfJ6Blm1Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLkLdRfv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEFE606A31F;
	Wed, 23 Dec 2026 15:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLkLdRfv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BA581F000D9;
	Wed, 23 Dec 2026 15:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039855;
	bh=GjleTMdqUwbrhba6dkydeKoxDm7RnIV73wCbuwkaSYY=;
	h=From:To:Cc:Subject:Date;
	b=eLkLdRfv/xTdamHrBZYpZk9R7Bay3PTRBw4VZXK+eunj0HbDmuQ1Yz2wKOGgzOahI
	 uEW/xd6zZPKy/6LfoCjTEa8NxOmfOiVc+1ANYscK8z1Bg8gynJsYPIX2eJ9Ljzd4SJ
	 f15En0aUvB3HtW42GfHJHWIEzhFKr8GNK8ULlusWABpY0ehzMWq0fdhmSmRsb+zQsj
	 adCuro60t78bK+nmbRd6WfSFlshtcADflso30i98pqSMi1IIKCf4bUIJ7I43Fm27CQ
	 ndyKZRIeI8ZWQTPmPjDsw9N/eCmEnGRamjIwgyZNAq3/6rMkFzyjPuiYdDPETaEUaG
	 k+j8n1xmy8GlQ==
From: Chuck Lever <cel@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Jeff Layton <jlayton@kernel.org>,
	<linux-nfs@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: [GIT PULL] NFSD changes for the v7.5 merge window
Date: Wed, 23 Dec 2026 10:30:46 -0500
Message-ID: <20261223153054.808122-1-cel@kernel.org>
X-Mailer: git-send-email 2.56.1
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

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  https://kernel.googlesource.com/pub/scm/linux/kernel/git/cel/linux tags/nfsd-7.5

for you to fetch changes up to fa995b8e0fb8eedc5c95a49fbd024055cdc2f404:

  SUNRPC: Receive UDP datagrams into rq_pages through a bvec iterator (2026-12-19 11:58:27 -0500)

----------------------------------------------------------------
NFSD 7.5 Release Notes

Jeff Layton contributed per-export I/O modes. One debugfs setting
used to choose buffered, dontcache, or direct I/O for every export on
the host. The new read_io= and write_io= export options choose a mode
for each export. A new export_stats counter reports the bytes each
export's READs pulled from storage, and new documentation explains
how to pick a mode from it.

Jeff also moved NFSD's control plane to a per-namespace mutex, so a
container starting NFSD no longer stalls administration in every
other network namespace. A new netlink filehandle-get operation
replaces /proc/fs/nfsd/filehandle for rpc.mountd. Legacy client
tracking is also now gone. The nfsdcltrack upcall and the
recoverydir backend have been removed. Move a server that still uses
either one to nfsdcld before installing this kernel.

NFSD's NFSv3 and NFS_ACL XDR encoders and decoders are now generated
by the xdrgen tool, from RPC language descriptions in the NFS RFCs.
The next step for this work is converting NFSv4 in the same way.

NFSv4 clientids, session IDs, and COPY_NOTIFY stateids are now
random rather than counted, and a LOCK or LOCKT denial no longer
discloses another client's clientid. NFSD now applies an export's
secure-port and security flavor policy when LOOKUP, RESTOREFH,
COPY, or CLONE enters that export, tightening a potential security
exploit.

The rest is an unusually large number of bug fixes and clean-ups.
Sincere thanks to all contributors, reviewers, testers, and bug
reporters who participated in the v7.5 NFSD development cycle.

----------------------------------------------------------------
Abhinandan Ekande (1):
      SUNRPC: in svcauth_gss_wrap_integ() resync rq_next_page after the GSS wrap

Benjamin Coddington (2):
      SUNRPC: wake a thread after re-queueing transports in svc_clean_up_xprts()
      lockd: make the nlm_file reference count atomic

Boyan Liu (1):
      nfsd: Fix out-of-bounds read in clientstr_hashval()

Cen Zhang (Microsoft) (1):
      sunrpc: reject AUTH_TLS on backchannel to prevent NULL-deref in svcauth_tls_accept

Chuck Lever (133):
      SUNRPC: fire svc_xprt_free tracepoint before dropping the netns
      SUNRPC: fire svc_defer_queue tracepoint before publishing the request
      svcrdma: fix a page leak in backchannel sends
      svcrdma: release a send context stranded by a partial post
      svcrdma: release a receive context stranded by a partial Read post
      NFSD: Don't start nfsd threads from a pool_threads write
      NFSD: read max_blksize under nfsd_mutex in write_maxblksize()
      nfs_common: Do not encode an ACL with fewer than three entries
      nfs_common: Do not stream-encode an ACL with fewer than three entries
      SUNRPC: offer RPC-with-TLS only on services that implement it
      nfsd: account for page_base when advancing rq_next_page
      nfsd: locate the READ sink page from the reply buffer
      nfsd: keep spliced pages below rq_next_page when a READ fails
      nfsd: remove unreachable cancel of the layout fence work
      sunrpc: preserve rq_daddrlen across request deferral
      sunrpc: assign RQ_LOCAL from the transport on every receive
      NFSD: Release the replay owner when an OPEN replay fails
      NFSD: Save the stateowner reply when a seqid-mutating operation fails
      NFSD: Report WND4_CANCELLED for an OPEN with WANT_CANCEL
      NFSD: Report the correct value in an OPEN response's ond_why field
      NFSD: Report WND4_CONTENTION for a recently recalled file
      NFSD: Report unsupported delegation upgrade and downgrade
      NFSD: Honor OPEN4_SHARE_ACCESS_WANT_READ_DELEG on a read-write OPEN
      NFSD: Take a file unhashed during construction back off the LRU
      NFSD: Report a first-batch readdir error in the reply status
      Documentation: Add the RPC language description of NFSv3
      NFSD: Add infrastructure for generating NFSv3 XDR encoders and decoders
      NFSD: Replace nfs3.h with nfs3xdr_gen.h
      NFSD: Replace the nfsd3_createres macro
      NFSD: Relocate the NFSv3 XDR storage union into nfs3proc.c
      NFSD: Use xdrgen XDR functions for the NFSv3 NULL procedure
      NFSD: Use xdrgen XDR functions for NFSv3 GETATTR procedure
      NFSD: Use xdrgen XDR functions for NFSv3 SETATTR procedure
      NFSD: Use xdrgen XDR functions for the NFSv3 LOOKUP procedure
      NFSD: Use xdrgen XDR functions for NFSv3 ACCESS procedure
      NFSD: Use xdrgen XDR functions for NFSv3 READLINK procedure
      NFSD: Use xdrgen XDR functions for NFSv3 READ procedure
      NFSD: Use xdrgen XDR functions for NFSv3 WRITE procedure
      NFSD: Use xdrgen XDR functions for NFSv3 CREATE procedure
      NFSD: Use xdrgen XDR functions for NFSv3 MKDIR procedure
      NFSD: Use xdrgen XDR functions for NFSv3 SYMLINK procedure
      NFSD: Use xdrgen XDR functions for NFSv3 MKNOD procedure
      NFSD: Use xdrgen XDR functions for the NFSv3 REMOVE procedure
      NFSD: Use xdrgen XDR functions for the NFSv3 RMDIR procedure
      NFSD: Use xdrgen XDR functions for the NFSv3 RENAME procedure
      NFSD: Use xdrgen XDR functions for the NFSv3 LINK procedure
      NFSD: Use xdrgen XDR functions for the NFSv3 FSSTAT procedure
      NFSD: Use xdrgen XDR functions for the NFSv3 FSINFO procedure
      NFSD: Use xdrgen XDR functions for the NFSv3 PATHCONF procedure
      NFSD: Use xdrgen XDR functions for the NFSv3 COMMIT procedure
      NFSD: Use xdrgen XDR functions for NFSv3 READDIR arguments
      NFSD: Use xdrgen XDR functions for NFSv3 READDIRPLUS arguments
      NFSD: Refactor NFSv3 directory cookie encoding
      NFSD: Refactor NFSv3 directory entry encoding
      NFSD: Split struct nfsd3_readdirres
      NFSD: Use xdrgen XDR functions for NFSv3 READDIR results
      NFSD: Use xdrgen XDR functions for NFSv3 READDIRPLUS results
      SUNRPC: Remove svc_fill_symlink_pathname()
      NFSD: Use direct I/O only for the last operation in a COMPOUND
      xdrgen: Reject out-of-range unsigned short values on decode
      xdrgen: Reject out-of-range short values on decode
      nfs_common: Export posix_acl_from_nfsacl for server ACL codecs
      NFSD: Remove the unused NFSACL_MAXWORDS macro
      NFSD: Move the definition of NFS_ACL_MAX_ENTRIES
      Documentation: Add the RPC language description of NFS_ACLv2
      NFSD: Add infrastructure for generating NFS_ACLv2 XDR encoders and decoders
      NFSD: Remove '#include "xdr3.h"' from nfs2acl.c
      NFSD: Remove '#include "xdr.h"' from nfs2acl.c
      NFSD: Switch to using the NFS_ACLv2 status codes
      NFSD: Use xdrgen XDR functions for the NFS-ACL v2 NULL procedure
      NFSD: Implement NFS-ACL v2 ACL encoding and decoding with xdrgen
      NFSD: Use xdrgen XDR functions for the NFS-ACL v2 GETACL procedure
      NFSD: Use xdrgen XDR functions for the NFS-ACL v2 SETACL procedure
      NFSD: Use xdrgen XDR functions for the NFS-ACL v2 GETATTR procedure
      NFSD: Use xdrgen XDR functions for the NFS-ACL v2 ACCESS procedure
      NFSD: Map every NFS_ACLv2 reply status into aclstat2
      SUNRPC: Fix use-after-free in svc_age_temp_xprts_now()
      xdrgen: Handle a union whose arms are all void
      xdrgen: Key the width tables by type name only
      xdrgen: Register optional-data names only for typedefs
      xdrgen: Take a union's numeric discriminant width from the declaration
      Documentation: Add the RPC language description of NFS_ACLv3
      NFSD: Add infrastructure for generating NFS_ACLv3 XDR encoders and decoders
      NFSD: Remove '#include "xdr3.h"' from nfs3acl.c
      NFSD: New NFS_ACLv3 status codes
      NFSD: Use xdrgen XDR functions for the NFS-ACL v3 NULL procedure
      NFSD: Implement NFS-ACL v3 ACL encoding and decoding with xdrgen
      NFSD: Use xdrgen XDR functions for the NFS-ACL v3 GETACL procedure
      NFSD: Use xdrgen XDR functions for the NFS-ACL v3 SETACL procedure
      NFSD: Map every NFS_ACLv3 reply status into aclstat3
      NFSD: Remove the hand-coded XDR helpers for the NFS_ACLv3 procedures
      NFS: Move NFSACL_MAXPAGES into fs/nfs/nfs3_fs.h
      NFSD: Share the attribute conversion helpers with the NFS_ACL procs
      nfs_common: Remove the unused NFS ACL stream codecs
      NFSD: Map NFS_ACLv2 entry IDs through the request's user namespace
      NFSD: Map NFS_ACLv3 entry IDs through the request's user namespace
      NFSD: Do not regrow a slot in the SEQUENCE that retired it
      NFSD: Defer the PUTFH export security flavor check
      NFSD: Drop the READ payload when the NFSv2 GETATTR fails
      NFSD: Pass the link text offset as the READLINK result payload
      NFSD: Check the Write chunk before inserting a spliced READ payload
      SUNRPC: Check the Write chunk before inserting an opaque payload
      NFSD: Return NFS4ERR_IO when a payload overflows the Write chunk
      NFSD: Place a word-unaligned direct READ's XDR pad in the tail
      SUNRPC: Account for page_base when encoding into the reply pages
      SUNRPC: Add KUnit tests for encoding after a nonzero page_base
      SUNRPC: Restore the auth slack before encoding the integrity MIC
      NFSD: Round the session's reply limit down to a word
      NFSD: Account for page_base in reply-space decisions
      NFSD: Allow a word-aligned direct READ in any COMPOUND position
      NFSD: Do not truncate an operation that reported an out-of-space error
      NFSD: Serialize forced client expiry with state shutdown
      NFSD: Check machine credentials before expiring a client in DESTROY_CLIENTID
      NFSD: Make nn->boot_time strictly increase across state starts
      NFSD: Give each client a display id independent of cl_id
      NFSD: Generate the clientid at random instead of from a counter
      NFSD: Stop disclosing the conflicting lock holder in a lock denial
      NFSD: Destroy the COPY_NOTIFY stateid IDR at netns teardown
      NFSD: Put a random word in each COPY_NOTIFY stateid
      NFSD: Fill the session ID's sequence and reserved words at random
      NFSD: Add KUnit tests for the random identifier generators
      NFSD: Refuse a direct READ whose aligned range exceeds the reply pages
      NFSD: Check the secure-port policy when entering an export
      NFSD: Do not validate the transport before a deferred flavor check
      NFSD: Defer the PUTFH secure-port check
      NFSD: Report WRONGSEC from PUTFH when OPEN uses the current filehandle
      NFSD: Apply the entered export's credentials after LOOKUP and RESTOREFH
      NFSD: Use each export's credentials for the COPY and CLONE stateids
      NFSD: Verify the target directory last in nfsd_link()
      SUNRPC: Add KUnit tests for xdr_buf_to_bvec()
      SUNRPC: Add svc_rqst_set_arg_len()
      SUNRPC: Move the receive bvec iterator setup out of svcsock
      SUNRPC: Receive UDP datagrams into rq_pages through a bvec iterator

Daejun Park (9):
      nfsd: do not return overlapping extents in a block layout
      nfsd: do not allocate blocks for an RW layout with a minlength of zero
      nfsd: fail a LAYOUTGET in progress when the layout lease is broken
      nfsd: answer NFS4ERR_DELAY instead of waiting for a layout recall
      nfsd: make the time limit of a layout recall work
      nfsd: run the fence script when a block layout lease break times out
      nfsd: end a layout recall once a lease break has fenced the client
      nfsd: keep polling a layout recall answered with NFS4ERR_OLD_STATEID
      nfsd: do not fence a client for a layout recall with no layouts left

Dairui Zhang (1):
      nfsd: fix READ payload landing one page ahead of the XDR accounting

Deepanshu Kartikey (1):
      nfsd: store net in svc_serv instead of deriving it from sv_permsocks

Haruka Kuze (1):
      nfsd: don't access freed memory when cannot grant a write delegation

Hyunsol Mun (4):
      nfsd: pin OPEN stateid referenced by LOCK stateid
      nfsd: pin source client while using COPY_NOTIFY stateid
      nfsd: truncate LISTXATTRS replies on error
      svcrdma: silently discard undersized messages

Jakub Klus (1):
      SUNRPC: fix delayed cache cleanup in write_flush

Jeff Layton (20):
      nfsd: clear NFSD_NET_UP before dropping the generic resource reference
      nfsd: make max_blksize a per-namespace setting
      nfsd: move the control plane to a per-namespace mutex
      nfsd: rename nfsd_mutex to nfsd_global_mutex
      nfsd: give the open file cache its own mutex
      selftests/nfsd: factor the netlink plumbing into a shared header
      selftests/nfsd: add cross-namespace isolation tests
      selftests/nfsd: add a cross-namespace control-plane soak
      lockd: allow SERVER_SET without a gracetime attribute
      selftests/nfsd: add lockd netlink configuration tests
      nfsd: remove the nfsdcltrack usermodehelper tracking backend
      nfsd: remove CONFIG_NFSD_LEGACY_CLIENT_TRACKING
      nfsd: add NFSD_CMD_FILEHANDLE_GET for root filehandle lookup
      NFSD: Don't dereference cp_clp in async COPY tracepoints
      NFSD: Add per-export read/write I/O mode settings
      NFSD: Apply per-export I/O modes to READ and WRITE
      NFSD: Document per-export read_io= and write_io= options
      NFSD: Keep per-export statistics across export cache updates
      NFSD: Count the storage reads of each export's READs
      NFSD: Document how to choose an IO mode

Jinpyo Lee (6):
      nfsd: hold client reference while reaping async copies
      nfsd: avoid dereferencing callback connection after unlocking
      nfsd: drain pNFS fence work during state teardown
      nfs/localio: hold auth domain while opening a local filehandle
      nfsd: bounds-check opnum before testing spo_must_allow
      nfsd: prevent a double put of revoked layout stateids

Jiwoong Wi (2):
      nfsd: update existing connection flags under client lock
      svcrdma: account for inline bytes in Read chunk page budget

Jonathan Flynn (1):
      NFSD: add direct_misaligned_dontcache debugfs knob

Jérémy Jean (1):
      nfsd: fix XDR tail bounds after spliced READ

Kal Cutter Conley (1):
      sunrpc: fix lost wakeups when stopping service threads

Marcin Krystianc (3):
      SUNRPC: reset the svc decode stream after unwrapping a privacy request
      NFSD: Accept an empty access ACL in NFS_ACL v2 SETACL
      NFSD: Accept an empty access ACL in NFS_ACL v3 SETACL

Mike Snitzer (7):
      SUNRPC: preserve RQ_SECURE across request deferral
      NFSD: cut a misaligned direct-mode WRITE at folio boundaries
      NFSD: mark the direct middle of a split WRITE IOCB_DONTCACHE as well
      NFSD: only split a direct-mode WRITE for a worthwhile direct middle
      NFSD: do not use direct I/O for a READ smaller than its alignment
      NFSD: persist a synchronous direct-mode WRITE once, after all of its segments
      NFSD: add tracing for how direct-mode READ and WRITE are serviced

Sasha Levin (1):
      SUNRPC: Load the GSS module by OID only when the mechanism is missing

Shuangpeng Bai (1):
      nfsd: pin the module while a server exists

VeroFess (3):
      NFSD: Fix PUTFH wrongsec check when SAVEFH follows
      NFSD: Check export security on the COPY and CLONE source
      NFSD: Let SECINFO query an export that excludes the request's flavor

 Documentation/filesystems/nfs/nfsd-io-modes.rst    |  360 +-
 Documentation/netlink/specs/nfsd.yaml              |   74 +
 Documentation/sunrpc/xdr/nfs3.x                    |  821 +++++
 Documentation/sunrpc/xdr/nfs_acl2.x                |  283 ++
 Documentation/sunrpc/xdr/nfs_acl3.x                |  273 ++
 arch/s390/configs/debug_defconfig                  |    1 -
 arch/s390/configs/defconfig                        |    1 -
 fs/lockd/lockd.h                                   |    2 +-
 fs/lockd/svc.c                                     |   50 +-
 fs/lockd/svclock.c                                 |    2 +-
 fs/lockd/svcsubs.c                                 |   18 +-
 fs/nfs/nfs3_fs.h                                   |    3 +
 fs/nfs/nfs3acl.c                                   |    1 +
 fs/nfs/nfs3client.c                                |    1 +
 fs/nfs/nfs3xdr.c                                   |    2 +
 fs/nfs_common/nfsacl.c                             |  142 +-
 fs/nfs_common/nfslocalio.c                         |   11 +-
 fs/nfsd/Kconfig                                    |   31 +-
 fs/nfsd/Makefile                                   |   37 +-
 fs/nfsd/blocklayout.c                              |   40 +-
 fs/nfsd/debugfs.c                                  |   29 +-
 fs/nfsd/export.c                                   |  310 +-
 fs/nfsd/export.h                                   |   22 +-
 fs/nfsd/fattr.h                                    |   20 +
 fs/nfsd/filecache.c                                |   32 +-
 fs/nfsd/netlink.c                                  |   19 +-
 fs/nfsd/netlink.h                                  |    4 +-
 fs/nfsd/netns.h                                    |   32 +-
 fs/nfsd/nfs2acl.c                                  |  829 +++--
 fs/nfsd/nfs3acl.c                                  |  641 +++-
 fs/nfsd/nfs3proc.c                                 | 2543 ++++++++-----
 fs/nfsd/nfs3xdr.c                                  | 1540 ++------
 fs/nfsd/nfs3xdr_gen.c                              | 3808 ++++++++++++++++++++
 fs/nfsd/nfs3xdr_gen.h                              |   82 +
 fs/nfsd/nfs4callback.c                             |   10 +-
 fs/nfsd/nfs4ctl.h                                  |    8 +-
 fs/nfsd/nfs4layouts.c                              |  478 ++-
 fs/nfsd/nfs4proc.c                                 |  207 +-
 fs/nfsd/nfs4recover.c                              | 1021 +-----
 fs/nfsd/nfs4state.c                                |  618 +++-
 fs/nfsd/nfs4xdr.c                                  |  220 +-
 fs/nfsd/nfs_acl2xdr_gen.c                          |  869 +++++
 fs/nfsd/nfs_acl2xdr_gen.h                          |   40 +
 fs/nfsd/nfs_acl3xdr_gen.c                          |  839 +++++
 fs/nfsd/nfs_acl3xdr_gen.h                          |   36 +
 fs/nfsd/nfsctl.c                                   |  272 +-
 fs/nfsd/nfsd.h                                     |   23 +-
 fs/nfsd/nfserr.h                                   |    2 +-
 fs/nfsd/nfsfh.c                                    |   60 +-
 fs/nfsd/nfsfh.h                                    |    2 +
 fs/nfsd/nfsproc.c                                  |   30 +-
 fs/nfsd/nfssvc.c                                   |  181 +-
 fs/nfsd/pnfs.h                                     |   22 +
 fs/nfsd/state.h                                    |   74 +-
 fs/nfsd/stats.h                                    |   33 +
 fs/nfsd/tests/Makefile                             |    3 +
 fs/nfsd/tests/nfsd_state_kunit.c                   |  634 ++++
 fs/nfsd/trace.h                                    |  203 +-
 fs/nfsd/vfs.c                                      |  538 ++-
 fs/nfsd/vfs.h                                      |   52 +-
 fs/nfsd/xdr3.h                                     |  304 +-
 fs/nfsd/xdr4.h                                     |   31 +
 include/linux/exportfs_block.h                     |    2 +
 include/linux/nfs3.h                               |    3 -
 include/linux/nfsacl.h                             |   22 +-
 include/linux/sunrpc/svc.h                         |   81 +-
 include/linux/sunrpc/svc_rdma.h                    |    4 +
 include/linux/sunrpc/xdrgen/_builtins.h            |   16 +-
 include/linux/sunrpc/xdrgen/nfs3.h                 | 1092 ++++++
 include/linux/sunrpc/xdrgen/nfs_acl2.h             |  278 ++
 include/linux/sunrpc/xdrgen/nfs_acl3.h             |  284 ++
 include/uapi/linux/nfsacl.h                        |    2 +
 include/uapi/linux/nfsd_netlink.h                  |   23 +
 net/sunrpc/Kconfig                                 |   15 +
 net/sunrpc/Makefile                                |    3 +
 net/sunrpc/auth_gss/gss_mech_switch.c              |   23 +-
 net/sunrpc/auth_gss/svcauth_gss.c                  |   13 +-
 net/sunrpc/cache.c                                 |    6 +-
 net/sunrpc/svc.c                                   |   73 +-
 net/sunrpc/svc_xprt.c                              |  129 +-
 net/sunrpc/svcauth_unix.c                          |    8 +-
 net/sunrpc/svcsock.c                               |  130 +-
 net/sunrpc/tests/xdr_kunit.c                       |  865 +++++
 net/sunrpc/xdr.c                                   |   55 +-
 net/sunrpc/xprtrdma/svc_rdma_backchannel.c         |   10 +-
 net/sunrpc/xprtrdma/svc_rdma_pcl.c                 |   12 +-
 net/sunrpc/xprtrdma/svc_rdma_recvfrom.c            |   30 +-
 net/sunrpc/xprtrdma/svc_rdma_rw.c                  |   38 +-
 net/sunrpc/xprtrdma/svc_rdma_sendto.c              |   48 +-
 net/sunrpc/xprtrdma/svc_rdma_transport.c           |    4 +
 tools/net/sunrpc/xdrgen/xdr_ast.py                 |   42 +-
 tools/testing/selftests/nfsd/.gitignore            |    4 +
 tools/testing/selftests/nfsd/Makefile              |    4 +
 tools/testing/selftests/nfsd/config                |    6 +
 tools/testing/selftests/nfsd/nfsd_lockd_netlink.c  |  268 ++
 tools/testing/selftests/nfsd/nfsd_netlink.h        |  379 ++
 .../selftests/nfsd/nfsd_netlink_filehandle.c       |  365 ++
 .../testing/selftests/nfsd/nfsd_netlink_listener.c |  303 +-
 .../testing/selftests/nfsd/nfsd_netns_isolation.c  |  468 +++
 tools/testing/selftests/nfsd/nfsd_netns_stress.c   |  572 +++
 tools/testing/selftests/nfsd/settings              |    2 +-
 101 files changed, 19231 insertions(+), 5325 deletions(-)
 create mode 100644 Documentation/sunrpc/xdr/nfs3.x
 create mode 100644 Documentation/sunrpc/xdr/nfs_acl2.x
 create mode 100644 Documentation/sunrpc/xdr/nfs_acl3.x
 create mode 100644 fs/nfsd/fattr.h
 create mode 100644 fs/nfsd/nfs3xdr_gen.c
 create mode 100644 fs/nfsd/nfs3xdr_gen.h
 create mode 100644 fs/nfsd/nfs_acl2xdr_gen.c
 create mode 100644 fs/nfsd/nfs_acl2xdr_gen.h
 create mode 100644 fs/nfsd/nfs_acl3xdr_gen.c
 create mode 100644 fs/nfsd/nfs_acl3xdr_gen.h
 create mode 100644 fs/nfsd/tests/Makefile
 create mode 100644 fs/nfsd/tests/nfsd_state_kunit.c
 create mode 100644 include/linux/sunrpc/xdrgen/nfs3.h
 create mode 100644 include/linux/sunrpc/xdrgen/nfs_acl2.h
 create mode 100644 include/linux/sunrpc/xdrgen/nfs_acl3.h
 create mode 100644 net/sunrpc/tests/xdr_kunit.c
 create mode 100644 tools/testing/selftests/nfsd/nfsd_lockd_netlink.c
 create mode 100644 tools/testing/selftests/nfsd/nfsd_netlink.h
 create mode 100644 tools/testing/selftests/nfsd/nfsd_netlink_filehandle.c
 create mode 100644 tools/testing/selftests/nfsd/nfsd_netns_isolation.c
 create mode 100644 tools/testing/selftests/nfsd/nfsd_netns_stress.c
