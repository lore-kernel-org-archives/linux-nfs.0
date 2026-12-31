Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798752340;
	b=xNxHKoXnOLwH7Y/8WCD/w23UmCSQh9BAE6HO9+20mnK6ZpNFdFxSU3QnjxVxhguslCZI
	 gGnicCvwe0nFMA5C4fCSSNcHRcVvdaBO8KIzJNDx5qIhFU2uMao8dSDnmCxneEt1OLPiH
	 7FF5lHoGPlxxBAPiFfbKVHQrc6rGTwWokJ2M9LcUY929PpOl1a49vzvrEU+f/Kd/2qOdA
	 2xxKJgAy68VCELXi+kjz/jzPTbRzUvzR4H4KE1yftqRNC0Nh+5e4p10qPdn7Xe51JF3zJ
	 96DU211Qqnr/y1VsINbbbM+LqFlQPxGbl2WtEl3RCArCXGPSsHIs0gOD4Dh3dbP70ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798752340;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=eTaKGpDr14RTqQ3k2ew+pOlfAswPfjH89s74EzjWLqE=;
	b=l25s0QC4D0rfQVRlC9GlMJyIz/ZenRonLWeeLelSU3bR0l7W0GQBZnrmxR8U4+rThhmt
	 0ylACjSVAcslqtvQ+eWkjta/gNGi8xzZBb6vk3rs9s/g73HsbI/lM2t9XKjiTUz6R/bjS
	 hXMGqDhMiPHklDRvtdQvb+Mxu5qSe+RDIy79hsb9bvZrseLImDHjbFg6WnT0kM050b9gl
	 jH6sVE8T6AaI3oomn5619JVMBQye6MzXplgQMnh4p/7MUwCnsJkZzC4XWLFOB4J755RMX
	 lOYrhB2FWEMFxOypKygUAjZ7EAhBR9M3c9n4ChDUlqRG+KkOn1pBmYyS63Z9V/FmB3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1FU6a9Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFEF606A68B;
	Thu, 31 Dec 2026 21:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1FU6a9Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D1851F000D0;
	Thu, 31 Dec 2026 21:25:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798752340;
	bh=eTaKGpDr14RTqQ3k2ew+pOlfAswPfjH89s74EzjWLqE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=T1FU6a9ZHefS0caDFiU1xnQNix6ZXYQG3mgq9LnE6HMsjN7PPjY/HsymqOv0dM3K6
	 T/g7y1FUuzUADJzth+2BEKKvwyPCO1cEyyPYnCRVQX6zUmSu6KAQQfKDbHCmotNzkv
	 ZLjY2OfyL+cnFvLiHnaoeVmf6dzv9gxwl4wK/O1/MlARt2QDBKXvhI1WbYYFetdklV
	 /xUyeccaXz2wqmEvg4p01rHi0cDarUQOHFSfZQkRm2RHnzDNm9YLavGKiYEqzR7NCH
	 mwPR6WiFW4m1307XLhSmwH/7fXRdVBYVJyib6qrAImtJSaS/DFo97uj+3V6s9CnoJW
	 QY1F4DKIApbtA==
From: Chuck Lever <cel@kernel.org>
Date: Thu, 31 Dec 2026 16:25:30 -0500
Subject: [PATCH v3 1/2] SUNRPC: Keep aged transports on sv_tempsocks until
 they are closed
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
Message-Id: <20261231-intake-v3-1-c2bdf11f6013@kernel.org>
References: <20261231-intake-v3-0-c2bdf11f6013@kernel.org>
In-Reply-To: <20261231-intake-v3-0-c2bdf11f6013@kernel.org>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Bin Luo <luob87709@gmail.com>
Cc: NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
 linux-nfs@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=2966; i=cel@kernel.org;
 h=from:subject:message-id; bh=vzSj8QFZolU7gp4aB5yd6KmLrbES2lwiCxR5a1Ky+Cc=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrNshRgAGsugF+Mnajr2oJUPyVjFojtVORx3b8W
 BA3Z+o1zy+JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazbIUQAKCRAzarMzb2Z/
 l967D/4/u9ohhX2MuBHh3ZTGMi9ei4ILWeh8meOY6C3d/M8+d4FNYIrDSUs/uCNT6gOQ0Ld06gs
 r5UJ+Z/D/U54fV8xPGbwyJR+m8++PETApYu4AB2Sb6tX7CVRUOLrh26i7L4NGY2wHSgl3veM4Cd
 X/c3kkcWPRGEK2AKxv+Ubv1yC0eLI23UQjHsIrn2tczfB3AENRrzyOwkwhPZfpL7epXzP+0nR9F
 lRzyslcQBrDlDBKj6HeejbXsFZueFuu0DAGCj6KFu+48XEUoyJS6mYrfpNSPVLtDzgXbIruAkrk
 IGTxjvZWDrvb6dbvPRIxJ+xDM3Lm+mN8PKdYwDvS3sDmwWjxqPdjqG2ov8cTYtBdfIZLWa7dbw2
 g4EubSlH6G5s2NiX2sjv0TLALJRsUjKd9TdAJ4lexKtTwQKMCNN/rPp1IT3MbzKBV1/jgxPVzjy
 ztlL+H45fT9ZfFg8D8D1WVsligUA0PBUFQHbImRS3r9GFhMDpmOI8aYWonpeUwt7BfjLzlvKAMK
 ou5pkHlVSCgAyBImdWx67cKVERJCubzwMGtbe0MFlIUL7uGSrpTCf0GsflYlQNdbmzCaX3/gucl
 YrnhGBBgL0Dk+FKMAZWQauu1Z4CsBFL53PWa5qy7TdrmURXRvjdkW2PmSbINM7MpTiWVoI0OeUU
 wPHF6O9heZYobOQ==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

svc_age_temp_xprts() and svc_age_temp_xprts_now() unlink a transport
from sv_tempsocks, set XPT_CLOSE, and leave the close to a service
thread. svc_xprt_destroy_all() waits only for transports on
sv_permsocks and sv_tempsocks, so svc_xprt_destroy_all() can return
before the close.

svc_age_temp_xprts_now() also unlinks an XPT_BUSY transport. When an
IP address is removed during lockd shutdown, the lockd thread can
still be receiving on the unlinked transport. svc_xprt_received()
then queues the transport after svc_xprt_destroy_all() returns.
svc_recv() checks for a stop request before dequeuing, so the thread
can exit without closing the transport. The svc_sock, its socket,
and its module and network namespace references then leak. The
sequence was found by inspection and has not been reproduced.

Leave the transport on sv_tempsocks for svc_delete_xprt() to unlink.

Fixes: c3d4879e01be ("sunrpc: Add a function to close temporary transports immediately")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 net/sunrpc/svc_xprt.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/net/sunrpc/svc_xprt.c b/net/sunrpc/svc_xprt.c
index 4e7e49e0392f..e99ebd2acab6 100644
--- a/net/sunrpc/svc_xprt.c
+++ b/net/sunrpc/svc_xprt.c
@@ -1136,7 +1136,6 @@ static void svc_age_temp_xprts(struct timer_list *t)
 {
 	struct svc_serv *serv = timer_container_of(serv, t, sv_temptimer);
 	struct svc_xprt *xprt;
-	struct list_head *le, *next;
 
 	dprintk("svc_age_temp_xprts\n");
 
@@ -1147,9 +1146,7 @@ static void svc_age_temp_xprts(struct timer_list *t)
 		return;
 	}
 
-	list_for_each_safe(le, next, &serv->sv_tempsocks) {
-		xprt = list_entry(le, struct svc_xprt, xpt_list);
-
+	list_for_each_entry(xprt, &serv->sv_tempsocks, xpt_list) {
 		/* First time through, just mark it OLD. Second time
 		 * through, close it. */
 		if (!test_and_set_bit(XPT_OLD, &xprt->xpt_flags))
@@ -1157,7 +1154,6 @@ static void svc_age_temp_xprts(struct timer_list *t)
 		if (kref_read(&xprt->xpt_ref) > 1 ||
 		    test_bit(XPT_BUSY, &xprt->xpt_flags))
 			continue;
-		list_del_init(le);
 		set_bit(XPT_CLOSE, &xprt->xpt_flags);
 		dprintk("queuing xprt %p for closing\n", xprt);
 
@@ -1178,15 +1174,12 @@ static void svc_age_temp_xprts(struct timer_list *t)
 void svc_age_temp_xprts_now(struct svc_serv *serv, struct sockaddr *server_addr)
 {
 	struct svc_xprt *xprt;
-	struct list_head *le, *next;
 
 	spin_lock_bh(&serv->sv_lock);
-	list_for_each_safe(le, next, &serv->sv_tempsocks) {
-		xprt = list_entry(le, struct svc_xprt, xpt_list);
+	list_for_each_entry(xprt, &serv->sv_tempsocks, xpt_list) {
 		if (!rpc_cmp_addr(server_addr, (struct sockaddr *)
 				&xprt->xpt_local))
 			continue;
-		list_del_init(le);
 		set_bit(XPT_CLOSE, &xprt->xpt_flags);
 		set_bit(XPT_KILL_TEMP, &xprt->xpt_flags);
 		dprintk("svc_age_temp_xprts_now: queuing xprt %p for closing\n",

-- 
2.56.1

