Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971556;
	b=VaneVXg78seMfidd0J7FP4T+PgIYkzPA3x9gvBJGdVL6vdAqKy9s5Zz3x8sch0kpKql/
	 0JAoqVU+RIZDKJs2YJWzUHiMkCF7kxUAeIwzoWiBdgI1RNfdvRwFzX4N1csVUsX9ufUDx
	 8JPqTD+xRzEbQij1uD4hs0hCVp0zcCUZlHkEVjHvJZ3c+ZoA6TtTVt6OmNP1dZEo77KRh
	 2svNWFLjrqivrkA0c2gXJePk5wCznmO/e2ZLKFPke8eAv/l2c8CpKatHGi1ODF+/5EG5s
	 m2wbK1RuL7JkcfP4iXp3bTSdy6zM633j/VM9aHc4wEG/ANpvp9uGrz++2kpKka+TLzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971556;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=TS871WWjIn59pF5VyF0kbqsiuTng9dm6O2upf9fYvDg=;
	b=zdQgxqTbVdw/Qujl+Y49FWYIwdjqRtFUkq4IydGN3IvXLcDojxInsCEpux9gXoQD7hpt
	 UTNW/wtMBh+nHuISx5groCRnKWwZGI2GwGzxuF6qFjlRbuVog5W5HVUPT7mb8EqDEoi+b
	 uKUM3NiWS6wCBivph0xBuE0dcOUU+iod6blfZIzrNAg5WdHREmkPbnEMF5AkmCpRQZFwv
	 UoEOapjwD7qQaq6RLhEqsw6PA6Z1/9aPzKaJu7c2b5m8VfwCQhsy+IiDpEVs/uZhHY61G
	 USOp45iEszUIeBjNTrsFns5ywHWG8TrEtjJVirJswnySnFJfABklRBlYFRaJ9Mv0gyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4bXABd7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EDF606A31A;
	Tue, 22 Dec 2026 20:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4bXABd7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54F961F000DA;
	Tue, 22 Dec 2026 20:32:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797971556;
	bh=TS871WWjIn59pF5VyF0kbqsiuTng9dm6O2upf9fYvDg=;
	h=Subject:From:To:Cc:Date;
	b=O4bXABd7+gFXQdkDBzB7r4Sk9VdzMupu4ycuINfTRBgyhb732gv5bA/seBtaAZiPw
	 wdp1SNArr5KY6D6Vf5T2iajej3CIDolfutx5xPKZ7On307p6muEjBm9+4KxXFUjgF4
	 G1iXDK1Kx32apQfWNzubLrMDLa5d30mQIW6HLKCEWIRWUdc6Tiu1e6eIiuwonUPLF8
	 HS6LuCWXRUW2NEKdsPuXGd8lfXkGR9mN5Oh7IAvq3THjL0Qt1diW5DGtW5i98NqkAo
	 Bw1VDXzfXJi+4W7PyEd3K0vs6HagRXxy+c23d9sNt/RkFWLtoeCVdg7yL+aDCDi//X
	 H+BxzCWhyivMg==
Message-ID: <3899eef826fc3c1717c5ba1c961c8b4db654aa65.camel@kernel.org>
Subject: [GIT PULL] Please pull NFS client changes for Linux 7.5
From: Trond Myklebust <trondmy@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linux NFS mailing list <linux-nfs@vger.kernel.org>, Linux Kernel
 Mailing List <linux-kernel@vger.kernel.org>
Date: Tue, 22 Dec 2026 15:32:35 -0500
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Linus,

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244=
:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  git://git.linux-nfs.org/projects/trondmy/linux-nfs.git tags/nfs-for-7.5-1

for you to fetch changes up to 089be476fb959ce5a348be492fbb8b707e976f7e:

  NFS: don't release the open context from nfs_redirty_request() (2026-12-0=
8 14:23:59 -0500)

----------------------------------------------------------------
NFS client updates for Linux 7.5

This is mostly a bugfix pull, with a few scalability and usability
improvements on top.

The most important fixes are for writeback. If a write, commit or
layoutcommit completed or failed early, the flusher thread could end
up dropping the last reference to the file's open context, and then
deadlock waiting for a superblock lock or inode state that it was
itself holding. That work is now handed off to nfsiod.

With pNFS block layouts, fsync() and close() could return success for
data that later read back as zeroes, because a failed LAYOUTCOMMIT was
never reported. We now return the error. Two other cases where
reads could miss data that had already been written are fixed too.

For Kerberos mounts, krb5i and krb5p requests could fail with EIO
after a dropped connection, even though the server had executed them.
The krb5i code could also decode reply data that was not covered by
the integrity checksum, so tampering on the wire could go unnoticed.

Restarting a flexfiles data server could send the client into a loop
of returning layouts and reconnecting, hundreds of times a second.
That is fixed, as are a number of use-after-free bugs and races in the
pNFS, sunrpc and RDMA code, and a buffer overrun when nfsd receives
the reply to a callback.

As for new behaviour, pNFS now keeps idle data server connections
around for two minutes by default, instead of tearing them down with
the last layout and paying for a reconnect on the next I/O. The
busiest sunrpc and flexfiles statistics locks have been split up,
since profiles showed around half of the CPU time being spent
spinning on them under heavy read loads. Finally, NFSv4.1 mounts
should now survive hibernation, where previously they could hang on
resume until the server was restarted.

----------------------------------------------------------------
Abhinandan Ekande (1):
      NFS: only fall back to the legacy read path when fscache is absent

Achilles Gaikwad (1):
      NFS: accept the 'nosoftreval' mount option

Andrew Pam (3):
      SUNRPC: freeze rpciod and xprtiod across system sleep
      NFSv4: run lease renewal on a freezable workqueue
      SUNRPC: reconnect client transports after resuming from hibernation

Anna Schumaker (3):
      NFS: Have decode_pnfs_layout_types() use XDR's decode_uint32_array()
      NFS: Modernize the callback decode_bitmap() function
      NFS: Modernize decode_getdevinfo() bitmap decoding

Benjamin Coddington (14):
      NFSv4/pnfs: Give the data server cache its own reference
      NFSv4/pnfs: Let unused data server connections linger
      pnfs/blocklayout: don't mark extents committed after a failed LAYOUTC=
OMMIT
      pnfs/blocklayout: report data lost to a failed LAYOUTCOMMIT
      NFSv4: add a tracepoint for bulk CB_LAYOUTRECALL replies
      pNFS: clear NFS_LAYOUT_BULK_RECALL when an invalid layout's last segm=
ent is freed
      pNFS: don't leak layout segments when prepare_layoutcommit fails
      pNFS: don't send _NOMATCHING_LAYOUT if still doing IO on a layout
      MAINTAINERS: add Benjamin Coddington as NFS client reviewer
      pNFS/flexfiles: don't delay or restart an rpc_task that LOCALIO never=
 ran
      pNFS/flexfiles: read the layout hdr under i_lock in pg_get_mirror_cou=
nt_write
      NFS: don't use a mirror after pg_init can free it
      pNFS/flexfiles: end a write when a signal interrupts the DS connect
      NFS: don't release the open context from nfs_redirty_request()

Bo Cao (1):
      pNFS: Fix use-after-free of layout header in pnfs_update_layout()

Chengyu Liu (1):
      nfs: fix cl_acceptor replacement racing the callback reader

Chuck Lever (16):
      NFSv4.1: reject a minor version 0 CB_COMPOUND on the backchannel
      SUNRPC: Use atomic_t for XID allocation
      SUNRPC: Split recv_lock out of xprt->queue_lock
      SUNRPC: Set WQ_SYSFS on rpciod and xprtiod
      NFS: Set WQ_SYSFS on nfsiod
      NFS: Return NFS4ERR_BADXDR for a callback with a short op header
      NFS: Return NFS4ERR_DELAY when CB_SEQUENCE decoding runs out of memor=
y
      NFS: Return NFS4ERR_BADXDR for a callback with truncated arguments
      NFS: Return NFS4ERR_REP_TOO_BIG for an oversized NFSv4.1 callback rep=
ly
      NFS: Discard a partial callback result when encoding fails
      NFS: Require room for a result header before executing a callback
      SUNRPC: Bound a backchannel reply by its buffer length
      SUNRPC: Fix integer overflow in gss_unwrap_resp_integ() bounds check
      SUNRPC: Discard cached GSS sequence numbers on credential renewal
      SUNRPC: Check a GSS reply body against the verifier's sequence number
      SUNRPC: Limit the size of a GSS reply checksum

Daejun Park (2):
      pnfs/blocklayout: don't let a READ layout hide written extents
      pnfs/blocklayout: commit the layout before reading through the MDS

Dan Aloni (1):
      sunrpc: don't dereference a destroyed credcache from the cred shrinke=
r

Drif Abdelmalek Mohamed Said (1):
      sunrpc: fix null-ptr-deref Read in xprt_reserve

Elkin Cruz (1):
      nfs/blocklayout: use div64_u64() for chunk_size in bl_map_stripe()

Jeff Layton (1):
      NFS/localio: complete a write outside of file_start_write()

Jiwoong Wi (1):
      SUNRPC: account for reply size in TCP backchannel allocation

Joas Antonio dos Santos (1):
      SUNRPC: serialize pipedir removal on the rpc_client_register() error =
path

Jonathan Flynn (2):
      NFSv4/flexfiles: move layoutstats accounting to a per-stripe lock
      NFSv4/flexfiles: drop the now-unused per-mirror lock

Joseph Qi (1):
      NFS: don't raise i_size for DEALLOCATE in _nfs42_proc_fallocate()

J=C3=A9r=C3=A9my Jean (2):
      SUNRPC: restrict integrity replies to authenticated payload
      NFS: blocklayout: reject oversized SCSI designators

Li Xiasong (2):
      rpcrdma: Serialize notification registration with device removal
      rpcrdma: Serialize removal callbacks with unregister

Liu Chao (1):
      nfs/blocklayout: reject stripe volume with zero chunk_size

Marco Elver (1):
      SUNRPC: Use TASK_FREEZABLE_UNSAFE in __rpc_execute()

Maria Sheikh (1):
      sunrpc: Remove unused rpc_socket_reset_connection tracepoint

Mike Snitzer (12):
      NFS: don't release the open context of a failed write from writeback
      NFS: don't run the release of a WRITE or COMMIT in the submitter
      NFSv4/pnfs: don't run the release of a LAYOUTCOMMIT in the submitter
      NFS/localio: don't run the release of a failed COMMIT in the submitte=
r
      NFSv4/flexfiles: cacheline align the per-stripe layoutstats
      NFSv4/flexfiles: make dss_info->start_time write-once
      NFSv4/flexfiles: drop the redundant atomic from the busy timer
      NFSv4/flexfiles: pair the in-flight count with the layoutstats update=
s
      NFSv4/flexfiles: derive ffil_ops_requested rather than storing it
      NFSv4/flexfiles: give each direction its own lock and cacheline
      NFSv4/flexfiles: take the report decision out of the critical section
      nfs/localio: remove the localio_O_DIRECT_semantics documentation

Mohammad Shahid (1):
      NFS: idmap: handle zero return from nfs_idmap_get_key()

Olga Kornievskaia (2):
      pNFS: don't set NFS_LAYOUT_DRAIN when there is nothing to drain
      pNFS: trace the NFS_LAYOUT_DRAIN wait in pnfs_update_layout()

Sasha Levin (1):
      pnfs/blocklayout: include linux/pagemap.h in extent_tree.c

Temitope obabi (2):
      NFSv4: Remove unused nfs4_rename tracepoint
      NFSv4: Remove unused nfs4_renew tracepoint

Tim Menninger (3):
      NFSv4/pNFS: Don't cancel I/O when re-checking a deferred layoutreturn
      NFS/flexfiles: Don't treat a locally aborted read as a DS failure
      xprtrdma: Retire the connection generation when a connect attempt fai=
ls

Trond Myklebust (1):
      SUNRPC: Handle short record fragments

Vasileios Almpanis (1):
      NFS: sysfs: fix use-after-free on delayed kobject release

Wentao Liang (2):
      lockd: drop the host reference if the reclaimer cannot be started
      nfs: release the state owner reference in __nfs42_ssc_open()

Xingyuan Mo (1):
      NFSv4: Fix nr_active_delegations underflow on a duplicate delegation

Yalagada Pavan Kumar (1):
      NFS: Destroy callback transports on initialization failure

 Documentation/filesystems/nfs/localio.rst  |  24 +--
 MAINTAINERS                                |   1 +
 fs/lockd/clntlock.c                        |   5 +-
 fs/nfs/blocklayout/blocklayout.c           |  16 +-
 fs/nfs/blocklayout/blocklayout.h           |   2 +-
 fs/nfs/blocklayout/dev.c                   |  16 +-
 fs/nfs/blocklayout/extent_tree.c           |  42 +++++-
 fs/nfs/callback.c                          |  18 ++-
 fs/nfs/callback_proc.c                     |   9 +-
 fs/nfs/callback_xdr.c                      | 105 +++++++------
 fs/nfs/client.c                            |   2 +-
 fs/nfs/delegation.c                        |   3 +-
 fs/nfs/file.c                              |   3 +
 fs/nfs/flexfilelayout/flexfilelayout.c     | 230 +++++++++++++++++++------=
----
 fs/nfs/flexfilelayout/flexfilelayout.h     |  31 ++--
 fs/nfs/fs_context.c                        |   2 +-
 fs/nfs/inode.c                             |  40 ++++-
 fs/nfs/internal.h                          |   1 +
 fs/nfs/localio.c                           |  38 ++++-
 fs/nfs/nfs42proc.c                         |   4 +-
 fs/nfs/nfs4file.c                          |   1 +
 fs/nfs/nfs4idmap.c                         |   2 +-
 fs/nfs/nfs4proc.c                          |  18 ++-
 fs/nfs/nfs4renewd.c                        |   2 +-
 fs/nfs/nfs4trace.h                         | 135 +++++++++++------
 fs/nfs/nfs4xdr.c                           |  55 ++-----
 fs/nfs/pagelist.c                          |  11 +-
 fs/nfs/pnfs.c                              | 118 ++++++++++++---
 fs/nfs/pnfs.h                              |   5 +
 fs/nfs/pnfs_nfs.c                          | 110 +++++++++++++-
 fs/nfs/read.c                              |   2 +-
 fs/nfs/super.c                             |   3 +
 fs/nfs/sysfs.c                             |   8 +
 fs/nfs/write.c                             |  12 +-
 include/linux/nfs4.h                       |   1 +
 include/linux/nfs_fs.h                     |   2 +
 include/linux/nfs_fs_sb.h                  |   2 +-
 include/linux/sunrpc/rdma_rn.h             |  27 +++-
 include/linux/sunrpc/svc.h                 |  12 +-
 include/linux/sunrpc/xprt.h                |   9 +-
 include/linux/sunrpc/xprtsock.h            |  10 +-
 include/trace/events/sunrpc.h              |   1 -
 net/sunrpc/auth.c                          |  12 +-
 net/sunrpc/auth_gss/auth_gss.c             |  31 ++--
 net/sunrpc/clnt.c                          |  73 ++++++++-
 net/sunrpc/sched.c                         |   8 +-
 net/sunrpc/sunrpc.h                        |   2 +
 net/sunrpc/sunrpc_syms.c                   |   7 +
 net/sunrpc/svcsock.c                       |   6 +-
 net/sunrpc/xprt.c                          |  85 ++++++-----
 net/sunrpc/xprtmultipath.c                 |   1 +
 net/sunrpc/xprtrdma/ib_client.c            |  86 ++++++++---
 net/sunrpc/xprtrdma/rpc_rdma.c             |  14 +-
 net/sunrpc/xprtrdma/svc_rdma_backchannel.c |   8 +-
 net/sunrpc/xprtrdma/svc_rdma_transport.c   |  24 ++-
 net/sunrpc/xprtrdma/transport.c            |   7 +-
 net/sunrpc/xprtrdma/verbs.c                |  22 ++-
 net/sunrpc/xprtsock.c                      | 165 ++++++++++++++++-----
 58 files changed, 1233 insertions(+), 456 deletions(-)

--=20
Trond Myklebust
Linux NFS client maintainer, Hammerspace
trondmy@kernel.org, trond.myklebust@hammerspace.com
