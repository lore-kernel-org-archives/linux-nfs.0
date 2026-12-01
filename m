Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796134735;
	b=n5GR2lrDxmabB/eLXKy2oCmtYL+makiKdW/SPkYlDNfpcvkNiIpT4VAdcdx50chsxzQs
	 aXZzmSxd2WoftaDzNrDTRsU4S9QWnBiOKTsKxjAxIEC58TBAOzeJfi348hhvrb+fsXDo+
	 JFRCSUMB/gjJ9SXmf2rEJInfhKFp1d4UD5LmrZ8AKuakAcQtfFb1+P3BheONadloC5uJ3
	 quKLes/9C47g2Huj43vcgg/3q20weiragyL279GK6Jl/Xy7MxlKHGm2nzFJ9a9XiyLohj
	 GtZvyAZA04Sr5e5k/loEt8ScXXEvlo7UU3e7VA5guAQOEg4M5g3wWRZrZmOvQ/1ovGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134735;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=vhEsBxyaFAz0WRI7Lf89g0FhFrCfheQMrWKaxjIE6zw=;
	b=bED6ZTOPdJ2VzH+xg3JZEEm6i5FXfatExi+CcE0Oq57DfTg6sIwJkSc7c5BkBrm9ysID
	 V4RpzL6zEPbihH5bHxjqFTL6qRKe/eyF3VkJA1PH8bKQzRp/UOvnD6uQY3+3ZyYrr7ggE
	 f8tH2DUa1gP1/Jd2sBNUC16ZG0ZqzJd3RqFu5h1eKwMcKOpbu42Nnp3D2Gto4uZZcSwie
	 y4soz0PsB9FP/+0BCwqCSLtuwL++f4kEUd2enUTcSc100Q2iWcEIWZQXYDohG6drG8Dcy
	 HNSQxhpPgLQtyC3toPCq54mjQa5kjQ2L4x6P+k+yNQUkRl5d9sd9k7d0uX+vb5OeMNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8RasHik;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C7E606A334
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 14:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8RasHik
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796134735;
	b=eR+QEICMFrGBgVlqhex00yGyT4Nm1ISIdYfFoTEhNHATp5dvEQjeT4cWSXgrG4Z42CO1
	 xLfY5fkcugji1Bg/EaFAHnM80o9KawHG7/8llAmWusvok/2LNq41+yPL9xtlZapvtgngW
	 u8urbJS30dFVpd6+dm2na+A4kvNdbRvhMnW/AAnaYjkn1yavX+3/YjZ3/bHA9swIx/+TY
	 ZX8uAizQcLbAzAZfBLaOyUWyrXYivAVhPfuNfKuvB719FEGXuAMhLIMptlznXjgEND4ax
	 HrmtY4NqYq7bpym1QOEVY7ZSneFtmMvRcmqVO8pZEmktmgYwskBS4fHj0BhfFpyUgTg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796134735;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vhEsBxyaFAz0WRI7Lf89g0FhFrCfheQMrWKaxjIE6zw=;
	b=qCbMVDWUL3DJe8BD0HDGj6sc8NT/nl+VB0YSZzInbyyMCpkKfuqI4TyXzenhz/amsRrx
	 6KUjGdznGe/cHKtGPUon4cCAA14jtgloF+QJCwwmG79XwJTlfxgYRvpIt9d//TlJncwMB
	 IjEbyB7thkOU6sn8exs6AEWxS6xGObUMPevKP6QypnZ60NhjsTVHBnbzBFTfvrCXbjuBa
	 4v24Pg51uw27pXiVXbNyKobFrRp+5HCpFhX3WS/gkUQ1F03uGQWpjed0tTUGk/TIcUa4W
	 ByOhE4fDvrS0NJbc2mYnxDLlSedunxEnoRXn07VLO7LSZGxTJc5keBOcvi/iMoZZC7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E1ED51F00893;
	Tue,  1 Dec 2026 14:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134735;
	bh=vhEsBxyaFAz0WRI7Lf89g0FhFrCfheQMrWKaxjIE6zw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=M8RasHikOY/YS3UwMMSRjCkATSTu0jPYiy8uDNSamFB6oPumZ56chxDo6skEiOhpb
	 A7M8gtES4oPWqSpgfwjTsXwd/TCBJ+fmedpzleGHFe1UoDcCWaAWvtYEXJFN2FUSY5
	 fOR6vbZ41pnTKka7hkZe89cCQ9O2NNXrTmuKYtw1dCsO6Ctdcvvb5GiVUc/sBj3qcw
	 ojvTcPvvk/2IniwIqN/LynmE5T8xGJsON75onvNGm7aPXTflsh5MS00EGW6Tz1nyA6
	 HH6wD4EL8zSxq9VxAk5EKuMU2Bfp3pxKDO7FVktsLETMRiWRBqVeGjWrxLnR0zq64Y
	 qiJ8JLH+cE59g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3D4BB4EE1E;
	Tue,  1 Dec 2026 14:18:48 +0000 (UTC)
From: Christoph Engelbert via B4 Relay <devnull+me.noctarius.com@kernel.org>
Subject: [PATCH 0/4] pNFS: reclaim uncommitted layout writes after a server
 restart
Date: Tue, 01 Dec 2026 15:18:34 +0100
Message-Id: <20261201-pnfs-layoutcommit-reclaim-nfs-testing-v1-0-d2b7dff70c94@noctarius.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWNQQrCMBBFr1Jm7UATxIVXERdJOqkjTVIyU1FK7
 26iy8fjv7+DUGUSuA47VHqxcMkNzGmA8HB5JuSpMdjRXowdDa45Ci7uUzYNJSVWrBQWxwm7UBL
 lPKOns5v6JpKH1lorRX7/fm73P8vmnxS0x+E4vo+Seh2JAAAA
X-Change-ID: 20261201-pnfs-layoutcommit-reclaim-nfs-testing-be4ad2026feb
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Christoph Hellwig <hch@lst.de>, Chuck Lever <cel@kernel.org>, 
 Christoph Engelbert <me@noctarius.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4826; i=me@noctarius.com;
 h=from:subject:message-id;
 bh=JxTiFBVbIqxmA3fAfyJ96TNI9ybC06NewaNi0iHIIRo=;
 b=owEBiQJ2/ZANAwAIAVhbnBNI3YM5AcsmYgBrDtdAbMlY64JB9wvdPkVeyeJI+tHr/8eRb1mTj
 lBYSuff2g+JAk8EAAEIADkWIQS7rwhH2diBc7a5gYtYW5wTSN2DOQUCaw7XQBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDMACgkQWFucE0jdgznjCA//eS4yr/iPKIr7oneKpV5zm04d4+pHUNO
 oFsNJuG0dBoYIv22gkpZ6FzjQr8icJ+oI7BoNPfYxXLRuP6Ni9irhgUdY3vz0WRt2sVrmaMfEGu
 2/YZsysABxI7+DNjKAZnC3y/MEdWpUShXuzSZY4UNCDRD8L89Yv6nWgplxZktVxtBs7fiP0SCOI
 kDH4KfyVOzGQG/gyFU6gOFp84lvEEK0gKYZXqzqchm1QeAcW02eWRPFvNva/KFbsJFf8j5rvAX6
 OjNVpmOFSxOqlbM7S352qhBrfnqP2Zbafk8I2LrIR4r7iBDlTPvS3/ZkZkwlhJOKwpcQznAMVAZ
 TqizFWDy/iro3YJ06CoMz4y3UVOcI6DoOlsyOwmXflPBryP8F3GNcV/BjWesUbY2aS4zjDocPe2
 fIb/ehs/VYodxIoyumEC6BCgmqYKpRr5wVjRY95XeW70BZ52hMk75NpBfnqp77NxmXD436CmKzd
 7VpT9lQlP/PrLOUqMwu3KQkUdkgjtI/TRRLVqp0Ubig7r97MrzlbRVthSnbrq6Kz24aybm9B2ve
 GQz1MLreS+YpVp32DpLgxBze0yQbIWSDsQzbabzUxvWN+Nxdgzk+a1iPX2v/9eXuuUTsmygDWDr
 h2sw76L5O2FQMDhfvHo0Io/JVzTT/HzdKFPMPnjaAJH3BRxkUwRs=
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
slot. Patch 2 retries a commit refused with NFS4ERR_GRACE. Patch 3 adds
a prepare_layoutcommit_reclaim layout driver operation and sends the
reclaim from pnfs_layout_handle_reboot(), before each layout is
returned or invalidated. A refused reclaim is recorded as a writeback
error, so fsync() and close() report it. Patch 4 implements the
operation for the block and SCSI layouts. It includes extents whose
ordinary commit was still in flight at the restart.

The series is based on Trond's testing branch, because it builds on
Benjamin Coddington's "pnfs/blocklayout: report data lost to a failed
LAYOUTCOMMIT" there. With that commit, a commit refused with
NFS4ERR_GRACE fails fsync() with EIO instead of returning 0; patch 2
turns it into a retry. Patch 4 keeps a failed reclaim from recording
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
Christoph Engelbert (4):
      NFSv4.1: encode loca_reclaim in LAYOUTCOMMIT
      NFSv4.1: retry a LAYOUTCOMMIT refused with NFS4ERR_GRACE
      pNFS: reclaim uncommitted layout writes after a server restart
      pnfs/blocklayout: reclaim uncommitted extents after a server restart

 fs/nfs/blocklayout/blocklayout.c |   8 +++
 fs/nfs/blocklayout/blocklayout.h |   8 +++
 fs/nfs/blocklayout/extent_tree.c | 118 +++++++++++++++++++++++++++--------
 fs/nfs/nfs4proc.c                |  11 +++-
 fs/nfs/nfs4xdr.c                 |   2 +-
 fs/nfs/pnfs.c                    | 130 ++++++++++++++++++++++++++++++++++++++-
 fs/nfs/pnfs.h                    |   8 +++
 include/linux/nfs_xdr.h          |   1 +
 8 files changed, 254 insertions(+), 32 deletions(-)
---
base-commit: 3e19991734326332c736e24c9b47b2cffb8f9e42
change-id: 20261201-pnfs-layoutcommit-reclaim-nfs-testing-be4ad2026feb

Best regards,
--  
Christoph Engelbert <me@noctarius.com>


