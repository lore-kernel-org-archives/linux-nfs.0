Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450427;
	b=ks+HrM+kEa080cBlQZxhsqAZQXSBTXri7bUIUQQyJjCWVj2NXoe0M4A6yH+AdtPMpdSP
	 y/GXURQNyFiw18lPej8Jc3yjR7QCXwDXCUjzX0cwSZhTilxvKcww9LgdXYM4knHPKUh+a
	 sr6g8fbG6gIbHLzXt0zVF8C7NA27AwpxqlOZagyj4aR3oJjJsKH56Z2X7itW8VX+I/Ie5
	 MA1XEbupmEmCZT0xFsQnAZqsaO8mG7sQpUaQBrBSQh/FrCy0mdmB0eqs82ZOP8omWkGEL
	 s1JfcGt0h4m06j1lLK19T7rBaNnPhJccPm4+jpwY2azLJzLzBO2Nl+KQV12e5XB+ssA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450427;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B6/Rzk+WwY798crX+u/dvzQERTHACTnx7lc1YdXj6x4=;
	b=Fylq+a35Itf3ZOpUOHiurUi4LKfxcZnLsTl4hu+LMqL7h3QwivpM6INyBoVxm0gcEB2I
	 fCMw8yBtuBk04JYjcn/0FZtPUc2zLBS/VTTYlEAdPTCFnYbycDXvyEXHXP+uf+xyG458b
	 LaceWmN4rqqAXJHhxyBPG76PB0E3eu4pz64HBojoHTQz+Otp0z14ER+08+ZfMb2YTYLLz
	 2WCEfWrwRuVSZQ0zMXWPRvZzJU7cP3EqNAYZFQopO5Wsq4fR0cMrcnpdxYi5AjQ1AHSuX
	 jttG5T5VPI2iQUzc3LHnE13s4eq8Vtpupplr+WwQA8KeJ0U4j/6SX0j+sJRNWAqIrYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=c6zfZjfC;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E198606A329;
	Wed, 16 Dec 2026 19:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E198606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=c6zfZjfC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=B6/Rzk+WwY798crX+u/dvzQERTHACTnx7lc1YdXj6x4=; b=c6zfZjfCB2KmLc9h3gsJJ9YRRK
	INI+VJUWfiLN3IgBIj1KTDyhyKo9Q8bsVdDJkBixfdF0rW9bqsCFhNIDoGHesPsG7kUapL7I19y+C
	WEdHsJL5gBVxikCFR/jlFI7DLbC8S4ct8jFhuwzldAKaPgaVBOjXt8FjH0dQRChp5ysN/3lBL325S
	JY28xTnGrmCi3fEe8QiSTjWZVsBNyL68WdEngLkHAL0jcKLTq5B8DW9piO5pj9Oyw00HTVcXwQYzE
	jZk8q6qJyz5FpfkfE8HzRc5fXduO0B/gq3gjYBHn/hXF+N7AZTWnwFLU2whnujwg23a918fy3zd9G
	zCCeYvenogFDpR1Gu83+Pxv96lG2DnCm79vLjoTQlFzrrxc+LqYCDID5kcLSqvKYciPTSjPBhmGUN
	JdyFYTdRqDBvztOPvXWSuny24pUccdPc0RKb5OOZfT88loWHBHPK3p88OANYhaHQA8VSS3ng7rcSc
	POj9lMtmY2W112vovJR9flUG;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xduxq-00000003o45-2iI9;
	Wed, 16 Dec 2026 19:47:02 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-rdma@vger.kernel.org
Cc: metze@samba.org,
	Ammar Ratnani <ammrat13@gmail.com>,
	stable@vger.kernel.org,
	Bernard Metzler <bernard.metzler@linux.dev>,
	Leon Romanovsky <leon@kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Yunseong Kim <yunseong.kim@est.tech>,
	Yunseong Kim <yunseong.kim@ericsson.com>,
	Jacob Moroni <jmoroni@google.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Sean Hefty <shefty@nvidia.com>,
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
Subject: [PATCH v2 2/3] RDMA/cm: Report a DREQ that can't be sent as IB_CM_DREQ_ERROR
Date: Wed, 16 Dec 2026 20:46:45 +0100
Message-ID: <94cce33d20131b26328d1a0caa7e73a10bef73f9.1797450146.git.metze@samba.org>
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

If ib_send_cm_dreq() can't allocate or post the DREQ, it moves the
cm_id to IB_CM_TIMEWAIT and returns an error, but there is no DREP and
no send error, ib_cm only reports IB_CM_TIMEWAIT_EXIT later. rdma_cm
drops that while it's still in RDMA_CM_CONNECT, it only passes it on
in RDMA_CM_DISCONNECT, so a caller of rdma_disconnect() waiting for
RDMA_CM_EVENT_DISCONNECTED waits forever. That happens when the MAD
can't be sent, e.g. if the address handle can't be created or the
allocation or the post of the MAD fails. The same happens to an
established connection when ib_cm sends a DREQ for it because of a
stale connection and that fails.

Report it as IB_CM_DREQ_ERROR, like a DREQ that failed, with send_status
IB_WC_GENERAL_ERR. rdma_cm reports that as RDMA_CM_EVENT_DISCONNECTED
with -ETIMEDOUT, like any DREQ error, srp and IPoIB CM (which only gets
a DREQ from ib_cm for a stale connection) ignore IB_CM_DREQ_ERROR, srpt
only logs it.

The event is delivered like a received one: in order with the other
events ib_cm queues for the cm_id, so also before the
IB_CM_TIMEWAIT_EXIT of the timewait it just entered, and never from the
context of the caller, which may hold the handler_mutex of rdma_cm. If
no event of the cm_id is being delivered, the event is delivered from
cm.wq and further events are queued behind it until then. Like for
received MADs and IB_CM_USER_ESTABLISHED no reference is held while it
is queued on cm.wq, the cm_id is looked up again by its local id, which
is allocated cyclically from a 32-bit space, so cm_destroy_id(), which
may run on cm.wq itself, never waits for it. Like other handlers check
the state, cm_local_work_handler() doesn't deliver it once
cm_destroy_id() started, behind an event that is being delivered it's
handled like the other queued events. A DREQ that was posted but not
answered is still reported by cm_process_send_error() directly from the
send handler, as before.

A connection gets one work for such a local event before our REQ or REP
is sent, so this error path, which is often taken because an allocation
failed, doesn't depend on an allocation. One is enough for a connection,
as a DREQ is only sent once. An active cm_id gets it in
ib_send_cm_req(), unless it still has one from a previous connection,
allocated without holding cm_id_priv->lock, so the new allocation only
makes ib_send_cm_req() fail with -ENOMEM if it needs one. A passive
cm_id gets it in cm_req_handler(), once a listener was found and before
the cm_id is visible to others, as only that cm_id can send a REP, so
ib_send_cm_rep() doesn't allocate. If that allocation fails,
cm_destroy_id() with -ENOMEM drops the REQ instead of rejecting it, so
the peer retries it. Listen and SIDR cm_ids never reach
IB_CM_ESTABLISHED and get none. The cost is one cm_work per
connection, for the rare case that it's needed. Small helpers queue on
cm.wq unless the device is being removed and add a work in order, also
for cm_queue_work_unlock(). cm_enter_timewait() returns the cm_device
of the cm_id, which is checked for a running remove_one when the event
is queued, or NULL if the device is already removed and nothing was
changed.

This replaces the forced RDMA_CM_EVENT_DISCONNECTED of commit
ba88a28b47a7 ("RDMA/core: Force disconnect if DREP and DREQ fail"),
which was reverted, as it also forced that event for connections that
were never established. Here the event only comes for a connection
that was established in ib_cm, as a DREQ is only sent in
IB_CM_ESTABLISHED, and only once, as the cm_id leaves
IB_CM_ESTABLISHED. On the passive side an rdma_cm consumer may not
have seen RDMA_CM_EVENT_ESTABLISHED yet, if rdma_notify() raced with
the disconnect, like with a DREQ that was sent.

The kernel-doc of ib_send_cm_dreq() documents the new behaviour.

Suggested-by: Ammar Ratnani <ammrat13@gmail.com> # commit ba88a28b47a7 ("RDMA/core: Force disconnect if DREP and DREQ fail")
Fixes: a977049dacde ("[PATCH] IB: Add the kernel CM implementation")
Cc: stable@vger.kernel.org # 6.18.x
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
Backport note: this applies to 6.18.y and 7.3.y. 6.12.y and 6.6.y
predate fc0856c3a325 ("IB/cm: Rework sending DREQ when destroying a
cm_id"), there the DREQ is sent by cm_send_dreq_locked(), which
cm_destroy_id() also uses for an established cm_id, so they need their
own backport that doesn't queue the event while the cm_id is destroyed.
---
 drivers/infiniband/core/cm.c | 247 ++++++++++++++++++++++++++++++++---
 include/rdma/ib_cm.h         |   8 ++
 2 files changed, 238 insertions(+), 17 deletions(-)

diff --git a/drivers/infiniband/core/cm.c b/drivers/infiniband/core/cm.c
index 5347b7519a8d..14d3136c26d0 100644
--- a/drivers/infiniband/core/cm.c
+++ b/drivers/infiniband/core/cm.c
@@ -188,7 +188,7 @@ struct cm_work {
 	struct list_head list;
 	struct cm_port *port;
 	struct ib_mad_recv_wc *mad_recv_wc;	/* Received MADs */
-	__be32 local_id;			/* Established / timewait */
+	__be32 local_id;			/* Established / timewait, local events */
 	__be32 remote_id;
 	struct ib_cm_event cm_event;
 	struct sa_path_rec path[];
@@ -246,6 +246,10 @@ struct cm_id_private {
 
 	struct list_head work_list;
 	atomic_t work_count;
+	/* For an event ib_cm generates itself, see cm_alloc_local_work() */
+	struct cm_work *local_work;
+	/* Set by cm_destroy_id(), protected by lock */
+	bool destroying;
 
 	struct rdma_ucm_ece ece;
 };
@@ -904,27 +908,41 @@ static void cm_free_work(struct cm_work *work)
 	kfree(work);
 }
 
+/*
+ * To deliver the event to the user callback we have to drop the
+ * spinlock, however, we need to ensure that the user callback is single
+ * threaded and receives events in the temporal order. If there are
+ * already events being processed then thread new events onto a list,
+ * the thread currently processing will pick them up, or the local work
+ * queued on cm.wq that will process them, see cm_queue_local_work_locked().
+ * Returns true if the caller has to process the work itself.
+ */
+static bool cm_add_work_locked(struct cm_id_private *cm_id_priv,
+			       struct cm_work *work)
+{
+	lockdep_assert_held(&cm_id_priv->lock);
+
+	if (atomic_inc_and_test(&cm_id_priv->work_count))
+		return true;
+
+	list_add_tail(&work->list, &cm_id_priv->work_list);
+	return false;
+}
+
 static void cm_queue_work_unlock(struct cm_id_private *cm_id_priv,
 				 struct cm_work *work)
 	__releases(&cm_id_priv->lock)
 {
 	bool immediate;
 
-	/*
-	 * To deliver the event to the user callback we have the drop the
-	 * spinlock, however, we need to ensure that the user callback is single
-	 * threaded and receives events in the temporal order. If there are
-	 * already events being processed then thread new events onto a list,
-	 * the thread currently processing will pick them up.
-	 */
-	immediate = atomic_inc_and_test(&cm_id_priv->work_count);
+	immediate = cm_add_work_locked(cm_id_priv, work);
 	if (!immediate) {
-		list_add_tail(&work->list, &cm_id_priv->work_list);
 		/*
 		 * This routine always consumes incoming reference. Once queued
 		 * to the work_list then a reference is held by the thread
-		 * currently running cm_process_work() and this reference is not
-		 * needed.
+		 * currently running cm_process_work(), or the local work queued
+		 * on cm.wq will take one, and cm_destroy_id() frees what's left
+		 * on the work_list, so this reference is not needed.
 		 */
 		cm_deref_id(cm_id_priv);
 	}
@@ -988,7 +1006,50 @@ static struct cm_timewait_info *cm_create_timewait_info(__be32 local_id)
 	return timewait_info;
 }
 
-static void cm_enter_timewait(struct cm_id_private *cm_id_priv)
+/* Queues the work on cm.wq, unless the device started its remove_one */
+static bool cm_queue_delayed_work(struct cm_device *cm_dev,
+				  struct delayed_work *dwork,
+				  unsigned long delay)
+{
+	unsigned long flags;
+	bool queued = false;
+
+	spin_lock_irqsave(&cm.lock, flags);
+	if (!cm_dev->going_down)
+		queued = queue_delayed_work(cm.wq, dwork, delay);
+	spin_unlock_irqrestore(&cm.lock, flags);
+
+	return queued;
+}
+
+/*
+ * IB_CM_DREQ_ERROR for a DREQ that could not be allocated or posted is an
+ * event ib_cm generates itself for a cm_id. It's delivered like a
+ * received one: in order with the other events ib_cm queues on the
+ * work_list of the cm_id and never from the context of the caller,
+ * which may hold locks its cm_handler also takes.
+ *
+ * A connection gets one work for that before our REQ or REP is sent,
+ * which is enough, as a DREQ is only sent once for a connection: an
+ * active cm_id in ib_send_cm_req(), unless it still has one, a passive
+ * one when cm_req_handler() found its listener, as only that cm_id can
+ * send a REP. Listen and SIDR cm_ids never reach IB_CM_ESTABLISHED and
+ * get none.
+ *
+ * If a cm_id is reused for another connection, a local event of the
+ * previous connection that is still queued is delivered before the
+ * events of the new one, rdma_cm never reuses a cm_id.
+ *
+ * local_work is only accessed under cm_id_priv->lock, before the cm_id
+ * is visible to others and in cm_destroy_id().
+ */
+static struct cm_work *cm_alloc_local_work(void)
+{
+	return kzalloc_obj(struct cm_work);
+}
+
+/* Returns the cm_device, NULL if it's removed and nothing was changed */
+static struct cm_device *cm_enter_timewait(struct cm_id_private *cm_id_priv)
 {
 	int wait_time;
 	unsigned long flags;
@@ -998,7 +1059,7 @@ static void cm_enter_timewait(struct cm_id_private *cm_id_priv)
 
 	cm_dev = ib_get_client_data(cm_id_priv->id.device, &cm_client);
 	if (!cm_dev)
-		return;
+		return NULL;
 
 	spin_lock_irqsave(&cm.lock, flags);
 	cm_remove_remote(cm_id_priv);
@@ -1026,6 +1087,8 @@ static void cm_enter_timewait(struct cm_id_private *cm_id_priv)
 	 */
 	BUILD_BUG_ON(offsetof(struct cm_timewait_info, work) != 0);
 	cm_id_priv->timewait_info = NULL;
+
+	return cm_dev;
 }
 
 static void cm_reset_to_idle(struct cm_id_private *cm_id_priv)
@@ -1151,6 +1214,8 @@ static void cm_destroy_id(struct ib_cm_id *cm_id, int err)
 		break;
 	}
 	WARN_ON(cm_id->state != IB_CM_IDLE);
+	/* cm_local_work_handler() must not deliver an event from now on */
+	cm_id_priv->destroying = true;
 
 	spin_lock(&cm.lock);
 	/* Required for cleanup paths related cm_req_handler() */
@@ -1182,6 +1247,7 @@ static void cm_destroy_id(struct ib_cm_id *cm_id, int err)
 	cm_destroy_av(&cm_id_priv->av);
 	cm_destroy_av(&cm_id_priv->alt_av);
 	kfree(cm_id_priv->private_data);
+	kfree(cm_id_priv->local_work);
 	kfree_rcu(cm_id_priv, rcu);
 }
 
@@ -1515,6 +1581,8 @@ int ib_send_cm_req(struct ib_cm_id *cm_id,
 {
 	struct cm_av av = {}, alt_av = {};
 	struct cm_id_private *cm_id_priv;
+	struct cm_work *local_work;
+	bool need_local_work;
 	struct ib_mad_send_buf *msg;
 	struct cm_req_msg *req_msg;
 	unsigned long flags;
@@ -1524,15 +1592,30 @@ int ib_send_cm_req(struct ib_cm_id *cm_id,
 	if (ret)
 		return ret;
 
-	/* Verify that we're not in timewait. */
 	cm_id_priv = container_of(cm_id, struct cm_id_private, id);
+
+	/* Verify that we're not in timewait. */
 	spin_lock_irqsave(&cm_id_priv->lock, flags);
 	if (cm_id->state != IB_CM_IDLE || WARN_ON(cm_id_priv->timewait_info)) {
 		spin_unlock_irqrestore(&cm_id_priv->lock, flags);
 		return -EINVAL;
 	}
+	need_local_work = !cm_id_priv->local_work;
 	spin_unlock_irqrestore(&cm_id_priv->lock, flags);
 
+	/* A reused cm_id may still have one, see cm_alloc_local_work() */
+	if (need_local_work) {
+		local_work = cm_alloc_local_work();
+		if (!local_work)
+			return -ENOMEM;
+
+		spin_lock_irqsave(&cm_id_priv->lock, flags);
+		if (!cm_id_priv->local_work)
+			swap(cm_id_priv->local_work, local_work);
+		spin_unlock_irqrestore(&cm_id_priv->lock, flags);
+		kfree(local_work);
+	}
+
 	cm_id_priv->timewait_info = cm_create_timewait_info(cm_id_priv->
 							    id.local_id);
 	if (IS_ERR(cm_id_priv->timewait_info)) {
@@ -2160,6 +2243,18 @@ static int cm_req_handler(struct cm_work *work)
 		goto destroy;
 	}
 
+	/*
+	 * Only this cm_id can send a REP, see cm_alloc_local_work(), it's
+	 * not visible to others before cm_finalize_id().
+	 */
+	cm_id_priv->local_work = cm_alloc_local_work();
+	if (!cm_id_priv->local_work) {
+		/* -ENOMEM drops the REQ without a REJ, the peer retries it */
+		cm_deref_id(listen_cm_id_priv);
+		cm_destroy_id(&cm_id_priv->id, -ENOMEM);
+		return -ENOMEM;
+	}
+
 	memset(&work->path[0], 0, sizeof(work->path[0]));
 	if (cm_req_has_alt_path(req_msg))
 		memset(&work->path[1], 0, sizeof(work->path[1]));
@@ -2689,6 +2784,121 @@ static void cm_issue_dreq(struct cm_id_private *cm_id_priv)
 		cm_free_msg(msg);
 }
 
+static struct cm_work *cm_get_local_work(struct cm_id_private *cm_id_priv)
+{
+	struct cm_work *work;
+
+	lockdep_assert_held(&cm_id_priv->lock);
+
+	/* Each connection has one, see cm_alloc_local_work() */
+	work = cm_id_priv->local_work;
+	cm_id_priv->local_work = NULL;
+
+	return work;
+}
+
+/*
+ * If no event of the cm_id is being delivered, the event is queued on
+ * cm.wq, which is skipped once the device started its remove_one, then
+ * the event is dropped, rdma_cm reports RDMA_CM_EVENT_DEVICE_REMOVAL.
+ * Behind an event that is being delivered it's still delivered.
+ */
+static void cm_queue_local_work_locked(struct cm_id_private *cm_id_priv,
+				       struct cm_device *cm_dev,
+				       struct cm_work *work)
+{
+	lockdep_assert_held(&cm_id_priv->lock);
+
+	INIT_DELAYED_WORK(&work->work, cm_work_handler);
+	work->local_id = cm_id_priv->id.local_id;
+
+	/*
+	 * If events are being delivered, the thread delivering them picks
+	 * this one up in order.
+	 */
+	if (!cm_add_work_locked(cm_id_priv, work))
+		return;
+
+	/*
+	 * Otherwise it's delivered from cm.wq and further events are
+	 * queued behind it. Like for received MADs, no reference is held
+	 * while it is queued on cm.wq, cm_local_work_handler() looks up
+	 * the cm_id again: cm_destroy_id() waits for all references and
+	 * may run in a cm.wq work itself, which allows only one active
+	 * work per CPU, so it must not wait for this one.
+	 */
+	if (cm_queue_delayed_work(cm_dev, &work->work, 0))
+		return;
+
+	/* nothing was queued behind it, as we hold the lock */
+	atomic_dec(&cm_id_priv->work_count);
+	cm_free_work(work);
+}
+
+static int cm_local_work_handler(struct cm_work *work)
+{
+	struct cm_id_private *cm_id_priv;
+	bool destroying;
+
+	/*
+	 * Unlike cm_acquire_id() this doesn't compare the remote id, which
+	 * changes if the cm_id is reused for another connection, as the
+	 * cm_id must not miss the events queued behind this one. Local ids
+	 * are allocated cyclically from a 32-bit space, so another cm_id
+	 * only gets this local id while the work is queued if the whole id
+	 * space wraps around in the meantime.
+	 */
+	rcu_read_lock();
+	cm_id_priv = xa_load(&cm.local_id_table, cm_local_id(work->local_id));
+	if (cm_id_priv && !refcount_inc_not_zero(&cm_id_priv->refcount))
+		cm_id_priv = NULL;
+	rcu_read_unlock();
+
+	/* If the cm_id is destroyed, so are the events queued behind it */
+	if (!cm_id_priv)
+		return -EINVAL;
+
+	/*
+	 * The cm_id can still be found while cm_destroy_id() runs, like
+	 * other handlers check the state, don't deliver the event then.
+	 * cm_destroy_id() frees the events queued behind it.
+	 */
+	spin_lock_irq(&cm_id_priv->lock);
+	destroying = cm_id_priv->destroying;
+	spin_unlock_irq(&cm_id_priv->lock);
+	if (destroying) {
+		cm_deref_id(cm_id_priv);
+		return -EINVAL;
+	}
+
+	cm_process_work(cm_id_priv, work);
+	return 0;
+}
+
+/*
+ * Our DREQ could not be sent, so no DREP and no send error will report
+ * the end of the connection once the cm_id is in IB_CM_TIMEWAIT. Report
+ * it as IB_CM_DREQ_ERROR, like a DREQ that failed, with send_status
+ * IB_WC_GENERAL_ERR.
+ */
+static void cm_dreq_not_sent(struct cm_id_private *cm_id_priv)
+{
+	struct cm_device *cm_dev;
+	struct cm_work *work;
+
+	cm_dev = cm_enter_timewait(cm_id_priv);
+	if (!cm_dev)
+		return;
+
+	work = cm_get_local_work(cm_id_priv);
+	if (WARN_ON_ONCE(!work))
+		return;
+
+	work->cm_event.event = IB_CM_DREQ_ERROR;
+	work->cm_event.param.send_status = IB_WC_GENERAL_ERR;
+	cm_queue_local_work_locked(cm_id_priv, cm_dev, work);
+}
+
 int ib_send_cm_dreq(struct ib_cm_id *cm_id, const void *private_data,
 		    u8 private_data_len)
 {
@@ -2714,7 +2924,7 @@ int ib_send_cm_dreq(struct ib_cm_id *cm_id, const void *private_data,
 
 	msg = cm_alloc_priv_msg(cm_id_priv, IB_CM_DREQ_SENT);
 	if (IS_ERR(msg)) {
-		cm_enter_timewait(cm_id_priv);
+		cm_dreq_not_sent(cm_id_priv);
 		ret = PTR_ERR(msg);
 		goto unlock;
 	}
@@ -2725,7 +2935,7 @@ int ib_send_cm_dreq(struct ib_cm_id *cm_id, const void *private_data,
 	trace_icm_send_dreq(&cm_id_priv->id);
 	ret = ib_post_send_mad(msg, NULL);
 	if (ret) {
-		cm_enter_timewait(cm_id_priv);
+		cm_dreq_not_sent(cm_id_priv);
 		cm_free_priv_msg(msg);
 		goto unlock;
 	}
@@ -3870,6 +4080,9 @@ static void cm_work_handler(struct work_struct *_work)
 	case IB_CM_DREP_RECEIVED:
 		ret = cm_drep_handler(work);
 		break;
+	case IB_CM_DREQ_ERROR:
+		ret = cm_local_work_handler(work);
+		break;
 	case IB_CM_SIDR_REQ_RECEIVED:
 		ret = cm_sidr_req_handler(work);
 		break;
diff --git a/include/rdma/ib_cm.h b/include/rdma/ib_cm.h
index 4808a355de41..d9e9c454e077 100644
--- a/include/rdma/ib_cm.h
+++ b/include/rdma/ib_cm.h
@@ -425,6 +425,14 @@ int ib_send_cm_rtu(struct ib_cm_id *cm_id,
  * @private_data: Optional user-defined private data sent with the
  *   disconnection request message.
  * @private_data_len: Size of the private data buffer, in bytes.
+ *
+ * If the DREQ of an established connection can't be allocated or
+ * posted, the cm_id still enters IB_CM_TIMEWAIT, the error is returned
+ * and an IB_CM_DREQ_ERROR event follows. While the device is removed,
+ * the cm_id may stay in IB_CM_ESTABLISHED without an event, or the event
+ * may be dropped, rdma_cm reports RDMA_CM_EVENT_DEVICE_REMOVAL then.
+ *
+ * Return: 0 if the DREQ was sent, otherwise a negative errno.
  */
 int ib_send_cm_dreq(struct ib_cm_id *cm_id,
 		    const void *private_data,
-- 
2.43.0

