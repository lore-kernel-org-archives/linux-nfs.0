Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798624057;
	b=4J66Twrvy8ZbffCMxc2rDW0r+L0hAC+ZTmjbeTVGIYi2ajjsfnzAGg//Oo9id7j3CLav
	 mWFIfOQYUk+27E++W/ZYbQdu7C0BuEDi3z114fPPYDbCXRMZd7HYTJjepP3xNa/QLp6C2
	 /8YSsHewIY7cdei2Rw1kmpzQnGH0bHdSFmPkXhzp4R4Jl398boGuUGeA77MbZgopLN2yI
	 ch2DZO/Ld2cOk92j2lIvrcm9s74PSCPA/4gEdl4HIjMLrEcBFiadSgSe/1BkpdBpknG5P
	 c5XZetEJyReYQm6ax+0uKsJdb+VzqA7SSPqe8bEUf0wzMYXKv1Oj04xcpPdFz27w7sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624057;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p+N6DAuw7wGt5HBqM1EmP7Wj0XeFusybbVzXMBik1Uo=;
	b=Q0sklWM0fE6tpPyxZtU+jpoecmhDEN4H0lnwqNAGbsYufoMBZs8tCP1W6XFE8olhTx9B
	 SiulGM5mVp8FQjESR2ye8l8wRDM3GCA7lIwNzX/Vepvi0AdJoEBMbTg+bpW3KNBLG0+Oz
	 k0BY/1hTuEShz6DtxWZgGX+v/VH4kUwF7Tt2AIKCQqc/gEYRZUgjauCYviOMyCP18OENw
	 o9qHQ3INHUbBq7BqZuhA5cX3DN1Chk9z0UIU7CB4/1RlT3ZgcKULNwcP6ezSaSSozM/SI
	 w6bDpIhJihTL51r0UFw3GpX2DupnoZO3iL3AvSXfH+opAyi2Lk5AoIay03jdNmi9/8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwYyU7tP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712D4606A6A6;
	Wed, 30 Dec 2026 09:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwYyU7tP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798624057;
	b=MJt1ZfP6clbJ1Gcwns6pt57sSc/0b/vy/tOVA8K6+5/G8QMx8GqRlswi4JQ9DA86ubbP
	 d0Ri1LCMGAOK9WAhPbB+QCLkfHxbNjPm3+fKToAa6kL4wzZZgou6fenzVQ6vdEcSTYE6R
	 L44U/7BvYpXgPXcCxNblP+ZP5kB5h4dmsPtyW+1qOASvs3/tfQE2ol8GrmdbMojECr2ct
	 n5X9DyqPxwUW81dcK6CYM359pw4HWMJII7PXrQMiWWoFxg9ytxU18F5A4b9lQ7Om1jBMT
	 ptASew4qMKncuWOHjj9xM7SBIQimcuVxW0znZnYSsoLXbaB6Qp1DRxFF+K2gv6S0kxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798624057;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p+N6DAuw7wGt5HBqM1EmP7Wj0XeFusybbVzXMBik1Uo=;
	b=MeGeeUWsomxsel+L1Qled3w6JmNAyIt6MXfPhun/YiTJeszW8I/r0/bI5/6jaDmiAa+B
	 mkcx27+GKNM766nkdHYK722CzDZD45Kc4cgXHUOTbqpcLIVOBdKbY2AaRGjKpDEZz/WxD
	 RwVsQYts4oGyYrFN0XiJcB0UujJShtrJeZsY2ibE+ggMMfMT8zUDkngRM4RASYoTyTErl
	 50aJazlAvoopgyWBE134vzYqmZeHgq72a6pWOWJEV7idOVptBpHzyWCnJWKD77dL5CMxe
	 OJtGNC1SJAGWRRw5Lcxofb60zQkCQtVpqymTBx7qPLx+gElfaulCw6Le8mP7GbpzyZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B7C1D1F000D9;
	Wed, 30 Dec 2026 09:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798624057;
	bh=p+N6DAuw7wGt5HBqM1EmP7Wj0XeFusybbVzXMBik1Uo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mwYyU7tP7i41KHfLzjMJO2nqc7jCqyI3JnYGxd5j0qOzuYPOHEMViCGT/VzHn3RZg
	 wSrNZ93da3f/t8V5lVOsMnPfLr0pDUGnpkJDQlk/a6Q3T3wmrG0o0Y/WfDgf6MmiFI
	 e5HutXe3oakhVovGQCDd1dgwUP58TkFgvdLhTH0z3FH/2DK5wXqrJFuisMrUrA/ICV
	 79mBKVqYBZrTXktGvVw7wQ5Ks2ro9mAF0clWuq2bdwwe6LNGxdwDd/pv+pxpp7i8vU
	 vZiu1f5V+ysm/EvhJh2Dxl/oxVAo6aAlEpHzV5myEEY0Uh9VWEXAlOwC5TQqNGkbD+
	 4xTVJ8sVSkXmA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4256558A8C;
	Wed, 30 Dec 2026 09:47:36 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Wed, 30 Dec 2026 18:47:35 +0900
Subject: [PATCH v3 1/4] xfs: wait for direct I/O in the pNFS layout
 operations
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
Message-Id: <20261230-xfs-pnfs-delalloc-eof-v3-1-c04e646b0abe@samsung.com>
References: <20261230-xfs-pnfs-delalloc-eof-v3-0-c04e646b0abe@samsung.com>
In-Reply-To: <20261230-xfs-pnfs-delalloc-eof-v3-0-c04e646b0abe@samsung.com>
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: "Darrick J. Wong" <djwong@kernel.org>, Dave Chinner <dgc@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Chuck Lever <cel@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798624054; l=2207;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=US+wmYFvvqjP5/v9yNBEPlyzH7deEdbD9EYMTey4MG4=;
 b=b3GPMg9xREj3qVt/Qw7r/k9fnVJ1XTHWrhzZUI82YIDPu3zfZw4qNj7iuVYNi7h7CqDAZlvnp
 U5l2inmXIxZCfBJ2Iw5Xg+FH5daNC4nNsfdpdmKGzCj/Q1ZQSmmiu9e
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Async direct I/O completion converts unwritten extents and moves i_size
without the iolock. A READ layout can then describe finished data as a
hole, and a LAYOUTCOMMIT can move i_size back over a finished append.

Wait for direct I/O after taking the iolock, as fallocate does.

Suggested-by: Christoph Hellwig <hch@lst.de>
Fixes: 527851124d10 ("xfs: implement pNFS export operations")
Cc: <stable@vger.kernel.org> # 23ba20ef280c: xfs: take the invalidate lock while mapping a pNFS layout
Cc: <stable@vger.kernel.org> # 855abf2cf8cd: xfs: test for realtime and reflink under the pNFS locks
Cc: <stable@vger.kernel.org> # e735d7fcc69b: xfs: take the MMAPLOCK in xfs_fs_commit_blocks()
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Tested with pynfs and delayed I/O. A READ LAYOUTGET during an async
direct write returned NONE_DATA. It now waits and returns READ_DATA.

A client that had not answered the recall committed blocks outside its
layout, and a readahead in flight made the LAYOUTCOMMIT wait after it
had read i_size. Without the wait in xfs_fs_commit_blocks(), 423 of 888
finished writes lost data past the new size. With it, none of 704 did.

nfsd samples i_size before it calls ->commit_blocks, so the LAYOUTCOMMIT
reply can still name the smaller size. I will send an nfsd patch for
that separately.
---
 fs/xfs/xfs_pnfs.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/xfs/xfs_pnfs.c b/fs/xfs/xfs_pnfs.c
index de7b8ac884..06b5a49997 100644
--- a/fs/xfs/xfs_pnfs.c
+++ b/fs/xfs/xfs_pnfs.c
@@ -159,6 +159,9 @@ xfs_fs_map_blocks(
 	 */
 	xfs_ilock(ip, XFS_IOLOCK_EXCL | XFS_MMAPLOCK_EXCL);
 
+	/* Wait on dio to ensure i_size and the extent states have settled. */
+	inode_dio_wait(inode);
+
 	/*
 	 * We can't export inodes residing on the realtime device.  The realtime
 	 * device doesn't have a UUID to identify it, so the client has no way
@@ -327,6 +330,9 @@ xfs_fs_commit_blocks(
 	 */
 	xfs_ilock(ip, XFS_IOLOCK_EXCL | XFS_MMAPLOCK_EXCL);
 
+	/* Wait on dio to ensure i_size has settled. */
+	inode_dio_wait(inode);
+
 	size = i_size_read(inode);
 	if (new_size > size) {
 		update_isize = true;

-- 
2.43.0


