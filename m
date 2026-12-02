Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215121;
	b=fz6docBHhZ8RVY48O4ffQR4bv3KF29iYYBF5NMEN5OJ/8Dfkl2QjnkFETCek9svyply1
	 YlutU+moKYucLLrtXYaYo46lBkX/fCOQ4cgT1Z06+1KjtvJkYFmyv53J8QmJRnea2girp
	 IxuU9sifqjBdEFJ0wFgbQB5pTYqIWfPi8nihOyhkmjq3meqWMZCit6vDTGWUnQmhKETID
	 0oF/De4LQ7EzbDMy2NrBwgWMV416zee/aJHJVU3v854JEQlJvzR2J5UrHtl62w4smSVbJ
	 11ulXMWODWRO5Z7Lwud2MICZ5I1rl/RikfTO5xNiHPUeY6dRbM5pMDF+nriuHH8R5nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215121;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=73FwrElM3TRMXCZUif/RytJIbfVDqtcvve4/LExKhKA=;
	b=P4+irCtqkbvMGQKLekkweVqqISf+S1fn7dCQxggS36zuiaHnKx1kqltlnAu/l7pEa4Aj
	 bWco22xW/GiYmMwwPCb/39YpepgsLfQ4xy4P985SdCaGyWd7yuzGuye+yurXia5z4Iq8d
	 a+qQnzIJc2/soKlYaROaLBLX6B1uFuTCkTWqh8hpSyMMlE/7JK6VM1B7FKpAHCDkthBzU
	 nA9gjWDRZZL5nrmXATqx8ape4jQRDFFOlQUCUNIkq2MVhijMpPTJBQU4tnInmKS/cVaVt
	 pUidq4XvCSCxjS8inhvoT83Am3oe+htNMZ34trIVG2ugETySjxVk7vxMxjX9d/K8p2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Y20zVwrT;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE77C606A336;
	Wed,  2 Dec 2026 12:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE77C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Y20zVwrT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=73FwrElM3TRMXCZUif/RytJIbfVDqtcvve4/LExKhKA=; b=Y20zVwrTkrBlNF9Z0rI2Xz5RnI
	/p0EduoKCRr0Am4Tdn6w+cWxMg+Pf9t3Kx0hvjyEVqHOlgHhJ3qpvji9DO/lj+0S0N40aOvI+uCvJ
	L3n0I0/l2MhOJLzFXjt6ip1RsJc0+qLyovlPv5J8ACcivoECq/feTFKI6X5xLfME9HrPdATxJ1AZ7
	jRdwSCIYu1Hi2j5GesDULefCW1FC7uvyDFO83xPiJZ3yIK1GveblRicyLXiJ9URl+jpKuYyynZUYU
	ILqUeZVeJ31dt/lfGRaRYXJ+IwIAoR5+6CmE/nlB8DtXdVyoHo3+lPR0Qv4N1/UdxtJpoQym2/96X
	TXphqYmwPWb7uwWU8YzabW+3f0gQtJG4sSO+mnS1lB+r1iT+wedMo1frpj3mqw5oqYazfWZQUINld
	YsNSN+w/llqrhKTwJVLB/4KscgVdRD/+gK8wOQtguJMul7WWREVNhga6TNxefrJCbyp9eeO2QVfCC
	en+nQK/voPqQd7K2L8Bo3kyS;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xYjbY-00000000fhp-3NzZ;
	Wed, 02 Dec 2026 12:38:37 +0000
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
Subject: [PATCH 2/3] RDMA/cm: add ib_cm_reject_pending_connect()
Date: Wed,  2 Dec 2026 13:38:12 +0100
Message-ID: <82e30641e75a574b3f98766b63cc603ebf0b8222.1796215022.git.metze@samba.org>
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

rdma_disconnect() needs to know whether an active connect it aborts
was still waiting for the REP or whether the REP already arrived, as
in the latter case the REP upcall reports the failed connect itself.

Checking cm_id->state before calling ib_send_cm_rej() is racy, as
ib_send_cm_rej() also succeeds in IB_CM_REP_RCVD and
IB_CM_MRA_REP_SENT, so a REP arriving in between would be rejected
without the caller noticing.

Add ib_cm_reject_pending_connect(), which only rejects a pending
active connect and returns the former state, with the check and the
REJ done under cm_id_priv->lock. As cm_send_rej_locked() moves the
cm_id to IB_CM_IDLE before sending the REJ, the connect counts as
aborted even if sending the REJ fails.

This is needed for the next patch "RDMA/cma: reject a pending IB/RoCE
connect in rdma_disconnect()".

Fixes: ba88a28b47a7 ("RDMA/core: Force disconnect if DREP and DREQ fail")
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
 drivers/infiniband/core/cm.c | 34 ++++++++++++++++++++++++++++++++++
 include/rdma/ib_cm.h         | 17 +++++++++++++++++
 2 files changed, 51 insertions(+)

diff --git a/drivers/infiniband/core/cm.c b/drivers/infiniband/core/cm.c
index d16fc71ed5e6..9d43097a6ef0 100644
--- a/drivers/infiniband/core/cm.c
+++ b/drivers/infiniband/core/cm.c
@@ -3025,6 +3025,40 @@ int ib_send_cm_rej(struct ib_cm_id *cm_id, enum ib_cm_rej_reason reason,
 }
 EXPORT_SYMBOL(ib_send_cm_rej);
 
+int ib_cm_reject_pending_connect(struct ib_cm_id *cm_id,
+				 enum ib_cm_state *old_state)
+{
+	struct cm_id_private *cm_id_priv =
+		container_of(cm_id, struct cm_id_private, id);
+	unsigned long flags;
+	int ret = -EINVAL;
+
+	spin_lock_irqsave(&cm_id_priv->lock, flags);
+	*old_state = cm_id->state;
+	switch (cm_id->state) {
+	case IB_CM_REQ_SENT:
+	case IB_CM_MRA_REQ_RCVD:
+	case IB_CM_REP_RCVD:
+	case IB_CM_MRA_REP_SENT:
+		/*
+		 * cm_send_rej_locked() moves the cm_id to IB_CM_IDLE
+		 * before it sends the REJ, so the connect is aborted
+		 * even if sending the REJ fails, the peer then
+		 * notices via its own timeout.
+		 */
+		cm_send_rej_locked(cm_id_priv, IB_CM_REJ_CONSUMER_DEFINED,
+				   NULL, 0, NULL, 0);
+		ret = 0;
+		break;
+	default:
+		break;
+	}
+	spin_unlock_irqrestore(&cm_id_priv->lock, flags);
+
+	return ret;
+}
+EXPORT_SYMBOL(ib_cm_reject_pending_connect);
+
 static void cm_format_rej_event(struct cm_work *work)
 {
 	struct cm_rej_msg *rej_msg;
diff --git a/include/rdma/ib_cm.h b/include/rdma/ib_cm.h
index 4808a355de41..87071479f194 100644
--- a/include/rdma/ib_cm.h
+++ b/include/rdma/ib_cm.h
@@ -480,6 +480,23 @@ int ib_send_cm_rej(struct ib_cm_id *cm_id,
 		   const void *private_data,
 		   u8 private_data_len);
 
+/**
+ * ib_cm_reject_pending_connect - Rejects an active connect that is not
+ *   established yet.
+ * @cm_id: Connection identifier of the active side.
+ * @old_state: Returns the state of @cm_id before.
+ *
+ * Unlike ib_send_cm_rej() this only rejects in IB_CM_REQ_SENT,
+ * IB_CM_MRA_REQ_RCVD, IB_CM_REP_RCVD and IB_CM_MRA_REP_SENT, and the
+ * state check and the REJ are done atomically, so the caller knows
+ * whether a REP arrived before. @cm_id is in IB_CM_IDLE afterwards,
+ * even if the REJ could not be sent.
+ *
+ * Returns 0 if the connect was rejected, -EINVAL otherwise.
+ */
+int ib_cm_reject_pending_connect(struct ib_cm_id *cm_id,
+				 enum ib_cm_state *old_state);
+
 /**
  * ib_prepare_cm_mra - Prepares to send a message receipt acknowledgment to a
  *   connection message in case duplicates are received.
-- 
2.43.0

