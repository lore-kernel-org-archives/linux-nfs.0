Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474834;
	b=RK5vP02skcHRpZvQQWceh92zywWp3AYk8Rmhg9+RbtmRpDLQLBlDX84rtryDizMFr208
	 xr6CXdBpptXMgHs3+awB/Day45s6znJmW6md0VdtPhwxpUBEs3D5lbVjPwbnhRBpy2afe
	 j4yaGWCHG1t43p3g52vX4PXXTbP9h1m7gg9wLmLw7Wenwszk5l0uQUC7knphjbzr+rOdY
	 HGesaf/gxfOZFL/dG6KrYBza8zwmvHz7sUmE8+LCtFsiBdOOcepBo8P0Ku6jhszOH0Ke8
	 GtazASL9zxHL6H4bHVTlBrUucLKAGi4l54AxPZAf/x5ofvB/1slYD4yrzDgxnJSkVIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474834;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QIsm46de8s3IAdws9z7XZdDEpxIEQ85+lKplCjxQBk4=;
	b=NzMmetw9L1NDOAagfqXGlI8pZWRjjmXE4PgvFdcE61jK1SnVGRWbg2hQbVwPmS3n9cYm
	 rHbjetVqFMPoZHUI4hVWG4ovbfoa+8B3fdn1tfSoSC0RgJpYB9i7RyUM4R0nWUNtgeaGQ
	 TLzDth/VabeAwvxbp/APBi3NzUoYT/03DxKKckhcDm2Gl5eYlVlUqh8Wg/FlR0dogs+K5
	 8w/ujNFwGTCyH/JNH0YUyQ91nKKE02EdT0vKBvq7CulTY7wPAO3/yzopWpYNV/wxe8e+U
	 uXlA++tf+aszIjaljA25jRm7TspRHAWspiCoRjBWTs98v2/kNOWbR9XmbdcDcd1eE+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnxF2Hda;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA88B606A32C
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 02:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnxF2Hda
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CBF71F01568;
	Thu, 17 Dec 2026 02:33:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797474834;
	bh=QIsm46de8s3IAdws9z7XZdDEpxIEQ85+lKplCjxQBk4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jnxF2HdajO2uqiFuK9haw9YQhLRBJyWC30/uxXEodCJJ/lCSSaG13y68kGVwBKg1w
	 DlsjaoFvAODNZzl4PQ9eHIcIYrgVTiy6hI1QZGMUiTqaPf8Cm3EuLJBNrlfGAxb44t
	 LRmuBz8RXOudlLIK4fyaRdZEzkj3AYlp0A/dVkXLHsM7e6mhakGZ2A209cgHmlsvHa
	 jfeeGtQVz7sPRaTEFI15uAdgSulByf/5gMpc94KP8jrgdbQE714IEcKAcfYstFMliA
	 ppjLvdxgm5U7wEXmwkBTBaWuOTAkfrxbtr65A71uHp2BIaBRx7YZEBlcCGZ6BIZbUN
	 ZNd8lyblDD/AQ==
From: Mike Snitzer <snitzer@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>
Cc: Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH 2/2] pNFS/flexfiles: restart a write that the NFSv4 error handler retries
Date: Wed, 16 Dec 2026 21:33:50 -0500
Message-ID: <20261217023350.74607-3-snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261217023350.74607-1-snitzer@kernel.org>
References: <20261217023350.74607-1-snitzer@kernel.org>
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

ff_layout_async_handle_error_v4() returns -EAGAIN to retry an I/O, for
example after NFS4ERR_DELAY or a session error.  Unlike the NFSv3
handler, it does not restart the task.  ff_layout_read_done_cb() and
ff_layout_commit_done_cb() restart it, but ff_layout_write_done_cb()
does not.  The client then does not send the WRITE to an NFSv4 data
server again.  nfs_pgio_result() returns early, so the write ends with
no error.

Over RPC, the verifier of the failed WRITE is zero.  A subsequent
COMMIT finds a different verifier and the client writes the pages
again.  LOCALIO sets the verifier and its stability before the local
write.  After a local error that maps to NFS4ERR_DELAY, a FILE_SYNC
write ends as if the local write succeeded.  The client releases the
pages, and the data is lost without an error.

Restart the task as the read and commit callbacks do.

Fixes: d67ae825a59d ("pnfs/flexfiles: Add the FlexFile Layout Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 fs/nfs/flexfilelayout/flexfilelayout.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c b/fs/nfs/flexfilelayout/flexfilelayout.c
index 09b5f8c8257ac..671d06b035549 100644
--- a/fs/nfs/flexfilelayout/flexfilelayout.c
+++ b/fs/nfs/flexfilelayout/flexfilelayout.c
@@ -1982,6 +1982,7 @@ static int ff_layout_write_done_cb(struct rpc_task *task,
 		set_bit(NFS_IOHDR_RESEND_MDS, &hdr->flags);
 		return task->tk_status;
 	case -EAGAIN:
+		rpc_restart_call_prepare(task);
 		return -EAGAIN;
 	case -NFS4ERR_FATAL_IOERROR:
 		task->tk_status = -EIO;
-- 
2.52.0

