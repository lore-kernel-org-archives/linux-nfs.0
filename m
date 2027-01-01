Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798812339;
	b=FrtkdC++YMhwZS4Zc5mclnFnzwE3WJ34xXEGZE5QnK7ZOGtmLooNRQMR/e3OPOhXqCVX
	 t0nX4bv+sb+BRFjvXO27K9fXSlC6rmYLy6njqjyvoygPzF20Nv830xYGbfPesEXEMwUgG
	 +ieqKSC6Tqdj9ZOmr1t3rWmYk6ksQnylQH3xKTwmcDKxYnfzPQZF+OaUNK9UpZs34ugqp
	 4t/TsZKcwth2kNlDAH1LeBMryBs/T+wU1oFOPcoLorIYi+mlf+aWOHHGa1gauEqOwMJqk
	 BBObDO1Ku6naVsj+BTBG+QgkRrcDF2NYG8rmj2ILxoBnhZs8hmB7PEpS50XwlXNiXUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812339;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sSMkSLzS/SfLDviLbH1ClZgpcVlIX7S2eKwMxDZfaKw=;
	b=iQeU5gGGoPj+ISFf1MmL+vxGp3Bi5ef3Sbv7Wu6CAEgZp8o5zd5wZslhyfl5cOyq+t29
	 /Q5oyv4pLbSjwxbBZvu+iO3wCVaZ7VKnAFADgCZZGg8FpRKcW1TYYnjXeTgqtUTm5UQst
	 KFrmRBx8S9cRftipmMSqO3oA7X++Ff4wpS4MJIcagw1/kQpcyU3x2327a4HHuJVNB/ek6
	 46p0/gsKj3Y3XPUoakZgt1uPb6exTZD5cmqgTc1GpX99HdKnxNo3GcaRtZrsxaf/vP2RD
	 zGd5RoPjXSiIEBcsfogQCxZwr0q143QNQ287Q9xDcDO8RV1qOIaBTavE2AJ8WjC4oSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0tdmnH1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54497606A691;
	Fri,  1 Jan 2027 14:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0tdmnH1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798812339;
	b=DsXjM4EpAf85CZ1ME3+557u2oHZpZKLsjlI5M9+Z+Z8ubfHvMhmno5HY/2F4lU9F7V6Q
	 BT/Eu2wfec0MVqJ9qfogwSYFqgmUlge8qKNQGfA1N+pAhmsaRIzkTXIJmRAk9yYmY8Jlq
	 fHZhZzRqERR1kL/nJfryAmGtVx6sa/DQsI7cplLr2fagzL6NgmwYsi8m+hdMyLpkbTcRa
	 zS6kMAIKAARe+QOF20/vH6Q1kxE6g+yKYB8FZ8heNH+HjwOxeDN7KpcWE+TpGjvzYULid
	 JCyIMRJnm3SedTwx5yAGQhBjp2b2NLP2bR0R8Y7gDRwpse5OO+r2+tOLKcAh481vefA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798812339;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sSMkSLzS/SfLDviLbH1ClZgpcVlIX7S2eKwMxDZfaKw=;
	b=lWwnUTt+1EDCVnxfexf0NfpYdfvABDe/eaAZS/g6poqcMpZboqERg7jr5KuuboPRP/7y
	 LLPsLMHeFqo5z5YwZi+6VnhTiDeqkJm3FFJC4fA93j9XQIzyNP7sbAyBn12c0z9i/FWOx
	 hnZnp0qH8rFXAk23vtAlc+zbNB4z3adyIo1jXJsYIuAhIdGrnt3LLQhVosyeKKDE05o6K
	 llA/hGBUOq/BbP8FZe2XiYcuiKwWGUL6vqmpF3VTIMZvRyjYoyC/ScNo8IdEYkm3M3mPh
	 nEjvy+0kHd0cbMuE6Cz0WS2zroDe58NYk4Npt30z5iQ4reRliabw9RACEn1PSMz//rA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 87B9A1F000C4;
	Fri,  1 Jan 2027 14:05:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798812339;
	bh=sSMkSLzS/SfLDviLbH1ClZgpcVlIX7S2eKwMxDZfaKw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=P0tdmnH1q2cq642FDuN3sGTVLuqS8lWYDDaAYwnZmIMVO1dvL1aO7+w1fNHwQURnW
	 JHoJaPyyhAbnMvmjBr9uYkywWAX/j5G9GtElTG5rsAR+WFXKWJgFrZNNr45dtKMv5Q
	 3ZUmiXfsy+liggcG2FDL746cxhPC6b2TfJN3B30q1wM3Gckcgvtxv8rKPbJ+4Dl3j/
	 VNpEa+yunJgcykQ7dKy47WlJEhKbIlRIsdzNgGmGm5+/VpSXU5fZlXkWTzny7z7EVz
	 rOvYdePhCLxcU+0qOSx22bXJ/J2TnDfee+irLFJbYA42W6E2+2FWI3YPE6DfIfYTXA
	 dh2tbCOOv9ZGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 16C53550B8;
	Fri,  1 Jan 2027 14:05:38 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 01 Jan 2027 23:05:37 +0900
Subject: [PATCH v4 2/2] xfs: refuse a pNFS layout over delalloc past EOF
 without a warning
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
Message-Id: <20270101-xfs-pnfs-delalloc-eof-v4-2-60e8e2cb3dcf@samsung.com>
References: <20270101-xfs-pnfs-delalloc-eof-v4-0-60e8e2cb3dcf@samsung.com>
In-Reply-To: <20270101-xfs-pnfs-delalloc-eof-v4-0-60e8e2cb3dcf@samsung.com>
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: "Darrick J. Wong" <djwong@kernel.org>, Dave Chinner <dgc@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Josef Bacik <josef@bacik.io>, 
 Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, pdaejun@gmail.com, 
 stable@vger.kernel.org, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798812335; l=2534;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=jjJ8/BvVVeWeT67oJlIPodPrleR1+AZsF5uZOmLG9+k=;
 b=ojzNukGUyRwn8ageGxCwXACzIsU7GdskK1W59HtFpirD4LJpb9MBRBhgTOG8MuN1E9Po4YaPX
 qIA2bo63SicDd3NBTBdIQWZEx3pspUT1LY7S4Gp27XCa+t/h4pVSc4V
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Writeback can leave delalloc blocks past EOF when no free extent is as
long as the delalloc extent. nfsd refuses a layout over them, but with a
WARN, and XFS debug kernels hit an assertion.

Return -ENXIO to avoid both. A write LAYOUTGET still marks the inode as
preallocated first.

Freeing the blocks would give out a layout, and a folio cached with the
old EOF could then overwrite the client's append. Other layouts past EOF
still have that problem.

Delalloc inside EOF is a bug, so keep both warnings for it.

Fixes: 527851124d10 ("xfs: implement pNFS export operations")
Cc: <stable@vger.kernel.org> # 97bdbf2613eb: xfs: fix use of uninitialized imap in xfs_fs_map_blocks error path
Cc: <stable@vger.kernel.org>
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
xfs_free_eofblocks() would lose the append in the same way. It would also
free allocated blocks, unless the inode is marked as preallocated. A
server mmap store can need those blocks after a direct append. That loss
also happens without pNFS and needs its own fix.
---
 fs/xfs/xfs_pnfs.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/xfs_pnfs.c b/fs/xfs/xfs_pnfs.c
index f278969caa..54f4bcf043 100644
--- a/fs/xfs/xfs_pnfs.c
+++ b/fs/xfs/xfs_pnfs.c
@@ -223,8 +223,6 @@ xfs_fs_map_blocks(
 				offset_fsb);
 	seq = xfs_iomap_inode_sequence(ip, 0);
 
-	ASSERT(!nimaps || imap.br_startblock != DELAYSTARTBLOCK);
-
 	if (write && (!nimaps || imap.br_startblock == HOLESTARTBLOCK)) {
 		if (offset + length > XFS_ISIZE(ip))
 			end_fsb = xfs_iomap_eof_align_last_fsb(ip, end_fsb);
@@ -259,6 +257,23 @@ xfs_fs_map_blocks(
 		if (error)
 			goto out_unlock;
 	}
+
+	/*
+	 * Writeback can leave delalloc past EOF. It has no disk address, so let
+	 * the client do its I/O through the server. Delalloc inside EOF is a
+	 * bug, so leave it to the warnings below and in nfsd.
+	 *
+	 * Test only after marking the inode above: without the mark, blockgc
+	 * can free allocated blocks that a store through an existing mmap needs
+	 * once a direct append has moved EOF over them. That problem does not
+	 * need pNFS.
+	 */
+	if (imap.br_startblock == DELAYSTARTBLOCK &&
+	    imap.br_startoff >= XFS_B_TO_FSB(mp, XFS_ISIZE(ip))) {
+		error = -ENXIO;
+		goto out_unlock;
+	}
+	ASSERT(imap.br_startblock != DELAYSTARTBLOCK);
 	xfs_iunlock(ip, XFS_IOLOCK_EXCL | XFS_MMAPLOCK_EXCL);
 
 	error = xfs_bmbt_to_iomap(ip, iomap, &imap, 0, 0, seq);

-- 
2.43.0


