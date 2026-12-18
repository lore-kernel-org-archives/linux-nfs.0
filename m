Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598012;
	b=Pn2oIOVbJNHj8gnFSvnlW4QlACCprsutNSHImH4MPhzZ+Dn0JlaE5ObSbWP/RCSRBX+U
	 1U2PG++03Dng4suN7TG2AjECaXlKjo/ayR9U+jD+OmzlszGVzTNp3U9zzmkq+ApblxTNh
	 ZIayhyX1ajCGRjhvN5btNEvvnLvzswy6DQzh1Vww3ZE65yq/1Z6h+zGhUj4LreO5ICo3l
	 6qmsFXcvASrm6jAt/BQ8/y+8+9pLf0MZF+kB8S6kjjX8qvK1ru5LyK8RS8EXFRq02IfZ6
	 kcvbo7mvpjXDy/0H1SHGhpcGZgQ9ZTRqDHgXKN95n7S7T46lYmbTDvHl5UJRcrEbbTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598012;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Kd5K/baEoEiKnZYg5+oGoTIYjar3CDH6t/kZX0dexok=;
	b=t/KGtUluuixDJqzNUX1VYXIrsEP9nooXGslm+NGCsTV3URcPPOVTmAP3KkfPMc4dqDt7
	 eabgH8z6Bt5Z6xc5TOwRNWASMgE1UwW6U9k0vpJook+hIkn66IejsF1WPH6F9dXzqUOpm
	 PYY4hteyyuL9XlPalS8dI5ruTOAxqLWjjLIObylPOG9tu6e1H2Z90867qQrjVHNIaGJ5g
	 1BbW9m5i4RPVZ//oeJ6VnspRyQWyF+LOs8MMLAFQHDOvxLXBuygHvIVw62LVSq13sQVm6
	 bDpZyBOLsuGtj2v+WtZpPsRuCo+zOzCjrgwl8aYtPqhZTKNyMiw7sc2rxXBQBxD3cDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdbLxkuu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EED1606A33F;
	Fri, 18 Dec 2026 12:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdbLxkuu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFB811F00ACA;
	Fri, 18 Dec 2026 12:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598011;
	bh=Kd5K/baEoEiKnZYg5+oGoTIYjar3CDH6t/kZX0dexok=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EdbLxkuuqYk5KaT/rIgsVqyqoxe+fnCtshLOXRt49hfVY3PoOXyfreB1PLEvG2HUQ
	 5W5AKd+moaxUGoZScUn2YegX+pEoGGdKQXZW0z6MbehF2OB8N4K1/4Wz3FQH3+5UTE
	 nXLr0S8wuVCWYH6qW9q2qlCyx6gsQad2poSCNVXL512aMGsYN9zNC9MJev3K/1QuC8
	 R3xYAUJ9JGgWDBEd7nrx48qgTsuzazrLatVrd10LoicC6+K37I8E1X8mH1EWIZH6+I
	 97cFlK2YFmtTeH6yQN6iiWPjXxAVpCXGMssQL+2fGxyuqWZWZKem6gKSrD+0Ohth08
	 WWzViSFNB28Fg==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:23 -0500
Subject: [PATCH v3 14/26] NFS: add a nonblocking mode to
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
Message-Id: <20261218-nfs-write-congestion-v3-14-1da701b0b38a@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5196; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=fVztXpyMkZLeJ8JOeNaL7u0b0YEj8wxzK4jf7vRq8Y8=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSsn0/5iCzewTihcyg/rv8/XuXOAkSzU1xh0Z
 a/j7fwU002JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrJwAKCRAADmhBGVaC
 FcyfEACxKz/Pdk1Psny0m/bQsjvyCknM7R5x54YfvPdybQI/tvDwgbDGfp585R4dPtjtfvUm5Uv
 dpNqcquHiuJXA2VRtW5s5eBE2Jd47sjJ6KPQKE+6fwsJ5hbkT8/q9tDJsnpZztZz4/2eKNf6oF/
 iDNjgv7FIfD9/RHRvouHskTwwTfE1MAFV+mRF14NoWc6x6Cz9QMwmZc7cuYxMPZYqC3A9q6DEwt
 ztdvKkBybZqodRKTrCSyBDr6PFtC0ODxviJdi08LFh/324OISKdtTJ8O32bNOx6FZciDjSesLuq
 6mNWtsTM1wflPVjWr1T/9Rmx5r47ECQ0riUEDvEGnYgoo8HH/aAwinn8dBFvfA5OkslsBVDYZxa
 WsdT8Tc+hyq76wweQxqFL8zGt+DqJ7pZB48oxQ22USEoGqQE4lBUJqsJnE7CUYpqnGF3XK1EkrA
 yY3ejMdhZ/zWQsIdMYkW8p7FUyJeZgYLHIQX8IA67G+nfwhJoxtjQQkB1xN/pzpSOW9SUK/k9wP
 rjaXps5kmtTa3MVowQ0mbSCdxTad0h+R3cfPnbdKkEhWuwJNnRJvxi2mbyvxJMRQ3Z5SdR4SXf4
 eZZuVJQjn4CBI/VLJD2Lj2PMmC4uvZanTJJZfcJTkRGsyMYtR6RY3booLK1ERlPMGj9ZO/TNbn3
 h02/K5CfSUUtqGg==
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
index 6ab243727f58..d579c5e2ccb2 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -701,13 +701,15 @@ nfs_unroll_locks(struct nfs_page *head, struct nfs_page *req)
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
 
@@ -715,7 +717,9 @@ nfs_page_group_lock_subreq(struct nfs_page *head, struct nfs_page *subreq)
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
@@ -730,6 +734,7 @@ nfs_page_group_lock_subreq(struct nfs_page *head, struct nfs_page *subreq)
 /*
  * nfs_lock_and_join_requests - join all subreqs to the head req
  * @folio: the folio used to lookup the "page group" of nfs_page structures
+ * @nonblock: fail with -EAGAIN instead of waiting for a locked request
  *
  * This function joins all sub requests to the head request by first
  * locking all requests in the group, cancelling any pending operations
@@ -742,7 +747,8 @@ nfs_page_group_lock_subreq(struct nfs_page *head, struct nfs_page *subreq)
  * Returns NULL if no requests are found for @folio, or a ERR_PTR if an
  * error was encountered.
  */
-static struct nfs_page *nfs_lock_and_join_requests(struct folio *folio)
+static struct nfs_page *nfs_lock_and_join_requests(struct folio *folio,
+						   bool nonblock)
 {
 	struct inode *inode = folio->mapping->host;
 	struct nfs_page *head, *subreq;
@@ -760,7 +766,9 @@ static struct nfs_page *nfs_lock_and_join_requests(struct folio *folio)
 		return NULL;
 
 	while (!nfs_lock_request(head)) {
-		ret = nfs_wait_on_request(head);
+		ret = -EAGAIN;
+		if (!nonblock)
+			ret = nfs_wait_on_request(head);
 		if (ret < 0) {
 			nfs_release_request(head);
 			return ERR_PTR(ret);
@@ -778,16 +786,25 @@ static struct nfs_page *nfs_lock_and_join_requests(struct folio *folio)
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
 
@@ -826,7 +843,7 @@ static int nfs_do_writepage(struct folio *folio, struct writeback_control *wbc,
 
 	nfs_pageio_cond_complete(pgio, folio->index);
 
-	req = nfs_lock_and_join_requests(folio);
+	req = nfs_lock_and_join_requests(folio, false);
 	if (!req)
 		return 0;
 	if (IS_ERR(req))
@@ -1595,7 +1612,7 @@ static struct nfs_page *nfs_try_to_update_request(struct folio *folio,
 	trace_nfs_try_to_update_request(folio_inode(folio), offset, bytes);
 	end = offset + bytes;
 
-	req = nfs_lock_and_join_requests(folio);
+	req = nfs_lock_and_join_requests(folio, false);
 	if (IS_ERR_OR_NULL(req))
 		goto out;
 
@@ -2583,7 +2600,7 @@ int nfs_wb_folio_cancel(struct inode *inode, struct folio *folio)
 
 	/* blocking call to cancel all requests and join to a single (head)
 	 * request */
-	req = nfs_lock_and_join_requests(folio);
+	req = nfs_lock_and_join_requests(folio, false);
 
 	if (IS_ERR(req)) {
 		ret = PTR_ERR(req);

-- 
2.56.1

