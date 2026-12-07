Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646582;
	b=tBLYRdHRnHSNiCNb0uDZS1oIF7/nPC1ys03scgIx25SxPmTZzsw+2zgMshthpV/AupTX
	 aS2b2vsHl0OcG7naGh8V0PkWrM3DR7dFdQPGCra3XSwIIstURlArHES59Ttu0Ww9R2Ot8
	 9r3j/LZ5I4djqTEomt6ns3mFSLA8tbvP5pc0VtMOGgNh9FtJwk4eYW0rq5T7ndqfd41ux
	 4lmd1EYbAaii3VKNa7yOG2c9XWqE33HoTJ6ySsfUPJ1MONfLcc41zSNkywh7J+WA+idkl
	 k33syohVzPXLSv2I0ab+PA+btOlbC076dVpx/7JcQQs1muWTLBF66+Hu3eRG8wPqqXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646582;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=4Kik1Z18sLOWQxkwqyg54ed+ouVjFgruZ6AozHsAPxA=;
	b=1ErEYF+1FFFiBnK66mpbwH+hdbHxreBKewmstYyne8xA3tYf0QmlGgJ0kWwfkDG5lohb
	 UUpv1x+UT+jllwMGD6iPP3pwv7b2le2aJkJIXWCwDNKtT5t0MpVoY98GhMLLVZSFs6I/U
	 jPoXCDGW5+4aKlWb1JohedR/ctEZC4kzR3am4AH4PpudWqcIjZxhiw32ceuQG4qVHPktm
	 eTHXdWOsS+3pYy0CHcfEcLIRtkc9Ppek4LzBBQ5BoRsw1oQqXHcbpKX36/XfjnQvCP2s8
	 d9Rrbh+aKnf8uCFAKZgb0fAyJ8RH7WMJAWDePxLw4PQyQK01FIaajbEUDL9HlTTJI/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2jEdfKA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E8CD606A326
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 12:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2jEdfKA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796646582;
	b=SHRfgvHspin80PpgTgU7Kg98Ap+SXMbHubx5JoJiRISCcO0YTURvUqpM7sjC2v9ZOR31
	 9lJepQ2a9ApgIObVpk97IjAYjYfzts3wgYs/5qYheGTyltXSimMBii4LCi+T9lHLD5EbA
	 PfLRWlt0AxPpqlov5if1bKk7cycbZo6otCsm4otttsNeHji52gWaNzdH5gOaMV8O/vVi4
	 6Cbg8bDfIxm9w5d9p2JrnnS3dMw///McpIjfY8HKxBraxLSrcY+7Bsk8lamIzYg7UgtLL
	 rEpQM24Q/z+iFdF2eUnjuq0/jT7GARVBXizuB/Tmy5n5WtKUOGJr1IXqJacDI+eou4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796646582;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=4Kik1Z18sLOWQxkwqyg54ed+ouVjFgruZ6AozHsAPxA=;
	b=Y2jnR+Yu69Vx/BIGHojGe84oykRTbm5tU4qk6M6C5RY8Pu0NRpbam6/4F1JE0GbjE3SX
	 By9+lgVUQ/B1cZvSoQ1Fj1IM1xoTdYV5wXOUGlUj9y+t4nlPwgDr6GLNzc/AIVHtCJsv0
	 sQfaa25mDx0Jy7M2lThaFGwalaeoMb8vAAD8fI5hpaPU3K5FL8nnlZBMgxxkMfMJVLn2k
	 K5rX95lzTam7Yw3gd8YvoJtod9uoIZpYRCDRn8YAXZyWe6EIcrPi8Yxht4Sh1qRqyhYnV
	 JhFreF+LbPmNEbUixQLdorfw4Y3lAglv7HA0ALmUzb2oCsb7r/QOH/7ZUnbIFV1Y36w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 86A7F1F00A10;
	Mon,  7 Dec 2026 12:29:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646582;
	bh=4Kik1Z18sLOWQxkwqyg54ed+ouVjFgruZ6AozHsAPxA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=F2jEdfKAmfdqg5r746y+zOX4FkUCVBkMDhs+5+FyPwn/whfBmW8YxkUHwE/g/479L
	 a/jC0IZRwHqawzqcV49YAtKDfDnUKec1qQRJ52kuRi2NUeoulAOQfF6PQ3vDv1jYJD
	 55r+rMfoHIKNFMPnNpDC9W8q95PYU4CKnQLXYoONhknW42bKtBK7qBRFelucQqimUM
	 3G5CKuvYa00rHFFiJP4LhsXzO/Bh2Am1kKAICx3iX9PCv+BkTRk1MneA3cGu2yTyN8
	 vXJhdRbVAj1GNjezksHbBgAFWius4BVpouNChGJKkTVXNm1iTck0qFjRjtbLJ8ZUP3
	 a0pqefdbnYLDw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C959250CA7;
	Mon,  7 Dec 2026 12:29:40 +0000 (UTC)
From: Christoph Engelbert via B4 Relay <devnull+me.noctarius.com@kernel.org>
Subject: [PATCH v2 0/4] pNFS: reclaim uncommitted layout writes after a
 server restart
Date: Mon, 07 Dec 2026 13:29:25 +0100
Message-Id: <20261207-pnfs-layoutcommit-reclaim-nfs-testing-v2-0-431666b0df15@noctarius.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/5WOSw6DIBCGr2JYlwaJqWlXvUfjgseg0ygYBk2N8
 e4Fe4Iuv/zPnRFEBGKPamcRViQMPoO8VMwMyvfA0WZmUshbLUXNZ++Ij2oLSzJhmjDxCGZUOPE
 iJKCEvucaGmVLxoFmuWuO4PBz7ry6H9Oi32BSKS+OASmFuJ1H1rr4/t1cay64lbq1zrXC3JunD
 yapiAtdc4x1x3F8AeYcNdnwAAAA
X-Change-ID: 20261201-pnfs-layoutcommit-reclaim-nfs-testing-be4ad2026feb
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Fred Isaman <iisaman@citi.umich.edu>, Andy Adamson <andros@netapp.com>, 
 Alexandros Batsakis <batsakis@netapp.com>, 
 Dean Hildebrand <dhildeb@us.ibm.com>
Cc: linux-nfs@vger.kernel.org, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Christoph Hellwig <hch@lst.de>, Chuck Lever <cel@kernel.org>, 
 Christoph Engelbert <me@noctarius.com>, 
 Trond Myklebust <Trond.Myklebust@netapp.com>, 
 Benny Halevy <bhalevy@panasas.com>, Mingyang Guo <guomingyang@nrchpc.ac.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6559; i=me@noctarius.com;
 h=from:subject:message-id;
 bh=uRXhvLd1DrgBKKBlLFdbBtMS4sTPJNH8vAu51AzJwG0=;
 b=owEBiQJ2/ZANAwAIAVhbnBNI3YM5AcsmYgBrFqatUf6ZuIuRB3FejEbDpld/DlNml2LaJCxRo
 d5qHY5G/FSJAk8EAAEIADkWIQS7rwhH2diBc7a5gYtYW5wTSN2DOQUCaxamrRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDMACgkQWFucE0jdgznMShAA2sQFTCuejPA6LyaEPVBjzhw+DoP3VXq
 5OeUJxmYU34VFBg0yu8n+Qd74n9IWVMGQGtaBn7tIDZbsn6gTCicRxl1ESD+px5aSK5VxJZIKVg
 yB0iDn5SShMiy8MJF/CL4rL8whhBSH0xfS3kYruIWAsflUhtTxbA4Ml0PdlwyC3E4YoMsqA6QX8
 zYVGLtImr1ambUyq640y8Cg3sp9g3YoYBzDvkpOiDNfQTYNpRWK7DPLWxi3s9nKbJzC5Ud+Eq2J
 5x4pGMTWNrfV0IR2P6HGlq087hwTMItfO/n4f1GAJyWUjYBq1N35lwx2C7SqVUi+zXQaF3E8Zcy
 LNRLZ5Ryhmt2NPWalKaSzHk5DhpaHaI/U7dEWJmN2DsZcGH6nMkh7u2UySixiH7UkutVjnQDcRr
 NwQeOWh/BAlVEVQLuInDBPPJNYGNxSfU0yhcPC4Umz0ZFhmweiAO8kz94bE94pfTx+pCbBdrsTR
 OjYqTLTgtlEodZPrj4Im5t5WE8+LI2VRBZxrKBxlt+aaDWCswnAxo2VH7Scumq51qV0OhNbf7tk
 4v4IRzYgfv1oo1j7F8Fgd6x3AsShRsrAFiu3fvFdNbt8qy/J2n2f2I7bSyS6PJ9v6JHgKPkT+GG
 kqA130sOIXkVr9eMWJ2DlA9w4I6vrc0h7Jd6UJnsQMBrshiWEk9M=
X-Developer-Key: i=me@noctarius.com; a=openpgp;
 fpr=BBAF0847D9D88173B6B9818B585B9C1348DD8339
X-Endpoint-Received: by B4 Relay for me@noctarius.com/default with
 auth_id=1712
X-Original-From: Christoph Engelbert <me@noctarius.com>
Reply-To: me@noctarius.com

A block or SCSI layout client writes file data straight to the storage
device, into extents the metadata server allocated as unwritten. The
server learns that the extents now hold data only from LAYOUTCOMMIT.
If the server restarts between the writes and the commit, the client
never tells it: the data is on the device, but every other client
reads those blocks as zeros. The writer reads its own page cache and
sees nothing wrong. Its close() returned 0 until Benjamin Coddington's
commit below. Now it fails with EIO, but the data is still lost.

RFC 8881, section 12.7.4 gives the recovery: a LAYOUTCOMMIT with
loca_reclaim set, sent during the server's grace period. nfsd accepts
one. The Linux client never sends it:

 - encode_layoutcommit() hardcodes loca_reclaim to false.
 - nfs4_layoutcommit_done() ignores NFS4ERR_GRACE, so a commit refused
   during grace is never sent again.
 - pnfs_layout_handle_reboot() returns and invalidates the layouts,
   and the layout driver's record of the uncommitted extents goes with
   them.

We hit this on a block-layout export served from XFS. Writes made under
a layout in the minutes before a metadata server restart read back as
zeros on a second client (about 25 MiB per file, 12,909 blocks). fio on
the writer reported success.

Patch 1 encodes the flag and sends a reclaiming commit on a privileged
slot. Patch 2 retries a commit refused with NFS4ERR_GRACE. Patch 3
teaches the block and SCSI layouts' prepare_layoutcommit to encode a
reclaim when args->reclaim is set, including extents whose ordinary
commit was still in flight at the restart. Patch 4 sends the reclaim
from pnfs_layout_handle_reboot(), before each layout is returned or
invalidated. A refused reclaim is recorded as a writeback error, so
fsync() and close() report it.

The series is based on Trond's testing branch, because it builds on
Benjamin Coddington's "pnfs/blocklayout: report data lost to a failed
LAYOUTCOMMIT" there. With that commit, a commit refused with
NFS4ERR_GRACE fails fsync() with EIO instead of returning 0; patch 2
turns it into a retry. Patch 3 keeps a failed reclaim from recording
that error, since recovery sends the reclaim again.

Tested on arm64 under QEMU, on the testing branch and on v7.3-rc7, with
two VMs: nfsd exporting XFS with pnfs on an nvmet NVMe/TCP namespace
(SCSI layouts), and a client that writes 64 MiB with O_DIRECT, keeps
the file open without fsync(), and closes it after nfsd restarts:

 - Client connected through the restart: without the series the file
   is lost (size 0, all zeros). With it, the LAYOUTCOMMIT with
   loca_reclaim set is accepted before RECLAIM_COMPLETE, and the file
   is intact in every run, on both bases.
 - Client cut off until grace is over: the data cannot be saved. On
   the testing branch, fsync() or close() fails with EIO, with or
   without the series. On v7.3-rc7 both return 0, with or without the
   series. That report comes from Benjamin's commit, not from this
   series, so a backport of the series should carry it too.

The reproducer builds both kernels and a Debian root file system in
Docker and runs the VMs with QEMU (KVM, HVF, or TCG):

  https://gist.github.com/noctarius/bd6055d0c0bb2c9e7d630076ddc59806

Not tested: the block layout (blkmapd), an ordinary LAYOUTCOMMIT in
flight at the restart, and a server that refuses a reclaim sent during
grace (patch 3's EIO path; a client that misses grace never sends one).

The series was written with the help of an LLM-based coding assistant.
It was used to trace the client's recovery and LAYOUTCOMMIT paths
against RFC 8881, to draft the changes and changelogs, and to run
checkpatch. I reviewed the changes and the analysis behind them.

Signed-off-by: Christoph Engelbert <me@noctarius.com>
---
Changes in v2:
- Pass the reclaim through args->reclaim and ->prepare_layoutcommit
  instead of a new prepare_layoutcommit_reclaim method (Christoph
  Hellwig); the block layout's wrappers go away with it.
- Order the block layout patch before the pNFS patch, so that the
  reclaim is sent only once the driver handles the flag.
- Patch 3: tag the extents of a reclaim EXTENT_RECLAIMING, so that a
  commit sent before the restart and completing later cannot put them
  back, and a reclaim split over several commits marks only what it
  sent; send a reclaim that carries only a new size; take bl_lwb in a
  reclaim, so that a later commit does not report a size from before
  the restart; check for an empty reclaim after the fallback encoding
  too (Sashiko).
- Patch 4: resend a reclaim refused with NFS4ERR_DELAY after a delay
  instead of spinning the state manager; stop sending reclaims for the
  remaining layouts once one has to wait for the next recovery pass;
  no longer send an ordinary LAYOUTCOMMIT with the stateid from before
  the restart; drop NFS4ERR_STALE_CLIENTID, which a v4.1 LAYOUTCOMMIT
  cannot return (Sashiko).
- Retested on the testing branch with the reproducer.
- Link to v1: https://patch.msgid.link/20261201-pnfs-layoutcommit-reclaim-nfs-testing-v1-0-d2b7dff70c94@noctarius.com

To: Trond Myklebust <trondmy@kernel.org>
To: Anna Schumaker <anna@kernel.org>
To: Benjamin Coddington <bcodding@hammerspace.com>
To: Fred Isaman <iisaman@citi.umich.edu>
To: Andy Adamson <andros@netapp.com>
To: Alexandros Batsakis <batsakis@netapp.com>
To: Dean Hildebrand <dhildeb@us.ibm.com>
Cc: linux-nfs@vger.kernel.org
Cc: Trond Myklebust <Trond.Myklebust@netapp.com>
Cc: Benny Halevy <bhalevy@panasas.com>
Cc: Mingyang Guo <guomingyang@nrchpc.ac.cn>

---
Christoph Engelbert (4):
      NFSv4.1: encode loca_reclaim in LAYOUTCOMMIT
      NFSv4.1: retry a LAYOUTCOMMIT refused with NFS4ERR_GRACE
      pnfs/blocklayout: reclaim uncommitted extents after a server restart
      pNFS: reclaim uncommitted layout writes after a server restart

 fs/nfs/blocklayout/blocklayout.h |   2 +
 fs/nfs/blocklayout/extent_tree.c |  94 +++++++++++++++++++++-----
 fs/nfs/nfs4proc.c                |  16 ++++-
 fs/nfs/nfs4xdr.c                 |   2 +-
 fs/nfs/pnfs.c                    | 140 +++++++++++++++++++++++++++++++++++++--
 fs/nfs/pnfs.h                    |   7 ++
 include/linux/nfs_xdr.h          |   1 +
 7 files changed, 236 insertions(+), 26 deletions(-)
---
base-commit: 3e19991734326332c736e24c9b47b2cffb8f9e42
change-id: 20261201-pnfs-layoutcommit-reclaim-nfs-testing-be4ad2026feb

Best regards,
--  
Christoph Engelbert <me@noctarius.com>


