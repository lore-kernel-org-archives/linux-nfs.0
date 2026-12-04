Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390089;
	b=D8TW1SMCHGjaamSxJlc09IClKIXmGfrqNyVozi+URRJElGI3UxuNZA2Zg8DdeMawOecl
	 JO59Fmo5HjcJtHre2Of4lkQ2wY0utCRY2Q4BKhwu/9+uXIDFwml16IuxCmP4c0ECo3TGf
	 I9li9F0Lx9zQYpHgtVYr4StP54wJW42SBmaSlItVPZpW8n41qLHiaI2syAnA/f7NQiLIl
	 224FyWaXBcyYiaU66oXHl2ZvMs09IJbPQ4zKBwpILnUg1z4yP6GI4oOEh5Nh4PRqiLJgZ
	 Yl6amYAr/g5bl2unP93wCE0JL0neG9B+i4XyZWLyKktzGxr6Xq68Avv9Ht6Ug3Ku8nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390089;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=42qwVS6TUnztLnFiyiTIQZ0JTaSrCSynjCBWzkUENOU=;
	b=l6QLfKSCxl21C7NS+Rz0Wqw2AptPUYHhDyhZOJI7KRNda8PXoM+N0giVSFyFQ4fUNQeP
	 o0I9bQvlbk1VYUkUayhP9JeTV8nE3zQprGrXdidshuO4TyW9l3CIHwj+J1k5humHNjEfj
	 rFE3L+9pygCYqcXig53Xm0mIKbIqnSjJ9xBAiyvu4UHZeqVZdODjeCaJelDDNa8xlP1J3
	 +dYRHh1f/NLBk6c3eTUMXyV4Nju4a3kaMzaVytRXBA5eneCMDNvE/iygOMQFOhYE1sSAf
	 hS6QUe22v3CunpTUvDTvr2VNvWfF0YZ7RjjtEjiJW/UP5kQpCbHmvzevRd6rxPNOlVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnI4GrrG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37918606A322;
	Fri,  4 Dec 2026 13:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnI4GrrG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 160441F00897;
	Fri,  4 Dec 2026 13:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390088;
	bh=42qwVS6TUnztLnFiyiTIQZ0JTaSrCSynjCBWzkUENOU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mnI4GrrG9Ie0b/zimB6QkwfOiZgqk270fUWsSdqJnRRptuiIQA+EGKzQkUycsULTn
	 VRuUHV5Wm0XiE35jezn/Ez3w3V4rtQ4Zz9eYgNOSw66AREhrgoQ6SRd0sybGZ2N5SX
	 sjj4TtEgHw3qzEqXvZeXuvW6kPQxEMYFHsM4yWVZuzb0YmeuycRLNMym5YpEkMOS/N
	 +3QygQ3WIN2lRS7zbt+mCWcHs8Hq5JpH+horKsVCnBeVSoxO+9Ezvlk05hYGWn+eDJ
	 RyPkUIAXVzcf1bZFKEnCD6SqSZ1OAw0YYdzB3rSvHEfCR90/u5hVCyTeCtvJQ/C6JY
	 5cjwPeq2J7sdQ==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 04 Dec 2026 08:14:15 -0500
Subject: [PATCH 1/6] NFS: add tracepoints for write congestion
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
Message-Id: <20261204-nfs-write-congestion-v1-1-f06cdcd58192@kernel.org>
References: <20261204-nfs-write-congestion-v1-0-f06cdcd58192@kernel.org>
In-Reply-To: <20261204-nfs-write-congestion-v1-0-f06cdcd58192@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org, linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4678; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=kJQA26UOLiFJzhVb8ufJlsvSSyopD9ns8+XHVQ1u5Kk=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrErzEpSghLGBV5mVUU6aZj1W39oUez9b8vEuV3
 4gflRQJoo2JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxK8xAAKCRAADmhBGVaC
 FfGVD/9ee3EOeoq0VgD/EwSNQnGyIh92LuRHdK9tJXAblF4x57wOWqpY+T4o6sll8Rft01ZJS1U
 fBfQwfm90iJm+3v1yfQCcsimQQ50s93ovpb0qCiWa4GK32VvnTonm/OfnUC7ZvG82/jGtXLxfDz
 W3+vbGwsMB5/YzE3R6KIiip7k1yty2K1uEMlj991+TaQL7uWAZCRL3syVdpX3fX+hDIg09s3n/J
 a0pXvv7k+7ZgfTXkoC5imFUzy7tRY+CkMdWdZVlmzLKNb08Bup71Xf+GBscY0KPpQGyVloaU5W2
 hePOAnYA+GdQJHKlbIAgkCXsyvnR9SJhK5qY72qvDwZ07iRRPm5iOBWbSuMjPn/h9NHxMTcKJUi
 7LmYfvk1Xz0pDaj8zTGpCNDnIZS2zpvXrF7LRRzsqJgoJ0TXCUv88gh6B9RIvAf4L+mA72Hjjsm
 7fRkG23Gq03XFhSk8cPhZDvAJ+EZYknHMVuebDkUxunWfa8ykRv+EKoyPaGKqFl2KdbHwPH66Fu
 /7nxO3/2StMbYlyaNJErLFTAsas7jDA3/NxJ4cIny9CIt1LS75R0/PevsfNCwuDbMlhpeqfEZV2
 qtd59+GPzkW15/zeYhq/haTFigzCzUyv285h0f002IyEC9KdVOmN72Q0nDOz27Pkb4memULotQk
 51I+rBmuyIk+pAA==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

The NFS client throttles buffered writeback once too much data is
under writeback to a server, but nothing reports when that happens.
That makes it hard to tell whether the throttle is doing anything, or
to compare its behaviour across changes.

Add three tracepoints:

- nfs_write_congestion_on: the in-flight count rose above the ON
  threshold and the congested flag was set
- nfs_write_congestion_off: the count fell below the OFF threshold and
  the flag was cleared
- nfs_write_congestion_wait: a writer is about to block on congestion

Each reports the server (the nfs_client's hostname, and whether it is
a pNFS data server), the in-flight count and the threshold that
applied. Set and clear the congested flag with xchg() so that only the
transitions are traced. The wakeups and the flag's meaning are
unchanged.

For now the count is per nfs_server and in folios, and the client
hostname does not distinguish two mounts of one server. Later patches
move the count to the nfs_client and switch it to bytes; the events
keep their names and report the new count.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/nfstrace.h | 43 +++++++++++++++++++++++++++++++++++++++++++
 fs/nfs/write.c    | 21 ++++++++++++++++-----
 2 files changed, 59 insertions(+), 5 deletions(-)

diff --git a/fs/nfs/nfstrace.h b/fs/nfs/nfstrace.h
index a32c76df72db..066c7edec7bc 100644
--- a/fs/nfs/nfstrace.h
+++ b/fs/nfs/nfstrace.h
@@ -1087,6 +1087,49 @@ DEFINE_NFS_FOLIO_EVENT_DONE(nfs_write_end_done);
 DEFINE_NFS_FOLIO_EVENT(nfs_writepages);
 DEFINE_NFS_FOLIO_EVENT_DONE(nfs_writepages_done);
 
+DECLARE_EVENT_CLASS(nfs_write_congestion_event,
+		TP_PROTO(
+			const struct nfs_client *clp,
+			long inflight,
+			long limit
+		),
+
+		TP_ARGS(clp, inflight, limit),
+
+		TP_STRUCT__entry(
+			__string(dstaddr, clp->cl_hostname)
+			__field(long, inflight)
+			__field(long, limit)
+			__field(bool, ds)
+		),
+
+		TP_fast_assign(
+			__assign_str(dstaddr);
+			__entry->inflight = inflight;
+			__entry->limit = limit;
+			__entry->ds = test_bit(NFS_CS_DS, &clp->cl_flags);
+		),
+
+		TP_printk(
+			"dstaddr=%s%s inflight=%ld limit=%ld",
+			__get_str(dstaddr), __entry->ds ? " (DS)" : "",
+			__entry->inflight, __entry->limit
+		)
+);
+
+#define DEFINE_NFS_WRITE_CONGESTION_EVENT(name) \
+	DEFINE_EVENT(nfs_write_congestion_event, name, \
+			TP_PROTO( \
+				const struct nfs_client *clp, \
+				long inflight, \
+				long limit \
+			), \
+			TP_ARGS(clp, inflight, limit))
+
+DEFINE_NFS_WRITE_CONGESTION_EVENT(nfs_write_congestion_on);
+DEFINE_NFS_WRITE_CONGESTION_EVENT(nfs_write_congestion_off);
+DEFINE_NFS_WRITE_CONGESTION_EVENT(nfs_write_congestion_wait);
+
 DECLARE_EVENT_CLASS(nfs_kiocb_event,
 		TP_PROTO(
 			const struct kiocb *iocb,
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index af8735d0d67f..354ef195995a 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -286,20 +286,28 @@ int nfs_congestion_kb;
 static void nfs_folio_set_writeback(struct folio *folio)
 {
 	struct nfs_server *nfss = NFS_SERVER(folio->mapping->host);
+	long writeback;
 
 	folio_start_writeback(folio);
-	if (atomic_long_inc_return(&nfss->writeback) > NFS_CONGESTION_ON_THRESH)
-		nfss->write_congested = 1;
+	writeback = atomic_long_inc_return(&nfss->writeback);
+	if (writeback > NFS_CONGESTION_ON_THRESH &&
+	    !xchg(&nfss->write_congested, 1))
+		trace_nfs_write_congestion_on(nfss->nfs_client, writeback,
+					      NFS_CONGESTION_ON_THRESH);
 }
 
 static void nfs_folio_end_writeback(struct folio *folio)
 {
 	struct nfs_server *nfss = NFS_SERVER(folio->mapping->host);
+	long writeback;
 
 	folio_end_writeback_no_dropbehind(folio);
-	if (atomic_long_dec_return(&nfss->writeback) <
-	    NFS_CONGESTION_OFF_THRESH) {
-		nfss->write_congested = 0;
+	writeback = atomic_long_dec_return(&nfss->writeback);
+	if (writeback < NFS_CONGESTION_OFF_THRESH) {
+		if (xchg(&nfss->write_congested, 0))
+			trace_nfs_write_congestion_off(nfss->nfs_client,
+						       writeback,
+						       NFS_CONGESTION_OFF_THRESH);
 		wake_up_all(&nfss->write_congestion_wait);
 	}
 }
@@ -666,6 +674,9 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 
 	/* Wait with writeback until write congestion eases */
 	if (wbc->sync_mode == WB_SYNC_NONE && nfss->write_congested) {
+		trace_nfs_write_congestion_wait(nfss->nfs_client,
+						atomic_long_read(&nfss->writeback),
+						NFS_CONGESTION_OFF_THRESH);
 		err = wait_event_killable(nfss->write_congestion_wait,
 					  nfss->write_congested == 0);
 		if (err)

-- 
2.56.1

