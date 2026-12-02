Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215114;
	b=KkMW5yacIjoNlR7x0OJqmq0FkjB0PqQkXYiECAjP3r77fkNMZlvugfe+YwNSRKDcr13C
	 lIPyWoT9wF3WMBr0eSeO2Yk+Ed8udTr7KPZAzTExFNGNTjP+1N9m77pA8HxUUDV7NQeAZ
	 bi2uVz3nxC8TgPnvEaiQtlFuniObPozSwt2uxTtTkga0HZr/ddzXpTCB5/31Ohwsr9wnt
	 OKhwzdGUL0A28D6xolNSx0Ku6OuokO4RfaIlH+zDsmLoY51YqxUkWRByDnBRqIecUBcaL
	 1HE3ket+yULZEzfLOv09Nxn3L7yPxuR9raEo4UGAfUSq9MOZFEyNb9nufiQEdPjZbPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215114;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y63qq7Mhk93XzN532dJAkMDDlA4rtlQL6He5xBUT+pU=;
	b=EFt0mQwYnQK1Hbzx9E301w+3/JMrjPoav+FecyTGS03WzWWJYbYWx0Uyt0VXHwToAWj+
	 va65tBFoaDbt0Y2up8R+jaDXGhgrISLquLtpcJwkEtYx54bl2fZkWFtHpc2ucHZqnj5F6
	 bQ7sWaJD820Lf2+odvFOpaBN+19k5Cd9iTB7ndT/kN18T4wh7bwDrVRdodfquxiZ9zrix
	 vdLxujqh7Ox98+MQGLMHlnKipOJeg9BcfkCpj4uX2ByYvV+4KOnIB1SDkGlxu38Hd5cVd
	 unFmN8Pics71LjKXF6lrGkvLHQsgJQh2nJHJ0d4MMFdVdlOitA699JTAzkUH5rHTYEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=ZYvLX7X3;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84903606A33A;
	Wed,  2 Dec 2026 12:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84903606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=ZYvLX7X3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=y63qq7Mhk93XzN532dJAkMDDlA4rtlQL6He5xBUT+pU=; b=ZYvLX7X3bYrZ7mkNH4Np6fiFDE
	6xGyRlYEf+DGFhHGr9ZTvQej7O92lk+BPUc+uSh5s1RTI7Is00quaCwm+WOA+rwPLFh5wxV250so4
	E+O7vQk2HQH8lR3BSbA9Ah/BMtAYxpQhBYTNmdFbrYTcZQj02n/ZCBa83NUSeFoqMj/89987IGNER
	1pAJU6Zz+zj0J4I7Ghtj+EWCczmseLFg5LfEgNwk9ugFWbzQi3msID35WbmL4cZd9foxi4WJIhRJz
	cjQe13qc32sUz8p1SKwsne/gJ8PHdh8DbCSJWpW3nGLF1Abg46T+KbmXFbqjsCZPH1Ce4A3leRfKa
	XlTgrvQdjiGON37gFbd6hRLzeDsyMCxlcrsYXexgi2h6jB77D517SSTWNQhwLi18Fy+Yf040mauEM
	FY7xs6Yx8+f4jukbA73iDZjV3xJMWib9g7umsApsCptJ5SkQ2xs5fmx9A8IlG2ewHGuXJy5jRn191
	3wPt8DLyuck7V1sz5R+xRUsI;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xYjbR-00000000fhI-1PtN;
	Wed, 02 Dec 2026 12:38:29 +0000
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
	Ammar Ratnani <ammrat13@gmail.com>,
	Chuck Lever <cel@kernel.org>,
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
Subject: [PATCH 1/3] RDMA/cm: cancel the outstanding REQ or REP in ib_send_cm_rej()
Date: Wed,  2 Dec 2026 13:38:11 +0100
Message-ID: <9e2e036743b7c6ea4c982b53fd9b2d878351c42a.1796215022.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796215022.git.metze@samba.org>
References: <cover.1796215022.git.metze@samba.org>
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

ib_send_cm_rej() is allowed in IB_CM_REQ_SENT and IB_CM_MRA_REQ_RCVD,
but it only moves the cm_id to IB_CM_IDLE and sends the REJ, while our
REQ stays outstanding. It is retried and its send buffer keeps a
reference on the cm_id until all retries timed out, so a following
ib_destroy_cm_id(), which finds IB_CM_IDLE and doesn't cancel anything,
waits that long in cm_destroy_id(), about 76 seconds with the rdma_cm
defaults. The peer also keeps getting the REQ after the REJ.

This is needed for the following patch "RDMA/cma: reject a pending
IB/RoCE connect in rdma_disconnect()", which aborts a connect without
an answer from the peer, when the rdma_cm_id is destroyed afterwards:

  cm_destroy_id+0x23b/0x630 [ib_cm]
  ib_destroy_cm_id+0x10/0x20 [ib_cm]
  _destroy_id+0xd8/0x390 [rdma_cm]
  destroy_id_handler_unlock+0x56/0xb0 [rdma_cm]
  rdma_destroy_id+0x21/0x30 [rdma_cm]
  smbdirect_socket_destroy_sync+0x48f/0x9c0 [smbdirect]

cm_destroy_id() already cancelled the outstanding REQ (and our REP in
IB_CM_REP_SENT and IB_CM_MRA_REP_RCVD) before calling
cm_send_rej_locked(), so move that into cm_send_rej_locked() for all
callers.

Fixes: a977049dacde ("[PATCH] IB: Add the kernel CM implementation")
Cc: stable@vger.kernel.org
Cc: Bernard Metzler <bernard.metzler@linux.dev>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Yunseong Kim <yunseong.kim@est.tech>
Cc: Yunseong Kim <yunseong.kim@ericsson.com>
Cc: Jacob Moroni <jmoroni@google.com>
Cc: Bart Van Assche <bvanassche@acm.org>
Cc: Ammar Ratnani <ammrat13@gmail.com>
Cc: Chuck Lever <cel@kernel.org>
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
 drivers/infiniband/core/cm.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/core/cm.c b/drivers/infiniband/core/cm.c
index 5347b7519a8d..d16fc71ed5e6 100644
--- a/drivers/infiniband/core/cm.c
+++ b/drivers/infiniband/core/cm.c
@@ -1095,7 +1095,6 @@ static void cm_destroy_id(struct ib_cm_id *cm_id, int err)
 		break;
 	case IB_CM_REQ_SENT:
 	case IB_CM_MRA_REQ_RCVD:
-		ib_cancel_mad(cm_id_priv->msg);
 		cm_send_rej_locked(cm_id_priv, IB_CM_REJ_TIMEOUT,
 				   &cm_id_priv->id.device->node_guid,
 				   sizeof(cm_id_priv->id.device->node_guid),
@@ -1113,7 +1112,6 @@ static void cm_destroy_id(struct ib_cm_id *cm_id, int err)
 		break;
 	case IB_CM_REP_SENT:
 	case IB_CM_MRA_REP_RCVD:
-		ib_cancel_mad(cm_id_priv->msg);
 		cm_send_rej_locked(cm_id_priv, IB_CM_REJ_CONSUMER_DEFINED, NULL,
 				   0, NULL, 0);
 		goto retest;
@@ -2965,6 +2963,13 @@ static int cm_send_rej_locked(struct cm_id_private *cm_id_priv,
 	switch (state) {
 	case IB_CM_REQ_SENT:
 	case IB_CM_MRA_REQ_RCVD:
+		/*
+		 * Our REQ is still outstanding, it would otherwise be
+		 * retried and keep a reference on the cm_id until all
+		 * retries timed out.
+		 */
+		ib_cancel_mad(cm_id_priv->msg);
+		fallthrough;
 	case IB_CM_REQ_RCVD:
 	case IB_CM_MRA_REQ_SENT:
 	case IB_CM_REP_RCVD:
@@ -2979,6 +2984,8 @@ static int cm_send_rej_locked(struct cm_id_private *cm_id_priv,
 		break;
 	case IB_CM_REP_SENT:
 	case IB_CM_MRA_REP_RCVD:
+		/* the same for our outstanding REP */
+		ib_cancel_mad(cm_id_priv->msg);
 		cm_enter_timewait(cm_id_priv);
 		msg = cm_alloc_msg(cm_id_priv);
 		if (IS_ERR(msg))
-- 
2.43.0

