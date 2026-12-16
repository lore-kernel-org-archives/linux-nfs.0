Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450421;
	b=w0ljLstZBQjony1ZbIdUayvkIf4bZqJqzOo7aTNBgzigfLIq8rOtT3moHl3GCCmham/1
	 ILCVCC6HoP2tX7zjzCdoqvIsiie121nmMeztsOiafXMOfoBCjXXUL+4aBYuCgaKbVfTv2
	 OXWHY3l4sP3TfQxveGXrEZNg3ZYT3U/9gp/h3BMDzTqOcXy8CWP/Pa8ocLeAaQd0pcgEI
	 5ta6wPCjtzvWyLY60iOem8fAD0i9vzXGodGv9KWMb9XvC37ZXPj5D6LsI25VCns1E05u7
	 VU7RgCajDKHYHYQzveIDFl4v60p9xGWODE6/YiBakBmElCq6nKAjRma/tcl8U0VTQTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450421;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xmPZ+jDZcWh3RWdDdeG2cEPftoGETqUVUmn3ISmyQCE=;
	b=AYamOTtS8mifSn2OX+LrCMa66UaYJTGQbOA6tAZdUFeoxqHSJNOyqfM5HbYuISzOA4Q/
	 zoiU+1XFzVIxXPxOsHKKVyFDy/Ue5xC8fT2VkIvwbrzO/UEu/of/HUEa/2jMkxdptw9uw
	 tOuoo/TQWW7U2ag/yqSjFatFFyisf3DY9oH8i1VVQg23NRZwEhlB+kFW+WCgMi1QF7hpL
	 DgpOdf2b8VbRWiSiWiTzblIjxm0sKgmXpmp/bkmvkMC4NlYKuYDhegb1Bv3bhdnecMPiX
	 1yPe/tjZhVoDQ/41q6U0xZVPqN6fSkVD9zqReKpOYf4VUmY84XBYZ65U7D3uKbbUwQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=grdeUO8y;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E82AA606A338;
	Wed, 16 Dec 2026 19:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E82AA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=grdeUO8y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=xmPZ+jDZcWh3RWdDdeG2cEPftoGETqUVUmn3ISmyQCE=; b=grdeUO8yyIbWM1A8CFh56+asMO
	ACKmHsOleleYN/YRHUc0fU5fM6ejJtGIb+KgpcRmqe43UIQNzcmh6Yui6dkmeoPvWpy+JQyLbM5VD
	fZd4igFcsTT0s2uxklKY/fq+d62lAJtbm5my2YIGHGekeOs6re7sZ4wN4uBCfG8agWYJL64yHgYn1
	+izA1kQmddNeml1UxalcA8AbPnqNQw3VOKROp8rl1TSu6Ojew2UTG5XSSbCeKnd1aB50mxV9fuwQc
	u05mlKEtnrWyoIX3VqiDzePF7PVldPVweT3Dnt4abIM/dvaEBYCeY+VsDt8cNBWD+RCfSC/ShSryS
	VoEvEOHgJu72tW1v/aMHfq7Kz1krmU9NMzsEgtTZM2sMEJCrmzW6Ib7ZEtPeXnbLv7xncQbxgaivQ
	Yq+dYc9sy8bvhiyhY0btbywPQGlPbyMhkaFu+CpzzJ1qpJuCtKd/ilVPucqmOM7Z7T1TJzZVI/C6L
	42S2NcOvFSYGX1fAtJ8gisUs;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xduxk-00000003o3d-3LwQ;
	Wed, 16 Dec 2026 19:46:56 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-rdma@vger.kernel.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Bernard Metzler <bernard.metzler@linux.dev>,
	Leon Romanovsky <leon@kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Yunseong Kim <yunseong.kim@est.tech>,
	Yunseong Kim <yunseong.kim@ericsson.com>,
	Jacob Moroni <jmoroni@google.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Sean Hefty <shefty@nvidia.com>,
	Ammar Ratnani <ammrat13@gmail.com>,
	Chuck Lever <cel@kernel.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Li Xiasong <lixiasong1@huawei.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Trond Myklebust <trondmy@gmail.com>,
	Anna Schumaker <anna@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Yue Haibing <yuehaibing@huawei.com>,
	Zhang Changzhong <zhangchangzhong@huawei.com>,
	Wei Yongjun <weiyongjun1@huawei.com>,
	Tim Menninger <tmenninger@everpuredata.com>,
	linux-nfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] Revert "RDMA/core: Force disconnect if DREP and DREQ fail"
Date: Wed, 16 Dec 2026 20:46:44 +0100
Message-ID: <b8335a1ad305a584067dd74318797b8f0807d99b.1797450146.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797450146.git.metze@samba.org>
References: <cover.1797450146.git.metze@samba.org>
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

This reverts commit ba88a28b47a7.

It forces RDMA_CM_EVENT_DISCONNECTED whenever rdma_disconnect() can send
neither a DREQ nor a DREP, so also for an active IB/RoCE connect that is
still pending, i.e. for a connection that was never established, and
after a connect that already failed with RDMA_CM_EVENT_REJECTED or
RDMA_CM_EVENT_UNREACHABLE, if the caller calls rdma_disconnect() in its
cleanup. RPC/RDMA doesn't expect RDMA_CM_EVENT_DISCONNECTED in these
cases, which is a regression in v7.4-rc, see the first Link below.

The RPC/RDMA side is fixed by Li Xiasong's xprtrdma series ending
with "xprtrdma: Wake connect worker on device removal", which seems to
be too late for v7.4, so revert the commit, as Chuck suggested. The
problem the commit addresses, a caller waiting forever for
RDMA_CM_EVENT_DISCONNECTED when neither a DREQ nor a DREP could be
sent, is not new in v7.4. A following patch addresses it in ib_cm,
only for connections that were established.

Link: https://lore.kernel.org/linux-nfs/f491838c-f364-41a3-b886-ec75d281bf03@gmail.com/
Link: https://lore.kernel.org/linux-nfs/426096d5-42e7-4b67-9e85-f4da470d0a4f@app.fastmail.com/
Fixes: ba88a28b47a7 ("RDMA/core: Force disconnect if DREP and DREQ fail")
Cc: stable@vger.kernel.org # 7.4.x
Cc: Bernard Metzler <bernard.metzler@linux.dev>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Yunseong Kim <yunseong.kim@est.tech>
Cc: Yunseong Kim <yunseong.kim@ericsson.com>
Cc: Jacob Moroni <jmoroni@google.com>
Cc: Bart Van Assche <bvanassche@acm.org>
Cc: Sean Hefty <shefty@nvidia.com>
Cc: Ammar Ratnani <ammrat13@gmail.com>
Cc: Chuck Lever <cel@kernel.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Li Xiasong <lixiasong1@huawei.com>
Cc: Trond Myklebust <trondmy@kernel.org>
Cc: Trond Myklebust <trondmy@gmail.com>
Cc: Anna Schumaker <anna@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>
Cc: Olga Kornievskaia <okorniev@redhat.com>
Cc: Dai Ngo <Dai.Ngo@oracle.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Yue Haibing <yuehaibing@huawei.com>
Cc: Zhang Changzhong <zhangchangzhong@huawei.com>
Cc: Wei Yongjun <weiyongjun1@huawei.com>
Cc: Tim Menninger <tmenninger@everpuredata.com>
Cc: linux-rdma@vger.kernel.org
Cc: linux-nfs@vger.kernel.org
Cc: linux-cifs@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 drivers/infiniband/core/cma.c       | 34 ++++-------------------------
 drivers/infiniband/core/cma_trace.h |  1 -
 2 files changed, 4 insertions(+), 31 deletions(-)

diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index 337a49d1acf7..73170b15fc3d 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -4823,29 +4823,6 @@ int rdma_reject(struct rdma_cm_id *id, const void *private_data,
 }
 EXPORT_SYMBOL(rdma_reject);
 
-static int cma_force_disconnect(struct rdma_id_private *id_priv)
-{
-	struct cma_work *work;
-
-	work = kzalloc_obj(*work);
-	if (!work)
-		return -ENOMEM;
-
-	INIT_WORK(&work->work, cma_work_handler);
-	work->old_state = RDMA_CM_CONNECT;
-	work->new_state = RDMA_CM_DISCONNECT;
-	work->event.event = RDMA_CM_EVENT_DISCONNECTED;
-	work->event.status = -ECONNABORTED;
-
-	cma_id_get(id_priv);
-	work->id = id_priv;
-
-	trace_cm_force_disconnect(id_priv);
-
-	queue_work(cma_wq, &work->work);
-	return 0;
-}
-
 int rdma_disconnect(struct rdma_cm_id *id)
 {
 	struct rdma_id_private *id_priv;
@@ -4861,15 +4838,12 @@ int rdma_disconnect(struct rdma_cm_id *id)
 			goto out;
 		/* Initiate or respond to a disconnect. */
 		trace_cm_disconnect(id_priv);
-		if (!ib_send_cm_dreq(id_priv->cm_id.ib, NULL, 0)) {
+		if (ib_send_cm_dreq(id_priv->cm_id.ib, NULL, 0)) {
+			if (!ib_send_cm_drep(id_priv->cm_id.ib, NULL, 0))
+				trace_cm_sent_drep(id_priv);
+		} else {
 			trace_cm_sent_dreq(id_priv);
-			goto out;
-		}
-		if (!ib_send_cm_drep(id_priv->cm_id.ib, NULL, 0)) {
-			trace_cm_sent_drep(id_priv);
-			goto out;
 		}
-		ret = cma_force_disconnect(id_priv);
 	} else if (rdma_cap_iw_cm(id->device, id->port_num)) {
 		ret = iw_cm_disconnect(id_priv->cm_id.iw, 0);
 	} else
diff --git a/drivers/infiniband/core/cma_trace.h b/drivers/infiniband/core/cma_trace.h
index 3d05d8e80856..3456d5f3aa47 100644
--- a/drivers/infiniband/core/cma_trace.h
+++ b/drivers/infiniband/core/cma_trace.h
@@ -61,7 +61,6 @@ DEFINE_CMA_FSM_EVENT(send_sidr_rep);
 DEFINE_CMA_FSM_EVENT(disconnect);
 DEFINE_CMA_FSM_EVENT(sent_drep);
 DEFINE_CMA_FSM_EVENT(sent_dreq);
-DEFINE_CMA_FSM_EVENT(force_disconnect);
 DEFINE_CMA_FSM_EVENT(id_destroy);
 
 TRACE_EVENT(cm_id_attach,
-- 
2.43.0

