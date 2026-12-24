Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080873;
	b=rmSZsFha0VvtfVA+gShc41AZXcwZSGBKG1nOYmehVVou4U2Mc8NmzJj6urxdFFFgmcDD
	 iMsMUiGj0Qc3OI7iwwPZmoD8uFJBc1yzY2Mg6sjw30JlUsEM1TWvJL2S6ZtDr9lsDs8Or
	 PXP3fixOngBMFi77cTJmoJQkd+kYDkvkuuJLa+FOfO7V0a2vJt5qUTGcoHDHKWbtudoZJ
	 fr64YVz3PveJFBcgu4GTKXFiESYHpmbnS+9oFykRS+ci2O8trGZVwcTVDfWopBfNXfCBH
	 wUPtvsbUN7iHIJ4qQZEQKd2UAe85rsQL9aC/TEV7fGE44M3hv4YJpxqeCG/8Lz+P+Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080873;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=H4KGWK8WpUcwT+mHJCIwIuBPFD0Hhby/hqCN5qtJg1A=;
	b=YHzPj3oERv/QvUN3XE8aHWv7SG+YmrJtBE3dHGjZ17j+S1jGXKbjP/JV7SW1ihmEiMj7
	 rdx98M6hAyQ7siCNCtPAiau25CPbPKckfZ+c02JVPlXb0Qde3snX913yg3P4/APwIazGa
	 PIOrUCqmwp+KgRRKmyZABfI/jYOYEKoOTSXF8TuJ5fJS710Dfh7px1+0R17QoPtYztngM
	 8IPoYSJdMq1fAM5qHdf2Xjtq3xjZVoKisF61YltgZ38AdDKLsTkB4tc9URe8qpz14bjaH
	 SVUl13PDWmgjQFn7xp7hgWFOvajPL2T6RBIlhF0PUgrCyq+0QO9TLPZwHVFDjJW7KtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzbjvMdU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0169606A31A
	for <linux-nfs@vger.kernel.org>; Thu, 24 Dec 2026 02:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzbjvMdU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D20C51F000D9;
	Thu, 24 Dec 2026 02:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080873;
	bh=H4KGWK8WpUcwT+mHJCIwIuBPFD0Hhby/hqCN5qtJg1A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YzbjvMdUR9BbfZmAITGcNa03yf8vSh8EvvDIQuPiUqH4J+xXJuEIly+wUgXl/sUbg
	 c8xxTdRAzzBW0GtrWu2ZNzz/5fPzGYACE5x21Fgc8QlEKyA05pyzT8WB10Yea8RSw5
	 tX8t/lQhZUjjEdWT5hc0DeNHyvFR+2q4moIJnqihGZKhGC8f83WCK074Z+DrWTgNqJ
	 d62nem29wKbC55tCx3V+m56Sly0ACu+xxlL6OabWpDB5oxYqtrO3hLTaIOpK7ZuIOv
	 ChqyvhW5MR8K0LvlWfLil8IV/kh2NoHp2mAFzx1WKo7be0xVIVYXttjCT4vgwQ3OxF
	 oI/8eYJKT9ynA==
From: Mike Snitzer <snitzer@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>
Cc: Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH 1/3] NFS: Restore O_DIRECT error reporting for a failed pNFS resend
Date: Wed, 23 Dec 2026 21:54:27 -0500
Message-ID: <9ab9f8691b52e397a831dc360832da02dd0a6fb7.1798080623.git.snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <cover.1798080623.git.snitzer@kernel.org>
References: <cover.1796732784.git.bcodding@hammerspace.com> <cover.1798080623.git.snitzer@kernel.org>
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

Commit eb2c50da9e25 ("NFS: Ensure O_DIRECT reports an error if the
bytes read/written is 0") fixed O_DIRECT losing the error when a resend
of pNFS I/O fails.  nfs_pageio_resend() records the error in the old
nfs_pgio_header, and nfs_direct_read_completion() and
nfs_direct_write_completion() copied it into the nfs_direct_req before
returning early for an NFS_IOHDR_REDO header.

Commit 031d73ed768a ("NFS: Fix O_DIRECT accounting of number of bytes
read/written") moved that copy into nfs_direct_count_bytes(), which
both completions call only after the NFS_IOHDR_REDO check.  Since then
the error nfs_pageio_resend() records is dropped again.

It is seen with flexfiles.  A READ to the DS fails, or is aborted
before it is sent.  pnfs_read_resend_pnfs() sets NFS_IOHDR_REDO and
resends, and the new LAYOUTGET fails with NFS4ERR_IO.  The O_DIRECT read
returns 0, which the application takes as EOF, while a buffered read of
the same file fails with EIO.  Writes resent through the MDS by
pnfs_write_done_resend_to_mds() lose the error the same way.  The failed
header is not always the last one of the request.  Then later headers
still advance dreq->count past the range that was never read or
written, and the short result is reported as complete.

nfs_direct_read_completion() and nfs_direct_write_completion() already
call nfs_direct_count_bytes() for a header whose READ or WRITE RPC
returned an error.  nfs_direct_count_bytes() records the error in the
nfs_direct_req and ends the request at the start of the failed header.
Now also have them call nfs_direct_count_bytes() for an NFS_IOHDR_REDO
header when NFS_IOHDR_ERROR is set.  Only nfs_pageio_resend() sets
NFS_IOHDR_ERROR on such a header and has already moved the pages off
the header.

Fixes: 031d73ed768a ("NFS: Fix O_DIRECT accounting of number of bytes read/written")
Cc: stable@vger.kernel.org
Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 fs/nfs/direct.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index a3c6e8f4ea06a..16eb95196658a 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -304,6 +304,8 @@ static void nfs_direct_read_completion(struct nfs_pgio_header *hdr)
 
 	spin_lock(&dreq->lock);
 	if (test_bit(NFS_IOHDR_REDO, &hdr->flags)) {
+		if (test_bit(NFS_IOHDR_ERROR, &hdr->flags))
+			nfs_direct_count_bytes(dreq, hdr);
 		spin_unlock(&dreq->lock);
 		goto out_put;
 	}
@@ -776,6 +778,8 @@ static void nfs_direct_write_completion(struct nfs_pgio_header *hdr)
 
 	spin_lock(&dreq->lock);
 	if (test_bit(NFS_IOHDR_REDO, &hdr->flags)) {
+		if (test_bit(NFS_IOHDR_ERROR, &hdr->flags))
+			nfs_direct_count_bytes(dreq, hdr);
 		spin_unlock(&dreq->lock);
 		goto out_put;
 	}
-- 
2.52.0

