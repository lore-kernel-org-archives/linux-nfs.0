Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681189;
	b=Mrb7B20BS0Ub7ya5e9nVDmKUUrnwdcK3X3nnb164cpRbj0Si8/AtyPPotHNrCc6B/+eH
	 QSeV9Y//VUcczk18aqn/AUq8tAUUDUHawdWnTM4qtOPKA4uA/us55J1PtN6tz3gorD1Lo
	 z69hXfZJn95s5RuI7HnAUh5ei2UbBSL+Va8Cs1nCq6NcLp0J+bRCTJd/b9jXfnucpPFaz
	 8W157fy6c1WGEC2EIVJQHef+bFJL9hin2ywam2K/2oq7uQLh70Ivbks85uuvAoMC62vro
	 F5Fugwni2jcskARSPX1rAzqGrel0AbiN5PlmwV5fws65biO5tapf5NZNChEkRmzdp0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681189;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Z2vUtYcu/J0y0KKLC2m9K5kR4y59lWb+fNkqvhXnitU=;
	b=sO8rKBkdPxLzFYx7TU82WSfJbEwO5Sh5mmJYeDbMWsCElQEZz6QoPNxCF5jYoZO0YAr1
	 dYW77jt/JOlb9RESHTwsjSg4lIveW6mWBhENrZM8URylMMS1EKRTgjQ/QsOpUj3BPF4o/
	 /ppV/fo2yAbAjnWWrVSWbsJawrHBXnx9GqVarKpb1Pr8uCGmG0UEhqYj0taSBWwVYxS/S
	 5GrlbUfHT9CC2h51FVxsv081zH+QfJQzpZo9o5mTP7PTE5Ia0YMJI/pTccDWlZDiLx5Dn
	 fAwBajcNf9M+kGs0vkZrPXddctugCVNvzq7D6fz2h55N5t4UVBJ43Um7d9605B/c1rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaUrStQG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644DC606A336
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 22:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaUrStQG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7749D1F00A13;
	Mon,  7 Dec 2026 22:06:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681189;
	bh=Z2vUtYcu/J0y0KKLC2m9K5kR4y59lWb+fNkqvhXnitU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YaUrStQGd7vnUQYs39H5f2RIU9SHa/keXADvdZivKfReN4tZT8DfwO+vY/TPdvo8p
	 4IBU5sp6Jm36/LKaA6vySzg6PEyIAnDbnnTAbDfmCp621PtJt80D4WT4l2kWYBE/Mu
	 pKnd2hhOzbxYLzkGG0c43o33LeQhN4ZKcM9/TsMAkTxtp749M4z44/9WdxKVotX9T9
	 KgBLuoOzzoUiWbq+4q50VpPBRBwd+OYxrRL4LXO1j2/wpvbEQ0QI7+GoDV5CDKOupq
	 qnQi0pJ8qA5F1mXzx2oMQBTJoxVcCXajfdlBbrkOqKutET7I7ZAcQ9WADRoWq6pTE8
	 ys9Rq9hyf3JLw==
From: Chuck Lever <cel@kernel.org>
Date: Mon, 07 Dec 2026 17:06:17 -0500
Subject: [PATCH v3 3/3] SUNRPC: Set MSG_MORE on all but the last record in
 a send batch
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
Message-Id: <20261207-svctcp-next-v3-3-9782b891082c@kernel.org>
References: <20261207-svctcp-next-v3-0-9782b891082c@kernel.org>
In-Reply-To: <20261207-svctcp-next-v3-0-9782b891082c@kernel.org>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=4496; i=cel@kernel.org;
 h=from:subject:message-id; bh=DHQKWCD0iaUh9R5r4hfjIT1hgtgfZhceJZGmG7sUP54=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrFy3gawBMqdDYfabCX9ZpVq7zdI3PefSRgekZU
 QL1Y6ic7mmJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxct4AAKCRAzarMzb2Z/
 l/4CD/4/LfK+jWnDL/JdGlNW4/UpfOEiGcaCWrFjplXox9eywTbM1sDn19pFbFBT1jslutuhTTf
 /S2KoTFIG2asBGLR8GmkR8AJEfqwouaGA2hXQwaSrg1WssxzLwZjruXxThJh/aPrRv78ZEVNDVd
 0lBS6BVBIEITJ7gdmz9tZCSa42jCDWc3Z7sf1NiVcwWGweKIyL2I05CPrkoThYhNTwk2N8qx1wZ
 LZ48yh71PSzkKgw1VEHpUDZbI6VxUUS8rBm3QnNprx/Zya4w2OSSSKfU7TEHWY9xpL8Zn2wUURe
 zbThe36mOnXUtlJA4taHUfJ9+jURXMbGlZAdAyERfmrZ1hE00qc6mQB4ooGHtTZx0A2jWbANFiP
 kNO9tCz6tQJD4JJZobS4MQ/yAE+rEQ5atg0b7A+fhHMhJaiwfIhCFerw8DRMthArfbKJAym4q4h
 VXMEbGKW9HbUGdTU4b5ZwIvvDczWynyUEZR8oyZyoyObCvGpKErncJlP3DpKpvwf/gR/saMD9iM
 YzulM9kuIPZyIdFLZ3pXHXO18o1QnwII11Cb0WoJe4bP/7K0LfsTMMnfhBSa/l6qSGDq6eiaZnW
 vp94l7+mJdR4NQ550Y+cQjBncXm4WIW/T4nvEE5nu0OfzrgTffXLaED7uX+x8uDOJ/ronyG96tl
 //iY5AMTi/xBF9Q==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

NFSD's TCP sockets run with TCP_NODELAY, so each sock_sendmsg() call
in svc_tcp_combine_sends() pushes the last partial segment of its
record onto the wire before the next record is written. A batch of
small replies leaves as at least one segment per record, even though
every record in the batch is already queued.

Pass MSG_MORE on every record except the last one in the batch. TCP
then holds the partial tail of each record and sends that tail with
the start of the next record. The final sock_sendmsg() call, without
MSG_MORE, pushes whatever remains. When the transport dies mid-batch,
the remaining entries are not sent, and the held data stays on a
socket that is already being closed.

A record whose marker allocation fails is never written. Had its
predecessor already gone out with MSG_MORE, nothing would push that
held tail. Allocate the markers for the whole batch before the first
write, and drop each backchannel Call whose allocation fails from
the batch, so the last record actually written goes without
MSG_MORE. A reply whose allocation fails stays in the batch and
closes the transport when its turn comes.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 net/sunrpc/svcsock.c | 58 +++++++++++++++++++++++++++++++++++-----------------
 1 file changed, 39 insertions(+), 19 deletions(-)

diff --git a/net/sunrpc/svcsock.c b/net/sunrpc/svcsock.c
index 1ddf7769cb56..a96acd1fb3eb 100644
--- a/net/sunrpc/svcsock.c
+++ b/net/sunrpc/svcsock.c
@@ -1364,6 +1364,7 @@ struct svc_pending_send {
 	unsigned int		msg_flags;
 	ktime_t			*xtime;
 	struct bio_vec		*bvec;
+	void			*frag;
 	int			count;
 	struct completion	done;
 	int			result;
@@ -1446,10 +1447,9 @@ static void svc_tcp_combine_sends(struct svc_sock *svsk, struct svc_xprt *xprt,
 {
 	/* The allocating thread decides what reclaim is safe. */
 	gfp_t gfp = rpc_task_gfp_mask();
-	struct llist_node *pending, *node, *next;
+	struct llist_node *pending, *node, *next, **link;
 	struct svc_pending_send *ps;
 	bool transport_dead = false;
-	void *buf;
 	int sent;
 
 	/*
@@ -1460,7 +1460,36 @@ static void svc_tcp_combine_sends(struct svc_sock *svsk, struct svc_xprt *xprt,
 	if (!pending)
 		return;
 
+	/*
+	 * Attach every marker before the first write, so that MSG_MORE goes
+	 * only on a record that another record follows in the batch.
+	 */
+	for (link = &pending; (node = *link); ) {
+		next = node->next;
+		ps = container_of(node, struct svc_pending_send, node);
+		if (ps->count >= 0) {
+			ps->frag = svc_tcp_set_marker(svsk, ps->bvec,
+						      ps->marker, gfp);
+			/* svc_send() does not retry a reply that fails with
+			 * -ENOMEM, so the reply stays on the list and closes
+			 * the transport in arrival order.
+			 */
+			if (!ps->frag && !ps->rqstp) {
+				/* Nothing reaches the socket, so the record
+				 * stream stays intact.
+				 */
+				*link = next;
+				ps->result = -ENOMEM;
+				if (ps != self)
+					complete(&ps->done);
+				continue;
+			}
+		}
+		link = &node->next;
+	}
+
 	for (node = pending; node; node = next) {
+		unsigned int msg_flags;
 		size_t expected;
 
 		next = node->next;
@@ -1468,6 +1497,8 @@ static void svc_tcp_combine_sends(struct svc_sock *svsk, struct svc_xprt *xprt,
 
 		if (transport_dead || svc_tcp_send_check(xprt, ps->rqstp)) {
 			transport_dead = true;
+			if (ps->frag)
+				page_frag_free(ps->frag);
 			ps->result = -ENOTCONN;
 			if (ps != self)
 				complete(&ps->done);
@@ -1476,28 +1507,17 @@ static void svc_tcp_combine_sends(struct svc_sock *svsk, struct svc_xprt *xprt,
 
 		if (ps->xtime)
 			*ps->xtime = ktime_get();
+		msg_flags = ps->msg_flags;
+		if (next)
+			msg_flags |= MSG_MORE;
 		sent = ps->count;
 		if (sent >= 0) {
-			buf = svc_tcp_set_marker(svsk, ps->bvec, ps->marker,
-						 gfp);
-			/* svc_send() does not retry a reply that fails
-			 * with -ENOMEM.
-			 */
-			if (!buf && !ps->rqstp) {
-				/* Nothing reached the socket, so the record
-				 * stream is intact.
-				 */
-				ps->result = -ENOMEM;
-				if (ps != self)
-					complete(&ps->done);
-				continue;
-			}
 			sent = -ENOMEM;
-			if (buf) {
+			if (ps->frag) {
 				sent = svc_tcp_sendmsg(svsk, ps->bvec,
 						       ps->count, ps->xdr->len,
-						       ps->msg_flags);
-				page_frag_free(buf);
+						       msg_flags);
+				page_frag_free(ps->frag);
 			}
 		}
 		trace_svcsock_tcp_send(xprt, sent);

-- 
2.56.0

