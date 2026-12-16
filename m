Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450432;
	b=sj/4Aq3dXOR0PVPgcOycB+RY4IHr62Ht7ceFjr2b1ypkc+8IgQk5N2SUau5TcMRHXwAg
	 SBeOy+6qNW4VIKtaTVxl954NTLkZAIp5CZuvylWyts7/Sv/kY9DXda32oe3iq1rrIb0n2
	 JqIWt0mlvhlfueEUiaeaieYTdRWoYILUIbXoHCWveqhLZ5g7R0FMqNINkmUbIgRXCO7r5
	 +WNO4KQss7JOovajvHbG2rtECp2oKtg2TR8jB4euk4nW2VV5CvaTxhIwu/QpWrUpMB46B
	 X110S8MMdNaR5te1BgrDeDRcfSh6sl9Wd2o9W1MHWelyan2aWmR/quSkHnVp7SPVa8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450432;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K2LBX28qY1f42MD+WNls34MeulLMO6FGpZ+KNqT1oZM=;
	b=bLgo0qD4m7v0kFnceFlEjayp+6M/y3UrAirUzjmPbm4SOTSluYD87SqjwI+M3IaKVzKc
	 VzOeRMtkv9djqyVRizGwHK2bseO4QU+Fn3LUJ22KLn07Qz/uk6NRWZaiPMdAtVOEUgwar
	 ARVzEx0aDmxEEdnVg9pRfmzSpTwlVlyZ7dKMd1IUSkyDGa5eq9C5hHyw7Sbso5XNyZUod
	 dDEyyKwIBOw7Ln5lMcsmDfQofjQGb9BVyvbwaOki3MNLHRhytO3b/q+ABoPRUVbO1Wnn6
	 RJAFBnGfeYLvN6Z287ATheAZ4wl78uCQoiZX0CaX1y6yM6ljPA0PIX9zjJPLMXodM2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=3ib99S2y;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E062606A31D;
	Wed, 16 Dec 2026 19:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E062606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=3ib99S2y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=K2LBX28qY1f42MD+WNls34MeulLMO6FGpZ+KNqT1oZM=; b=3ib99S2yYtr6cH9EnD5/JngIMx
	LM+IfPdP+LMariVGEIcrTkf/k4ZKDC3QkVTerQot7H8QSdRJtN3FBUa3op3IF11zQPq7uHg7QhFgh
	HX0GQ0+WfiWg/a0yvZmLLIZRDchD+gk7riHuyYzqHkkLTC1q9XG0MDMyrBGyNs+XfVAZsKd6wS0xM
	vxTr4DSqci2lF/Co0OYKLMOfT+OLWEYYue/J3tJcbG92uKsHxN0fem7Lt/Iuz6l5r7lp9i7JLhdT4
	Az8g/Oxsnx8l33KH7DpDTXh8MVtio+AchjnuWNC/ThVCse5ZAsJDl+ghSSRyZMeV21ia9p5DHM0o0
	9WKfbp0iUjObGyn68GeSpJXdvBtJqmMSbEczkq4J4PChC3GIfybAA8Um3Z719rPWf7/aZU+c5xSvF
	dc7g3G6tXo/zpg0WMIoPMJst/dGMkmp3oGrvXul5Z7TXGg9bVGS/j7B7quXvDLET74AeuQJk6si73
	uSyYQ4npFDSuR5PUoCNKZVbI;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xduxw-00000003o4k-28wB;
	Wed, 16 Dec 2026 19:47:08 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-rdma@vger.kernel.org
Cc: metze@samba.org,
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
Subject: [PATCH v2 3/3] RDMA/cm: Use cm_queue_delayed_work() in the remaining places
Date: Wed, 16 Dec 2026 20:46:46 +0100
Message-ID: <13bec7e5d001db9ead2943c6c7d63d5a52b2aa71.1797450146.git.metze@samba.org>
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

cm_enter_timewait(), cm_establish() and cm_recv_handler() still open
code what cm_queue_delayed_work() does: they queue a work on cm.wq
under cm.lock unless the device started its remove_one. Use the helper
there too.

No functional change.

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
 drivers/infiniband/core/cm.c | 26 ++++----------------------
 1 file changed, 4 insertions(+), 22 deletions(-)

diff --git a/drivers/infiniband/core/cm.c b/drivers/infiniband/core/cm.c
index 14d3136c26d0..55f96e1e292c 100644
--- a/drivers/infiniband/core/cm.c
+++ b/drivers/infiniband/core/cm.c
@@ -1074,12 +1074,8 @@ static struct cm_device *cm_enter_timewait(struct cm_id_private *cm_id_priv)
 	cm_id_priv->id.state = IB_CM_TIMEWAIT;
 	wait_time = cm_convert_to_ms(cm_id_priv->av.timeout);
 
-	/* Check if the device started its remove_one */
-	spin_lock_irqsave(&cm.lock, flags);
-	if (!cm_dev->going_down)
-		queue_delayed_work(cm.wq, &cm_id_priv->timewait_info->work.work,
-				   msecs_to_jiffies(wait_time));
-	spin_unlock_irqrestore(&cm.lock, flags);
+	cm_queue_delayed_work(cm_dev, &cm_id_priv->timewait_info->work.work,
+			      msecs_to_jiffies(wait_time));
 
 	/*
 	 * The timewait_info is converted into a work and gets freed during
@@ -4157,15 +4153,10 @@ static int cm_establish(struct ib_cm_id *cm_id)
 	work->mad_recv_wc = NULL;
 	work->cm_event.event = IB_CM_USER_ESTABLISHED;
 
-	/* Check if the device started its remove_one */
-	spin_lock_irqsave(&cm.lock, flags);
-	if (!cm_dev->going_down) {
-		queue_delayed_work(cm.wq, &work->work, 0);
-	} else {
+	if (!cm_queue_delayed_work(cm_dev, &work->work, 0)) {
 		kfree(work);
 		ret = -ENODEV;
 	}
-	spin_unlock_irqrestore(&cm.lock, flags);
 
 out:
 	return ret;
@@ -4219,7 +4210,6 @@ static void cm_recv_handler(struct ib_mad_agent *mad_agent,
 	bool alt_path = false;
 	u16 attr_id;
 	int paths = 0;
-	int going_down = 0;
 
 	switch (mad_recv_wc->recv_buf.mad->mad_hdr.attr_id) {
 	case CM_REQ_ATTR_ID:
@@ -4278,15 +4268,7 @@ static void cm_recv_handler(struct ib_mad_agent *mad_agent,
 	work->mad_recv_wc = mad_recv_wc;
 	work->port = port;
 
-	/* Check if the device started its remove_one */
-	spin_lock_irq(&cm.lock);
-	if (!port->cm_dev->going_down)
-		queue_delayed_work(cm.wq, &work->work, 0);
-	else
-		going_down = 1;
-	spin_unlock_irq(&cm.lock);
-
-	if (going_down) {
+	if (!cm_queue_delayed_work(port->cm_dev, &work->work, 0)) {
 		kfree(work);
 		ib_free_recv_mad(mad_recv_wc);
 	}
-- 
2.43.0

