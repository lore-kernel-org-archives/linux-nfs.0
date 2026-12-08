Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702759;
	b=udI1/x1jxvPG/NOzdXmNfFrVezx3cInkGjWrl7rqo7qvV7BnGRHZJwOJE3sdtPhXNeBZ
	 OurYoWNcHKHYa+r/7nXji2vQhzqU0z13BtIDkVmmzXjg/RuyRxIWr14QaCdm6/PK9zalW
	 6PmYvyDNMKGXv4gtqBxJriatE4BagdvLfkhiOy+VKwqACNdMVUcwlhivM2xiKIMBKQri/
	 X9P8I1SfZPXzWD31eWttt9v21pFH0p6YOsw0xgso4f8/Cue4ueVUe73PsCImDvkfSHUU6
	 lk38R6bcCj9IYA5nl9P9S8DvmLTIg3fP2ayFCxaXNZi79/fBBVaVkCiOM4LODjOsMow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702759;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MEKMHMEnsQGEURdiw1EhepIgChtJDHIS/r3gCQ7rX2Q=;
	b=mNunMryz8NyZZsf8DeEjx4HyUCrH9mWbi0GyRe7bJ3pNZ6KwE7Yb9l21usYlgtA+gWq4
	 skFEHOFSaKALVs1LVq6GVL+y+SFf/rP0XCghY+5V/Z4egKpyqydwjkldlAost9KBhNlmq
	 e+EwoIIoCJBYrz7KmYd0G8LjcYU38OnLlVBOf16BC+WChFIVsWFnKfMBCDoUWOER4kv1m
	 QpksUovrD04mRxgDRN4I9Fg3JRBD5tPwEtSPggKT15pm0mU5O0Zp1dOQkyYvNRqAnRE4e
	 DyV5VUlzjZPB5Im4KgLD7huPuD08e1PbzdI42OlkpqwlJoOcQ+tSoVZN8gk8aAyHWfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBxzESo4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53132606A689;
	Tue,  8 Dec 2026 04:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBxzESo4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C047C1F00A20;
	Tue,  8 Dec 2026 04:05:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796702759;
	bh=MEKMHMEnsQGEURdiw1EhepIgChtJDHIS/r3gCQ7rX2Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eBxzESo4+6cAga7+lR0X56IXOd2NMZLsB180aFOqj6gjbuMwOqX+uvR8xaECsZdDN
	 rxin5Z1xDXXKvcf87yyjfIYIutbC+QU9fzvUf/Rfe3JbJTJwSCbnUCm4MWxxAZvs+e
	 pAgvIRDggELg5swF/dvo5I/kIfYGhek0uW6OZUj9ms9z0+7+rPh8TH5JmK1OTrb6MS
	 r6/D/gD5zM1Cw5iz93zSpWfMuRXRBIQedpOiamYmc/gEdZlWGlUkU3nPjfFZpzCcZR
	 KBCyNq85o3Ny9I6k8wvgD+jfBLtuCo1y8gYNkIjYT2gSSTNqfqyARdor+xAJ5nkNqJ
	 Hw+on+k+vVpQA==
From: Mike Snitzer <snitzer@kernel.org>
To: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	linux-nfs@vger.kernel.org
Subject: [PATCH 5/5] NFSD: do not kick DONTCACHE writeback for a WRITE that NFSD syncs
Date: Mon,  7 Dec 2026 23:05:46 -0500
Message-ID: <20261208040551.94273-6-snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261208040551.94273-1-snitzer@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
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

NFSD splits a misaligned direct-mode WRITE into a direct middle and
buffered DONTCACHE start and end segments.  For a split WRITE that the
client sends as FILE_SYNC or DATA_SYNC, NFSD takes IOCB_DSYNC off each
segment.  It runs one vfs_fsync_range() over the whole WRITE.  Without
IOCB_DSYNC, each buffered segment kicks DONTCACHE writeback, for folios
that NFSD's own sync is about to write.  Set IOCB_DONTCACHE_NOKICK on
the DONTCACHE segments of such a WRITE.

Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 Documentation/filesystems/nfs/nfsd-io-modes.rst | 3 +++
 fs/nfsd/vfs.c                                   | 5 ++++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/Documentation/filesystems/nfs/nfsd-io-modes.rst b/Documentation/filesystems/nfs/nfsd-io-modes.rst
index 28235eceb0c7d..3f96524c686a0 100644
--- a/Documentation/filesystems/nfs/nfsd-io-modes.rst
+++ b/Documentation/filesystems/nfs/nfsd-io-modes.rst
@@ -197,6 +197,9 @@ Misaligned WRITE:
     above. Set it to N for a workload that reads back or rewrites what
     it just wrote.
 
+    A split FILE_SYNC or DATA_SYNC WRITE does not kick DONTCACHE
+    writeback: its own sync writes the segments back.
+
 Tracing:
     The nfsd_read_direct trace event marks a READ that NFSD issues as
     O_DIRECT. It records the offset and length the client requested.
diff --git a/fs/nfsd/vfs.c b/fs/nfsd/vfs.c
index a990c76dce0fc..fb1e83ec4cdfd 100644
--- a/fs/nfsd/vfs.c
+++ b/fs/nfsd/vfs.c
@@ -1556,7 +1556,8 @@ nfsd_direct_write(struct svc_rqst *rqstp, struct svc_fh *fhp,
 	 * Sync a split WRITE once, after its last segment, instead of after
 	 * each segment that carries IOCB_DSYNC. A single segment keeps the
 	 * flag so a direct overwrite can complete with FUA instead of a cache
-	 * flush.
+	 * flush. The sync writes back the buffered DONTCACHE segments, so
+	 * they do not kick DONTCACHE writeback.
 	 */
 	sync_flags = kiocb->ki_flags & (IOCB_DSYNC | IOCB_SYNC);
 	if (nsegs == 1)
@@ -1565,6 +1566,8 @@ nfsd_direct_write(struct svc_rqst *rqstp, struct svc_fh *fhp,
 	*cnt = 0;
 	for (i = 0; i < nsegs; i++) {
 		kiocb->ki_flags = segments[i].flags & ~sync_flags;
+		if (sync_flags && (kiocb->ki_flags & IOCB_DONTCACHE))
+			kiocb->ki_flags |= IOCB_DONTCACHE_NOKICK;
 		trace_nfsd_write_direct(rqstp, fhp, kiocb->ki_pos,
 					segments[i].iter.count,
 					kiocb->ki_flags);
-- 
2.52.0

