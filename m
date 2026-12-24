Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080872;
	b=MEnzhgA3E/jMjlHQf97Mls2yx6NSYT+kKxXr6zvKyq92eEQZqnGCrmMcqj0fuGuNTN45
	 7Tnz42/q/xxP21bQ7KxunmFaa+xfjk5YLjugo3+VlLiTf34JADzDUzAZG4Ybv5ecgrbwt
	 11L5TIOH674NOq5wgUhXvGfBXeUh1nOm4wbuUI3/riXiyW3+oPRiz3wHblB7yzNQ8uQwF
	 iMm+cNaC9i89jybilp+avcEy5AKtaRLr2++fbN3GP5SFDH9QYS+IdANmmlCHW2AGFgWbO
	 af7XH1sTNQyhaEXIHCaGll2+avRC5Dga2IJoIK+aT/tBlyoqIljnWTwaathov6omhDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080872;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vytV8qeUwsAi9H3/SI9BvPaC1az7KsGM27v0yt69y48=;
	b=G1DVt1oWw2IPFWnUZzRq8cz476L3bGJj8hkBjc5Tf1x1pGcxcxB9pU621zCn+kK6rE+I
	 G3hVbeqSZXasmZk93Y7aSFnn8we6zA0YRHi9eOQV3tya78WTW442i1p6K7OmLgo1mZnIq
	 mRL9/vdxX6N2Rh9yoFjF2L86MER/1YjgaAanSCxTdyUiWUbuDVh+jvU/EFx/afeNvER1q
	 q8Pyjlzo/fC7ZjTgbsI08GjdxcYzQ1ws5y+qzyVNlBCd7CGTdm9CkTs0YBMF50EfQM+Yy
	 WJ30kxDp+BaOBHGk13X8yQFRc6fgacIBn/6cqLN5HJ4gIx26yytsU5XbXE5kuQTsLkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gh+ZfgGV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B53C606A31A
	for <linux-nfs@vger.kernel.org>; Thu, 24 Dec 2026 02:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gh+ZfgGV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9299F1F000D9;
	Thu, 24 Dec 2026 02:54:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080871;
	bh=vytV8qeUwsAi9H3/SI9BvPaC1az7KsGM27v0yt69y48=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gh+ZfgGVWjC/5Wa24h/HZhBlegw/K7wNFrNy+EVuEHMMVnd4NL4j1RUg32JHM7j0Q
	 9l6fTjWahmwZPCKEi6YSw28RL7zOqMf1u9IsKYDJQmjzLwpxn5VMgHYQPt7WYzwKOh
	 77/8uJDuzYLfpypn/db7JMEPJSDb0fxjT60EiG4B2fAx6dzixJUTLVjwbw5AjyIMwg
	 2jNq+/0z1Hcipes63W+nIjHev5bgYhfy1LLe9NX0AVkrtEJ45a5GdQp79R5112SPEV
	 NlJBIUguHj3tUBd3rK7G/uS7jupip24Q9JooI2VmL05XZ19RFUOvknDpkdVYmkFqaR
	 TmVDXZIxekX7A==
From: Mike Snitzer <snitzer@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>
Cc: Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH 0/3] NFS: report the errors that O_DIRECT loses after a pNFS failure
Date: Wed, 23 Dec 2026 21:54:26 -0500
Message-ID: <cover.1798080623.git.snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <cover.1796732784.git.bcodding@hammerspace.com>
References: <cover.1796732784.git.bcodding@hammerspace.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Trond,

Hammerspace's QA found that an O_DIRECT read of a 1 MiB file can return
0 bytes and no error.  The pNFS flexfiles server returned NFS4ERR_IO for
the read's LAYOUTGET.  A buffered read of the same file fails with EIO,
as it should.  The NFS client loses that error in two places, for
O_DIRECT reads and writes alike.  First, the O_DIRECT completions skip
the error of a failed pNFS resend (1/3).  Second, the O_DIRECT
error_cleanup ops drop queued requests and do not record the error
(3/3).

1/3: A DS READ fails, the resend's LAYOUTGET gets NFS4ERR_IO, and
nfs_pageio_resend() records -EIO in the old header.  Since commit
031d73ed768a (v5.4), the O_DIRECT completions copy a header's error to
the dreq only after their NFS_IOHDR_REDO check.  A resent header returns
before that point, so its error is lost.  031d73ed768a undid commit
eb2c50da9e25, and 1/3 restores what eb2c50da9e25 did, for reads and
writes.

2/3: Moves the body of nfs_direct_write_reschedule_io() into a helper
that takes a list of requests, for 3/3.  No functional change.

3/3: The O_DIRECT error_cleanup ops only release the requests that a
pageio descriptor drops.  For example, a DS cannot be reached, and
ff_layout_read_pagelist() returns PNFS_TRY_AGAIN.  The re-LAYOUTGET
gets NFS4ERR_IO, and the descriptor drops the queued requests.  No
READ is sent, and the read returns 0.  3/3 passes the descriptor to
error_cleanup, so that the O_DIRECT ops record the error.  It also
reschedules WRITEs that a descriptor drops with -EAGAIN.  Before, they
were released and never written.

I wrote this series independently.  Later I found Ben's v6 of "pNFS:
layout recalls and writes that have to be resent".  Its 3/14 and 4/14
fix the same problems:
https://lore.kernel.org/linux-nfs/cover.1796732784.git.bcodding@hammerspace.com/

The two versions are very similar, but they are not the same:

  - 3/3 also records the error of the O_DIRECT WRITE requests that a
    descriptor drops with a hard error.  Ben's 3/14 only releases
    them, so such a write still returns 0.

  - Ben's series has nothing like 1/3.  For reads, his 4/14 records
    a failed resend through error_cleanup.  But in his series, a WRITE
    resend through the MDS that fails still loses its error.

I think this version reads a little cleaner:

  - error_cleanup takes the pageio descriptor, which every caller
    has.  Ben's version passes a struct nfs_direct_req through an op
    that buffered I/O uses too.

  - O_DIRECT reads and writes share one routine to record the error,
    nfs_direct_pgio_error().

  - 2/3 changes nfs_direct_write_reschedule_io() in place, so no
    function moves in the diff.

2/3 and 3/3 carry Ben's Co-developed-by, and 3/3 uses the Fixes tags
from his 3/14 and 4/14.  His 5/14 to 14/14 apply on top of this series
without conflicts, and fs/nfs builds without warnings.

Testing: knfsd's flexfiles layout and a loopback NFSv4.2 mount, with
LOCALIO off.  A test-only patch, not posted, adds these faults:

  - knfsd answers LAYOUTGET with NFS4ERR_IO after one grant
  - knfsd gives the client a corrupted DS filehandle (NFS3ERR_STALE)
  - ff_layout_{read,write}_pagelist() act as if the DS connect failed

A switch in it turns this series off, so one kernel shows both
results.  Each test is one 1 MiB O_DIRECT readv() or writev():

                                          Without this    With this
                                          series          series

  READ: DS READ gets NFS3ERR_STALE,       returns 0       EIO
  the resend's LAYOUTGET NFS4ERR_IO

  READ: DS connect fails, no READ         returns 0       EIO
  sent, re-LAYOUTGET NFS4ERR_IO

  WRITE: DS connect fails, no WRITE       returns 0,      EIO
  sent, re-LAYOUTGET NFS4ERR_IO           nothing written

  WRITE: DS WRITE gets NFS3ERR_STALE,     EIO             EIO
  the new LAYOUTGET NFS4ERR_IO

  No faults: 4 MiB write, then read       data OK         data OK

Each case ran 4 times, with the same result every time.  Successfully
tested both with and without Ben's 5/14 to 14/14 applied.  The test
kernel was v7.4-rc7 based, with your nfs-for-7.5-1 merged.  The files
that this series changes are the same there as in your linux-next.
The -EAGAIN reschedule in 3/3 is not tested: knfsd cannot produce it.

Thanks,
Mike

Mike Snitzer (3):
  NFS: Restore O_DIRECT error reporting for a failed pNFS resend
  NFS: Factor nfs_direct_write_reschedule_reqs() out of reschedule_io
  NFS: Report O_DIRECT requests that a pageio descriptor drops

 fs/nfs/direct.c         | 69 +++++++++++++++++++++++++++++++++++------
 fs/nfs/pagelist.c       |  6 ++--
 fs/nfs/read.c           |  3 +-
 fs/nfs/write.c          |  5 +--
 include/linux/nfs_xdr.h |  5 +--
 5 files changed, 71 insertions(+), 17 deletions(-)


base-commit: 089be476fb959ce5a348be492fbb8b707e976f7e
-- 
2.52.0

