Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598013;
	b=2mef2iCHH+u9byoTte7Jw+MSRnw+8CF0vnAEAA7DeduE10pM7xmUyxpUnY6BcXZC6UjD
	 x1OuYMHGBh85fwxYnjl+w7bq0am+4rtsFyRiEMrksgwGoRQeI9f4Cuv3v/6J9oDHZQoVa
	 GwavWLIqsnxxW2TOf+hTP4PlXojlBFFqzKvqwA6r3VeXbM1KllHqYwzZP/ZBy3malL4Sm
	 StdCFHijMSykh00u85KdEmTSuunNkqvNNqz5VkoG+TSwXyLizuWglHak7C64bGvB2mSfc
	 atphUam7eYyzOBbGHqcTKSBtCAEM7fy0ru2myTG4JeZE5HsHECqL8Z2V/zn4ufjMbyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598013;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=62bbfPcWD0uKxp7dglyVdim2MLE9In7E8hWbGAlTQm0=;
	b=fHNAQQdIve8EHpw62LB/WLlHYSKmLnGGS+ZqpYS7L93JeJShszinweQ7xu/sbgXIpNbF
	 qDU+6LA5AQyVPg0M5la7mkbBV2CaWZkKZzH+R3ZpmI3xMzAQVgXv6OEG3UT/5ivNPVgH7
	 +jMeU9wIcapmfA7YNmggbAxiToQeQYx1EOBK8zjYAsH6MS9bU0cKKArc/5j4PjP30gf14
	 LLdWaM8+3RRPj9LPawW4bIlDMZoUWI8J5V2dls3F/Q3/niyyyqaa3KiIxhkE/1Fp6ku9S
	 sceCUve/UTA6wEbDCQCWhNHgVhvZkEJ7wcmnBbT9s9bBoYYalxAKDGLcAe6U3/FmH0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e10H1GGc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395ED606A69F;
	Fri, 18 Dec 2026 12:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e10H1GGc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2617A1F000E4;
	Fri, 18 Dec 2026 12:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598013;
	bh=62bbfPcWD0uKxp7dglyVdim2MLE9In7E8hWbGAlTQm0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=e10H1GGcgtM1mO+whASauq3WfcWGyN/S0dblcwHLZToCCpuihQeX4QFZ2cJZkdDCm
	 lNFST4O/gDKYXryxIO0ffXBHo11OLUXXaDX4+XXie2E49yOHs4vgohRipdR8AQlibf
	 R4l+HUfyG5mFlO8rkY1RkDNEFOJnm7q+tMFHOiaPI+3zjPOVMgVSYrPCF5AxWiTlpk
	 ci5oarErbhWurBzCP1eMe8AzKGNLYyW3N1JKJG0tqnSlNy1Ur0d8cxbqu3+roJM1Om
	 7HQkncObFG3I5k4Hxhjv7hwDj+eUumpOiorZXWuxsvGuo6n9cV8W3oG1x82yNnyAa2
	 RSz8DzVrpTMIA==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:24 -0500
Subject: [PATCH v3 15/26] NFS: add nfs_discard_folios()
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
Message-Id: <20261218-nfs-write-congestion-v3-15-1da701b0b38a@kernel.org>
References: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
In-Reply-To: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Tim Menninger <tmenninger@everpuredata.com>, 
 Gary Kim <gakim@janestreet.com>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org, linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4905; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=+3XRUuCwFj+4MkqTXjFi6AAx53iT8jt6QoyhCGFekrw=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSsnKhRl+ZVfjoEdFgYhvhMzzPZDZqS1HSsJD
 CvkOBtYROqJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrJwAKCRAADmhBGVaC
 FfaJD/9OuQtUCApAcRrnRDgKojrzKZCVDU4U7nmMfP/D+PxM7rqESE92mWsaHMR+SZURrnHgDkV
 e/4LHw5u9rsO8y4JqTkAggSYS6iydPqH/gcLl5tOevFu2M1erNpvpD0N1+iySaYpl9K+/iG4B8e
 PC7ep5Fs/2A0DTYNsbQDwcPk/6I+g8U2VwYbgdCGPmiXBu9FS2LR3GzgUsUNu7xWH5jjqScb7WS
 97IlTftk2SX4ujO477ewPYHJV37fCM5n2EuF2i2AaI8KzHIX6neNLNOcrizz85a16VN0/kUowDi
 8v6s5RtNrnv0HrUWGovnFyKnB/UFuK6i5+3hEAGq6B/SJofdZ/mSLPVQnGVArdTEMUVXEhHTace
 oTKk8Bu4EywZ5xOUD4njFhHNhUVFL6GiViF9QNFd4PxuAyODa122kXIUEDBSlM+W0yTd37X2jEo
 L1YT6zN5W45ijJ/n0qwLfS6i1Dhz77XGZE48uzlBob7m0Xm4VgrCA1YMEfjAyWnaWT/WVp/bhT/
 WfakFZJ+lgsf2kgC7k6GXU3mnIJjpiw67cZ6ikOfoUatrk/pdfmdOVQTh8Gcp2jmDjl/Kadqwvi
 Ds50wPo4O0/SdKLw2rxZbFVjRuWBQgv5A5Cn1xaNstkHlYGHTt/IgbS9w49wpVmR2/qZjH+PRv2
 2VofAl01z1WW1HQ==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Add a helper that drops the cached writes of a file whose data nothing
can read again, such as a file whose last link has been removed.

nfs_discard_folios() cancels the write requests that are dirty or
waiting on the commit list, and then drops the folios that are clean.
It doesn't wait for I/O that is already in flight. A COMMIT in
particular lasts until the server has written the file's data to disk,
which can take seconds and is wasted on a file that is being deleted.
So it skips a folio that someone else has locked, a folio whose WRITE
is in flight, and, with the new nonblock mode of
nfs_lock_and_join_requests(), a folio whose requests a WRITE or COMMIT
in flight has locked. That I/O finishes on its own and releases its
requests.

It shares the code that cancels a folio's requests with
nfs_wb_folio_cancel(), which waits instead of skipping.

There are no callers yet.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/internal.h |  1 +
 fs/nfs/write.c    | 68 +++++++++++++++++++++++++++++++++++++++++++++----------
 2 files changed, 57 insertions(+), 12 deletions(-)

diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index b994cb37368e..a16637ec5ff4 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -656,6 +656,7 @@ void nfs_write_congestion_charge(struct nfs_pgio_header *hdr);
 void nfs_write_congestion_uncharge(struct nfs_pgio_header *hdr);
 int nfs_flush_nowait(struct address_space *mapping);
 void nfs_flush_async_init(struct nfs_inode *nfsi);
+void nfs_discard_folios(struct inode *inode);
 extern void nfs_pageio_init_write(struct nfs_pageio_descriptor *pgio,
 			struct inode *inode, int ioflags, bool force_mds,
 			const struct nfs_pgio_completion_ops *compl_ops);
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index d579c5e2ccb2..7271057d5a72 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -2591,20 +2591,20 @@ int nfs_wb_all(struct inode *inode)
 }
 EXPORT_SYMBOL_GPL(nfs_wb_all);
 
-int nfs_wb_folio_cancel(struct inode *inode, struct folio *folio)
+/*
+ * Cancel all write requests of @folio, which must be locked and not under
+ * writeback, and clear its dirty bit. With @nonblock, fail with -EAGAIN
+ * instead of waiting for a request that I/O in flight has locked.
+ */
+static int nfs_folio_cancel_requests(struct folio *folio, bool nonblock)
 {
 	struct nfs_page *req;
-	int ret = 0;
-
-	folio_wait_writeback(folio);
-
-	/* blocking call to cancel all requests and join to a single (head)
-	 * request */
-	req = nfs_lock_and_join_requests(folio, false);
 
-	if (IS_ERR(req)) {
-		ret = PTR_ERR(req);
-	} else if (req) {
+	/* cancel all requests and join them to a single (head) request */
+	req = nfs_lock_and_join_requests(folio, nonblock);
+	if (IS_ERR(req))
+		return PTR_ERR(req);
+	if (req) {
 		/* all requests from this folio have been cancelled by
 		 * nfs_lock_and_join_requests, so just remove the head
 		 * request from the inode / page_private pointer and
@@ -2613,9 +2613,53 @@ int nfs_wb_folio_cancel(struct inode *inode, struct folio *folio)
 		nfs_unlock_and_release_request(req);
 		folio_cancel_dirty(folio);
 	}
+	return 0;
+}
 
-	return ret;
+int nfs_wb_folio_cancel(struct inode *inode, struct folio *folio)
+{
+	folio_wait_writeback(folio);
+	return nfs_folio_cancel_requests(folio, false);
+}
+
+/**
+ * nfs_discard_folios - drop a file's cached writes without waiting
+ * @inode: inode of a file whose data nothing can read again
+ *
+ * Cancel the write requests that are dirty or waiting on the commit list,
+ * and drop the folios that are then clean. Skip a folio whose WRITE is in
+ * flight, whose requests are locked by a WRITE or COMMIT in flight, or that
+ * someone else has locked: that I/O completes on its own. A COMMIT then
+ * releases its requests, but an UNSTABLE WRITE leaves them on the commit
+ * list, for a later COMMIT or the eviction of the inode to release.
+ * Waiting for it would mean waiting for the server to commit data that is
+ * about to be deleted.
+ */
+void nfs_discard_folios(struct inode *inode)
+{
+	struct address_space *mapping = inode->i_mapping;
+	struct folio_batch fbatch;
+	pgoff_t index = 0;
+	unsigned int i;
+
+	folio_batch_init(&fbatch);
+	while (filemap_get_folios(mapping, &index, (pgoff_t)-1, &fbatch)) {
+		for (i = 0; i < folio_batch_count(&fbatch); i++) {
+			struct folio *folio = fbatch.folios[i];
+
+			if (!folio_trylock(folio))
+				continue;
+			if (folio->mapping == mapping &&
+			    !folio_test_writeback(folio))
+				nfs_folio_cancel_requests(folio, true);
+			folio_unlock(folio);
+		}
+		folio_batch_release(&fbatch);
+		cond_resched();
+	}
+	invalidate_mapping_pages(mapping, 0, -1);
 }
+EXPORT_SYMBOL_GPL(nfs_discard_folios);
 
 /**
  * nfs_wb_folio_reclaim - Write back all requests on one page

-- 
2.56.1

