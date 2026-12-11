Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998020;
	b=XcF3H/gJNJ0z4SW0p8R8+vPPXIy43M4T9pDSucUnFKaa9TAdaFY5c0l1LGQtopDF7FoB
	 Fn2qCGRVCUs8BZ26C4uj4Tkwxpcfb9aWZslpLpC22iteYWZgqShKm319owZENZaMR+XJ3
	 qLioh2GNjdSiNZGcMU+tamrkk2TEnZtbAwFbdiOC/XKyAp3y3PvCvAUG5k3eDZRv/HlFr
	 fkmFyeu0QGwEEWsnXKVfjrPSKZ/wMSRNe4rtwJZPJicRrAtxJASEB1jt1NPiZ9WyoMYDz
	 Hx1AyFrgHurGQpZ/IJK+SDK8dAKznNfvDePQQ3Z1sIi97xpyqEUlWn6sabumTtiCeJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998020;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iKlIWErmhydVF25rmDJsRKsPEq8jJU4a4IeWqn4Vmjk=;
	b=ysVT42yT5pSZJqyrBp4BRHCW75ny4cQbLwgUqc3gfqDj4QKl8KEeKL1jtbRARZdEP3O2
	 7ctZ3jToQsyKrhBhoNZ57Uu5qNQ3JEO5wgputcoxOn2heeqZqb4NiFb1S7NCW/07k+qJt
	 14x9q24dsDtC/sYBlCX03Y/8yCQ2CslP5D9kdZcdxLQSMpM2pzIdwNI0L3ZbfG2tgPYmT
	 M3o2CimnviB8e9Xs6hQW6aE9pCUFi3h2qCpprj28Ucx4w5FmbN7WP84nPGFRBk/HxNk0x
	 ipYLw3bN3LIOQuYWVLqXovO62Qw7Nby4oQnZg1VQBrL2oURKMGqtF03hQHGWAOj8sDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsTXcx66;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60890606A330;
	Fri, 11 Dec 2026 14:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsTXcx66
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9F7A1F00A13;
	Fri, 11 Dec 2026 14:06:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998019;
	bh=iKlIWErmhydVF25rmDJsRKsPEq8jJU4a4IeWqn4Vmjk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CsTXcx66oU34FNfuYHhJz6WKMkwbnuySnnMSMjIlhkW2Q1SiT6+kI6PAvqc9tWmmz
	 jEV1TKrdwPHLkADvfcHr94NhDnSV+6D0WMf8TGtvW+OqyGsiBajfuKjO/QUFd8g0X3
	 f1pYCx5EO7klluMSsPud8s7afwfe2LTbJjP7mQDNO3l5KP2G9AVudh+mJCSa9V0D6q
	 rcWPhr3sdRCHfnNIokJpwurLtc+jfwJYsjbzDgHhscEZr6MKqH8RVWSSfkLwACFH/j
	 hMkwTwwcvlY0ATvX8kVgakd6i3U6khqzyKAVrwtDM2ZWHGsT4N/1vobn/biaZxz7NG
	 XjUrgJxi0ygWg==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 09:06:09 -0500
Subject: [PATCH v2 03/23] NFS: add tracepoints for write congestion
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
Message-Id: <20261211-nfs-write-congestion-v2-3-decc926ca54e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6565; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=7P1jEN2T497dwtUBSNrbHBJsHSxsIgcYVdT64POG19A=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrHAN6ZtNT8rW+KjLvOrtaX4i42L5lbuiYhs6vr
 8QBuS1jSfiJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxwDegAKCRAADmhBGVaC
 FZ+qD/4scMSh8Q6ZpkPqixFKsvmGpDzSNo2k9vq2jrAYAhFp5LmSX3ylAEohM13hco0USdFvFXd
 TzCuQCfia9KWF1qlZEHg/2rNrunpN+FfP6BKsuxpBccGpY6blSXwf37GmuJmpCbI2RpUKIRADSz
 TzA/zCf/o3WImKYKXAqB77T3h8mAZiGMBM2tZ29S1StnLffic/3pJ/Qhb9DzUWXlYH7m7LiTD3S
 dcUWNKvLV9GgKQAtnN11lqRsJoT37b0uqswxvgXViwcDIMqYAywHRgZ688+xpcv8QU96yPNYkYj
 Xbpl3b0W8vszY3lHYK9/1AoiHSqp5cInNTIiaMrHwM8TXZVvoA4TgGEQOvOyefnS7bgm/dN4MVE
 g6GtLcBP2A3FyjUiYxSzJjJARvkFEv6dT4BJ0Mo07ZbQhmd0kybac9z0iFri51hkigFF1kRIsec
 G2MzpAavdYa/nLkimQJBDgb4xZ/e3mvSM1RHQTBy/luH4D2rtLxsGl3OJPTIJydPPmXsLcGG032
 Okx4Z8N6vNP1qSiK9JlrywvJ0GI60dc1b8iqs1qtiuoFpvG1wKMIqUI5mwfwvEC2oLIVFFVOOh2
 rYo8MX7ga1MgGXdsTv5vQo4e6NBDk9cEgQl1MWeCmQ+zIxDlor78sN6JDNWFcYCN8ggZDV+1C0s
 aahOQY0AT7SpFzQ==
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
- nfs_write_congestion_wait: a writer found the server congested and
  waits for the flag to clear. If it has cleared in the meantime, the
  writer doesn't sleep, so this counts waits started, not sleeps.

Each reports the server (the nfs_client's hostname, and whether it is
a pNFS data server), the in-flight count and the threshold that
applied. NFSv4.1 data server clients aren't marked NFS_CS_DS, so add
nfs_client_is_ds(), which also checks the role the server reported in
EXCHANGE_ID with is_ds_client(), which now takes a const pointer. Set
and clear the congested flag with xchg() so that only the transitions
are traced. The wakeups and the flag's meaning are unchanged. The flag
change and its event are not done atomically, so two transitions very
close together can be traced in the opposite order.

For now the count is per nfs_server and in folios, and the client
hostname does not distinguish two mounts of one server. Later patches
move the count to the nfs_client and switch it to bytes; the events
keep their names and report the new count.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/internal.h | 18 ++++++++++++++++++
 fs/nfs/nfs4_fs.h  |  2 +-
 fs/nfs/nfstrace.h | 43 +++++++++++++++++++++++++++++++++++++++++++
 fs/nfs/write.c    | 21 ++++++++++++++++-----
 4 files changed, 78 insertions(+), 6 deletions(-)

diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index f3ca9be5e08a..3c491c8a9c96 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -226,6 +226,24 @@ void nfs_server_copy_userdata(struct nfs_server *, struct nfs_server *);
 
 extern void nfs_put_client(struct nfs_client *);
 extern void nfs_free_client(struct nfs_client *);
+
+/*
+ * Is @clp used to reach a pNFS data server? NFSv3 data server clients are
+ * marked NFS_CS_DS. NFSv4.1 ones are not, and may be shared with a
+ * metadata server mount, so go by the role the server reported in
+ * EXCHANGE_ID.
+ */
+static inline bool nfs_client_is_ds(const struct nfs_client *clp)
+{
+	if (test_bit(NFS_CS_DS, &clp->cl_flags))
+		return true;
+#if IS_ENABLED(CONFIG_NFS_V4)
+	return is_ds_client(clp);
+#else
+	return false;
+#endif
+}
+
 void nfs_cb_idr_remove(struct nfs_client *clp);
 extern struct nfs_client *nfs4_find_client_ident(struct net *, int);
 extern struct nfs_client *
diff --git a/fs/nfs/nfs4_fs.h b/fs/nfs/nfs4_fs.h
index 2ad2efc43bb9..1bf0b38f7f58 100644
--- a/fs/nfs/nfs4_fs.h
+++ b/fs/nfs/nfs4_fs.h
@@ -398,7 +398,7 @@ is_ds_only_client(struct nfs_client *clp)
 }
 
 static inline bool
-is_ds_client(struct nfs_client *clp)
+is_ds_client(const struct nfs_client *clp)
 {
 	return clp->cl_exchange_flags & EXCHGID4_FLAG_USE_PNFS_DS;
 }
diff --git a/fs/nfs/nfstrace.h b/fs/nfs/nfstrace.h
index a32c76df72db..b49f75b615be 100644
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
+			__field(long, inflight)
+			__field(long, limit)
+			__string(dstaddr, clp->cl_hostname)
+			__field(bool, ds)
+		),
+
+		TP_fast_assign(
+			__entry->inflight = inflight;
+			__entry->limit = limit;
+			__assign_str(dstaddr);
+			__entry->ds = nfs_client_is_ds(clp);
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

