Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080874;
	b=k1T5ieyVpbdhx2GtdRZDJqgdCMdi8hY0egYF99J4DTmonNJqlRSsOr9aMJUWl4LaMmHH
	 k7bNxFyXJJ2GlIuiNPOkBXqrMhVDRgzZnvceylSz14G5ue/dJOJ4yqvLxWz76Cpb9ySp8
	 dCi4AnR+045MVF+Ns8o2sVFJgV6e9PyG420+5HlLi42g59lQ6/O6POAvbYVaknbtddhla
	 2RvscF1TfIPQ10/IvlPyPu7rJGcxvD61ztaE2q7XG8BAldwaxdQjiwqAL5okZ+UsTqjjK
	 wEPDwyqfw+0L1QB2GP5Ly2t6PcAsQmRabtM3QQVqdPxdpJ0FX+iDJ0OsPIWkV5fn8bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9ENYNzSD1CNF2Mnm5801LIldqo9oYRpwIM0Yu8FCgX8=;
	b=ZNsOW2+vskNkEXehdU2+B2vHJBcR2p+2cBOcg1qZk+G9aGnoV2X/VtPARMMVjSDqzjmz
	 ItInwUFzkKfHSrt45OtW4ptgE0O6E9HSH1698t/D2qmzKP502eXBXlh0eqM94b+Emw7jO
	 y7SBjCKCAyFZZ5pIWwILZ68HikRpXja59Q9t2vdv7S60WJh6ZurRfW9LdcXrrYD3sABJf
	 EWbLDi6XXTGHUibzWTkm6/+PveMGox9Dst2p07xmS0iCXVD3tsFJJ6ay8wKk7fKLiT2Y7
	 THCPVIDpcCziP5OUwT1voC0eCCLi1YcoBIKMJbZFvOMUu6fLlfYVjkmBsrxtD6Ial9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SuB968JF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB281606A31A
	for <linux-nfs@vger.kernel.org>; Thu, 24 Dec 2026 02:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SuB968JF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E71A1F000D9;
	Thu, 24 Dec 2026 02:54:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080874;
	bh=9ENYNzSD1CNF2Mnm5801LIldqo9oYRpwIM0Yu8FCgX8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SuB968JF+PntGvItNepMKtzwirXhzRS9+9FGCLlbsHcPO5xvsm37tgS55bKKNkhmA
	 G2nLAHfHSQcNUOtd39sJ4dW7wl421bOwScoJjbQrI/K4zk9ZrKNPTcHdRPj7MZaS++
	 y9Oqj+lr+XDraWME7Z9yXi5TA7l2YsnRIgseLsS8d8pxrWLigMDL8BJoLsdlWeQKiI
	 ImwjALGtYcpnivAKcE5tFIH8wbZTAhPM7jAiqiHMclcnuNfhza8hRnsPKLAtmpi/fa
	 cvTRv8MHTBXdCkVTa7/8DTWp3ih9VTP3RJ90FwTwDCk5ipMtGBg2DxmbvM2ajH0u+1
	 3uiX4Csl682mg==
From: Mike Snitzer <snitzer@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>
Cc: Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH 2/3] NFS: Factor nfs_direct_write_reschedule_reqs() out of reschedule_io
Date: Wed, 23 Dec 2026 21:54:28 -0500
Message-ID: <b4d1e11a9b8c2b841d9832b98ce1c9ebbf4bbb72.1798080623.git.snitzer@kernel.org>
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

nfs_direct_write_reschedule_io() sets NFS_ODIRECT_RESCHED_WRITES and
moves the requests of an nfs_pgio_header to the commit list, so that
nfs_direct_write_reschedule() sends them again.

Move that work into nfs_direct_write_reschedule_reqs(), which takes the
nfs_direct_req and a list of requests instead of a header.  The next
patch uses it for requests that a pageio descriptor gives up on with
-EAGAIN.  Those requests are not on a header.

nfs_direct_write_reschedule_io() now sets NFS_IOHDR_REDO before it
takes dreq->lock, not while it holds it.  Only the completion of the
same header tests that bit, and the completion runs after
nfs_direct_write_reschedule_io() returns.

No functional change.

Co-developed-by: Benjamin Coddington <bcodding@hammerspace.com>
Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 fs/nfs/direct.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index 16eb95196658a..c94cd02379db6 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -833,28 +833,38 @@ static void nfs_write_sync_pgio_error(struct list_head *head, int error)
 	}
 }
 
-static void nfs_direct_write_reschedule_io(struct nfs_pgio_header *hdr)
+/*
+ * Move the requests on @head to the commit list and set
+ * NFS_ODIRECT_RESCHED_WRITES, so that nfs_direct_write_reschedule()
+ * sends them again.
+ */
+static void nfs_direct_write_reschedule_reqs(struct nfs_direct_req *dreq,
+					     struct list_head *head)
 {
-	struct nfs_direct_req *dreq = hdr->dreq;
 	struct nfs_page *req;
 	struct nfs_commit_info cinfo;
 
-	trace_nfs_direct_write_reschedule_io(dreq);
-
 	nfs_init_cinfo_from_dreq(&cinfo, dreq);
 	spin_lock(&dreq->lock);
 	if (dreq->error == 0)
 		dreq->flags = NFS_ODIRECT_RESCHED_WRITES;
-	set_bit(NFS_IOHDR_REDO, &hdr->flags);
 	spin_unlock(&dreq->lock);
-	while (!list_empty(&hdr->pages)) {
-		req = nfs_list_entry(hdr->pages.next);
+	while (!list_empty(head)) {
+		req = nfs_list_entry(head->next);
 		nfs_list_remove_request(req);
 		nfs_unlock_request(req);
 		nfs_mark_request_commit(req, NULL, &cinfo, 0);
 	}
 }
 
+static void nfs_direct_write_reschedule_io(struct nfs_pgio_header *hdr)
+{
+	trace_nfs_direct_write_reschedule_io(hdr->dreq);
+
+	set_bit(NFS_IOHDR_REDO, &hdr->flags);
+	nfs_direct_write_reschedule_reqs(hdr->dreq, &hdr->pages);
+}
+
 static const struct nfs_pgio_completion_ops nfs_direct_write_completion_ops = {
 	.error_cleanup = nfs_write_sync_pgio_error,
 	.init_hdr = nfs_direct_pgio_init,
-- 
2.52.0

