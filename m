Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998028;
	b=vx5BYwOcf7Q0/lRDVAyCNQtFH60G5gmCyyWr6FGA9H0xbqTZlC5vefjGw84Z7t8YDlm1
	 CGab1vYfY+5lX8EW0LCl/va4UevFSOZC3ocqTbPZ6pQC7rBhYgQKUZWlVi9VGjRQ5VZT4
	 JCm3JoEHpeI2jskMIhtV4bY20udfFz/0NhLRXAYV1DGdxqfMrBCVkT73+GI6mFURFC87X
	 ShUq2FozFFYX6AHdCgQ9tIHrpldOUF4S0fm/MnhtnmdEWDNQelWd18agrPzJHeGFdEtlc
	 WeFEEwa3cyw8DVRztFHH/pqR24yFthrcBcz6qRhbVieuANtvRKTc18IknZPvMb4EZ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998028;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AfASXd9EpSP6eddzD6NioK5XUnC4VnCE1Y8nTOowvro=;
	b=KqoslomK/MZw6Mj0WuTCulDovATrTv6Nvo/9aGDkZQQH5NDBiQxbPU6HNOEE20W5MAHP
	 Ompky7wPKJckehJ+dXxuPQtVEdyOs6ur/nTeWZIbWW5b6CgVAK3j8iQfU6+pXUwguTrJD
	 kdBFRStKEh0pLN9s4MVMJhUbRrN1atpglfhSG/7fvRbjEMn74qKNqniDGA6YpVM8C8Uql
	 xvvS0kAZ7t8pD+A2RvkmTCtKNMe1dJlvWo+NdFLyFaUz4muOzO4EFBr9qP0T+yHtajvWd
	 j2s/rYNpPn2a2iLk4xzN/69cV1CMcsDR653tZX14/1IJHyzUiyUyQ27tRNnphU2oo1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bl0+AUp4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CB1606A31A;
	Fri, 11 Dec 2026 14:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bl0+AUp4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77E311F00A14;
	Fri, 11 Dec 2026 14:07:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998028;
	bh=AfASXd9EpSP6eddzD6NioK5XUnC4VnCE1Y8nTOowvro=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Bl0+AUp4Gw1CN7i40sy8pSrgfpLFOI5XGAWLREwPrfo4GaLqlnl40IenhT8BNb+Ym
	 OQ9qiBN2qshS3Ii/RukTPa2n4AklO1+Mt0ShlQSBezZmI5ERPP8cIEeh8kYYcd1GSI
	 09PRWyEOsFskfhCLlexZOeldNX9xsap/h6TJ/S2cPXhxqVRWDQeMk+M3IJ1A0kugan
	 qQXkIU1tgPt+Q4gAmio6d8WdqUl+qoiFm0oT6NUGFMrLUMaCIy4Nu/jA14O4Rf1Hjw
	 uWyG3XVmsbfh6NetxNIwRAIIu/Sp0wD9xMZVTBpG3vTI2nFxQaPXoGrbsF2yY/UPBh
	 sheIDor7FoOig==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 09:06:17 -0500
Subject: [PATCH v2 11/23] NFS: add a nonblocking mode to
 nfs_lock_and_join_requests()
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
Message-Id: <20261211-nfs-write-congestion-v2-11-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
In-Reply-To: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Jan Kara <jack@suse.cz>, Sagi Grimberg <sagi@grimberg.me>, 
 Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5196; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=r182Ju1X4pwtycvQf8GcFKKiPo6In4ulp1IbIEqw4HQ=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrHAN8+7zRxIVM92JfEq3tDr4S1hvPuPQ2HiM2j
 15vCY7UEk6JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxwDfAAKCRAADmhBGVaC
 FTpYEACSaTx4EbiLK+R6gR6WO9Jt10GlQVZaejhm90skhgi7e4qdH6xqSxWEr7Jn4vZdDL7vp/o
 0F9+QHSQeSzPfqOAE3/VHZVV6tK4MuBBuSvcuW9qWQsBuATmLggy6M7KphwdHmFrXQBDTAEj+mb
 B6t84LuFGVUDi6kqbPANy7RU8KBVOnrTNjUF0wXzqHAGxdNl+wJ4W3OtPvNeuJOP8zCtj0d7GUh
 JKzcxO2YpHJk908uGAOpZsi3hcVvQ8bUpR1hiG0oNp5yJklFaHg5MKL94RhT4qsJUR0EUqLjZx/
 DfVG2oJ7yCQpHBEqHN+2bGLEzHLXrk+0OjyyLCHcepDZD43F2yoKdTYZWyrtq8Wr/reuLWAsMLf
 CB1IGxo//kpfxKb6X5JwShC7bw4anEoQul6bnvgVx9QSWIxo9BBoVwBrBcLacNXJlPFwQoSYNJ2
 vMfG43Zq16U6ty7pk7HNh4wH6FuE3yvgc1i97nKGC2SMwfuNyxBegaz0Rnjt5XvUf1BP4Fw+Lxn
 sZhuKUtBsIesVtkHdiNXX257Hhs5HkxmZISt7biC3T9/vQrAbS1yixv2jPe25SfmdK3onwQ+0s/
 0TlCUIOV4LZuNoMcfB1xLsiNwTQVglbJClOQ4Jr5ztQP6b+orNgvpEBllKPBW5wzyt1aXJAUFkI
 xrS/mRSnqn2w6Bg==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

nfs_lock_and_join_requests() waits for each request of a folio's page
group that someone else has locked. A WRITE or COMMIT in flight keeps
its requests locked until it completes, and a COMMIT lasts until the
server has written the data to disk, which can take seconds.

Add a nonblock argument. With it set, nfs_lock_and_join_requests() and
nfs_page_group_lock_subreq() fail with -EAGAIN instead of waiting for a
locked request, after they unlock what they have locked so far. All
current callers pass false, so there is no change in behavior. A later
patch uses this to drop the cached writes of a deleted file without
waiting for the I/O in flight.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/write.c | 35 ++++++++++++++++++++++++++---------
 1 file changed, 26 insertions(+), 9 deletions(-)

diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index b7f35685bb32..eec47de630b4 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -595,13 +595,15 @@ nfs_unroll_locks(struct nfs_page *head, struct nfs_page *req)
  * nfs_page_group_lock_subreq -  try to lock a subrequest
  * @head: head request of page group
  * @subreq: request to lock
+ * @nonblock: fail with -EAGAIN instead of waiting for a locked request
  *
  * This is a helper function for nfs_lock_and_join_requests which
  * must be called with the head request and page group both locked.
  * On error, it returns with the page group unlocked.
  */
 static int
-nfs_page_group_lock_subreq(struct nfs_page *head, struct nfs_page *subreq)
+nfs_page_group_lock_subreq(struct nfs_page *head, struct nfs_page *subreq,
+			   bool nonblock)
 {
 	int ret;
 
@@ -609,7 +611,9 @@ nfs_page_group_lock_subreq(struct nfs_page *head, struct nfs_page *subreq)
 		return 0;
 	while (!nfs_lock_request(subreq)) {
 		nfs_page_group_unlock(head);
-		ret = nfs_wait_on_request(subreq);
+		ret = -EAGAIN;
+		if (!nonblock)
+			ret = nfs_wait_on_request(subreq);
 		if (!ret)
 			ret = nfs_page_group_lock(head);
 		if (ret < 0) {
@@ -624,6 +628,7 @@ nfs_page_group_lock_subreq(struct nfs_page *head, struct nfs_page *subreq)
 /*
  * nfs_lock_and_join_requests - join all subreqs to the head req
  * @folio: the folio used to lookup the "page group" of nfs_page structures
+ * @nonblock: fail with -EAGAIN instead of waiting for a locked request
  *
  * This function joins all sub requests to the head request by first
  * locking all requests in the group, cancelling any pending operations
@@ -636,7 +641,8 @@ nfs_page_group_lock_subreq(struct nfs_page *head, struct nfs_page *subreq)
  * Returns NULL if no requests are found for @folio, or a ERR_PTR if an
  * error was encountered.
  */
-static struct nfs_page *nfs_lock_and_join_requests(struct folio *folio)
+static struct nfs_page *nfs_lock_and_join_requests(struct folio *folio,
+						   bool nonblock)
 {
 	struct inode *inode = folio->mapping->host;
 	struct nfs_page *head, *subreq;
@@ -654,7 +660,9 @@ static struct nfs_page *nfs_lock_and_join_requests(struct folio *folio)
 		return NULL;
 
 	while (!nfs_lock_request(head)) {
-		ret = nfs_wait_on_request(head);
+		ret = -EAGAIN;
+		if (!nonblock)
+			ret = nfs_wait_on_request(head);
 		if (ret < 0) {
 			nfs_release_request(head);
 			return ERR_PTR(ret);
@@ -672,16 +680,25 @@ static struct nfs_page *nfs_lock_and_join_requests(struct folio *folio)
 		goto retry;
 	}
 
-	nfs_cancel_remove_inode(head, inode);
+	/*
+	 * Waiting for a subrequest drops the page group lock. Cancel the
+	 * removal first, so that the group isn't torn down meanwhile. Once
+	 * cancelled, it can't be undone: a nonblocking call, which may fail
+	 * here, holds the page group lock throughout, and cancels after.
+	 */
+	if (!nonblock)
+		nfs_cancel_remove_inode(head, inode);
 
 	/* lock each request in the page group */
 	for (subreq = head->wb_this_page;
 	     subreq != head;
 	     subreq = subreq->wb_this_page) {
-		ret = nfs_page_group_lock_subreq(head, subreq);
+		ret = nfs_page_group_lock_subreq(head, subreq, nonblock);
 		if (ret < 0)
 			goto out_unlock;
 	}
+	if (nonblock)
+		nfs_cancel_remove_inode(head, inode);
 
 	nfs_page_group_unlock(head);
 
@@ -720,7 +737,7 @@ static int nfs_do_writepage(struct folio *folio, struct writeback_control *wbc,
 
 	nfs_pageio_cond_complete(pgio, folio->index);
 
-	req = nfs_lock_and_join_requests(folio);
+	req = nfs_lock_and_join_requests(folio, false);
 	if (!req)
 		return 0;
 	if (IS_ERR(req))
@@ -1494,7 +1511,7 @@ static struct nfs_page *nfs_try_to_update_request(struct folio *folio,
 	trace_nfs_try_to_update_request(folio_inode(folio), offset, bytes);
 	end = offset + bytes;
 
-	req = nfs_lock_and_join_requests(folio);
+	req = nfs_lock_and_join_requests(folio, false);
 	if (IS_ERR_OR_NULL(req))
 		goto out;
 
@@ -2482,7 +2499,7 @@ int nfs_wb_folio_cancel(struct inode *inode, struct folio *folio)
 
 	/* blocking call to cancel all requests and join to a single (head)
 	 * request */
-	req = nfs_lock_and_join_requests(folio);
+	req = nfs_lock_and_join_requests(folio, false);
 
 	if (IS_ERR(req)) {
 		ret = PTR_ERR(req);

-- 
2.56.1

