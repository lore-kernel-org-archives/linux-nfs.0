Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796971516;
	b=dVuJccy4oj9mo1hcQ/8N2/vwobGnpP9AS2MQRQZwqsOjucshXaJsHrXEZq8t8vxS6sx9
	 CGYguBi6FlCSt98Z9QAKneEUHh53oJ6QeK6+rIOYHtPpyvjgK1Bw6DSosEfTS674DUfhY
	 KEFWF0HH4ehDHFfUaPqhsAc/XoT47XDyj/OTqLtdk7nP81WrnBdB2WG+iVuIwDLBIQBk+
	 BZdXAtG5b0EjmMQOiP7VOOK0VIceJIP/bxXQFFPvhKYEIfFGJ4dluWJH3JMl2gFz8HnsT
	 oeO28KFUCZrLsKmxkFZO0i5+1JpLHbc7dwk8roexxh2f0nAG1P6G7dIYf6mr6sahAhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971516;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=B0w4+hcCb/GSVVCcWoSvdJLjsjHqatDr8nCjZStbQaQ=;
	b=OVr6oRburCnqlzGUqnSrS94bIOtvDot5cFto4TIIRMnHrE0+RFMTQP+w6QxT9Q6zQrTG
	 cy3mVGB0LXp81aDjAZvFlb3sLWDJSQLReInfd1U9MF2CUPWllZPEcJ3M/Jjw4x8N7tCZq
	 ay0z/vfZ6fPW9d17CVXTbDrLixrix+JK6kz8hhBnRb4rnh4Eil05CNe8Zxdp6FB8fxSdw
	 os+FeR4pbODRBchIFiumIWpOzfL8ynRwXneqaWvGD865JRJT4p86OX3jXEAKikJvxtpzV
	 LtdsKJOSM6X/kZjDqWtNv2KlE3JV42l6zdkJvpIO4bC5FjTdzI+gHIIv19U3t9PTvzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fnpM+wZD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7522606A31A;
	Fri, 11 Dec 2026 06:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fnpM+wZD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796971516;
	b=A5n1Z0aPtM74UaRGwqqh0DTN6GHGcnXU/tLVPMOkQXhWwS7pAhTVkKbUbpMZrtc/suDV
	 FlYFzp00mZjIzykT4p/YCdcyV61yhQK58VA/RjxTQ4j15gVBb+vD7vImGYHRsaj9LarHL
	 Rffl1IlbTD1likEAW213RSV6tTaudUpVwrpViCJ+YGpsFQztpRuuADMdIOe/npocv/7T2
	 y6qfdnxucmktbs9DEueqORuu7hB3AMHMMi37K4U40fiAga2Aa/nfohG42y+tg6qxFiT9O
	 6lhPddQ85FKRNOWzdP5S3hqW7YHkNvf23N9Qa4Sri81xkvF9dzjuN9eaHghTeEX0v6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796971516;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=B0w4+hcCb/GSVVCcWoSvdJLjsjHqatDr8nCjZStbQaQ=;
	b=YcrNlQV0Ivhoy4BcbE6kPPkW5Rw75KBv8dtZ17sRXeOtemwYobdiTmsJKURWI2xGshQU
	 zwgLNbifCVH+g6i7pXMbNL3iAHlcYiL41aBN+J4ESyl2o5OalewZdkisy6kRq3ooDziDV
	 XHqRfqfHOW8Y/rneLKvBQaEDdW7DEYWpaxa7bljkzRiRa3LGVCapuEUNm7vs/ZZAAS+T+
	 MqK1aEOVIuFdhkLyfJeT5cRQq87QqZ/SP1hLs6rvKfZamdlLJqca867gdS4wNHMVI1wmF
	 Js6e4QTrdt9Nz7cQ8FGE8QIuIaj0y+TiQ2wipIqRKUUxx67fWReUqV6wczfvRlEEKIw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF0BA1F00A07;
	Fri, 11 Dec 2026 06:45:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796971516;
	bh=B0w4+hcCb/GSVVCcWoSvdJLjsjHqatDr8nCjZStbQaQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fnpM+wZD/feh4sveno1jcwrQ0UhPajuCCGpjIyF+gM2vkbvaNtplsGCgBbxyHYKIH
	 mq6JuBoa2ZxEBbM835tvU0rS48YvkQIW0pMhC14QZixiPvshkYBlSE/S2dlNwmZS7i
	 eKn6BYvQAm1BFMs+aV+u2IE6wdiOQO9OZtrht7dEij4Aub69dTuuCGuoeMSIzLDe1u
	 9nPmr/kKzXdHLSaPjaITGkGKR2dw6sbXUgL/H+cpqeZAB6akQP7mBo6ys5+iRR1sJo
	 RHhl6BePLoXz0yalrEADmIg0ZXuz9LLecHUxAeB3BPna3FTbsQDWorzB27MRdCvJYn
	 RNuXEfJMsFPrg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7310652584;
	Fri, 11 Dec 2026 06:45:15 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 06:43:09 +0000
Subject: [PATCH 6.1.y 1/2] xprtrdma: Fix ep kref imbalance on ADDR_CHANGE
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
Message-Id: <20261211-rdma-bond-61-v1-1-8ef750bfa8b9@certik.com>
References: <20261211-rdma-bond-61-v1-0-8ef750bfa8b9@certik.com>
In-Reply-To: <20261211-rdma-bond-61-v1-0-8ef750bfa8b9@certik.com>
To: stable@vger.kernel.org
Cc: Chris Mason <clm@meta.com>, Chuck Lever <chuck.lever@oracle.com>, 
 Anna Schumaker <anna.schumaker@hammerspace.com>, linux-nfs@vger.kernel.org, 
 linux-rdma@vger.kernel.org, Eric Dumazet <edumazet@google.com>, 
 Jakub Kicinski <kuba@kernel.org>, Jay Vosburgh <jv@jvosburgh.net>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, netdev@vger.kernel.org, 
 linux-wireless@vger.kernel.org, linux1394-devel@lists.sourceforge.net, 
 linux-wpan@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796971388; l=3459;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=CKkXO8DUab79YT1Fhrs51LBDVVFAb9UHRJlMZPff69c=;
 b=X6qIjSI+Cl9I0b/xwgbc8jb2YSFgR/Mclva8mwq/IvyADeKsxozeR3VEIoFzo5jh3ZaGORUFj
 Om3JAjmqtXzBBYGxEAJyOpJgxF1EecLfIglfwmDJHD1bu82kDlpx7Pq
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Chris Mason <clm@meta.com>

commit af9b65b29af341932625c4283dc7a23cdb62688a upstream.

rpcrdma_cm_event_handler() falls through to the disconnected: label
on RDMA_CM_EVENT_ADDR_CHANGE and calls rpcrdma_ep_put() with no
matching get when the event arrives before RDMA_CM_EVENT_ESTABLISHED.
The kref then underflows during connect teardown and
rpcrdma_xprt_disconnect() operates on a freed ep.

Reference counts across a normal connection lifecycle:

    rpcrdma_ep_create()             kref_init     ->1
    rpcrdma_xprt_connect()          ep_get        ->2  (before post_recvs)
    RDMA_CM_EVENT_ESTABLISHED       ep_get        ->3
    RDMA_CM_EVENT_DISCONNECTED      ep_put        ->2
    rpcrdma_xprt_drain()            ep_put        ->1
    rpcrdma_xprt_disconnect() tail  ep_put        ->0  (ep_destroy)

The connect-time get in rpcrdma_xprt_connect(), taken just before
rpcrdma_post_recvs() "while there are outstanding Receives," is
balanced by rpcrdma_xprt_drain. ADDR_CHANGE before ESTABLISHED has
no get to consume, so its put drops the count to 1 and the drain
put then frees the ep while rpcrdma_xprt_disconnect() still holds a
pointer to it.

Fix by dispatching on the prior re_connect_status via xchg(): for
prev == 0 (pre-ESTABLISHED) wake the connect waiter and return with
no put; for prev == 1 call rpcrdma_force_disconnect() and return.
The case-1 arm relies on the subsequent RDMA_CM_EVENT_DISCONNECTED
event -- reliably delivered when rdma_disconnect() is called on a
still-connected cm_id -- to balance the ESTABLISHED get;
rpcrdma_xprt_drain() continues to balance only that connect-time
get. Any other prior value means teardown is already in flight.

Fixes: 2acc5cae2923 ("xprtrdma: Prevent dereferencing r_xprt->rx_ep after it is freed")
Assisted-by: kres:claude-opus-4-7
Signed-off-by: Chris Mason <clm@meta.com>
Signed-off-by: Chuck Lever <chuck.lever@oracle.com>
Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
[ adapted to 6.1.y: retain DEVICE_REMOVAL's disconnect label ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.1.y still needs the disconnected: label for its DEVICE_REMOVAL
case, so it stays; the ADDR_CHANGE handling is the upstream one.

Tested on v6.1.194: x86_64 W=1 build of net/sunrpc/xprtrdma/verbs.o,
base vs patched, no new warnings; base and patched kernels boot under
QEMU/KVM. A live ADDR_CHANGE event was not exercised.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 net/sunrpc/xprtrdma/verbs.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/net/sunrpc/xprtrdma/verbs.c b/net/sunrpc/xprtrdma/verbs.c
index 650798c02c1e..056c3c7f6efe 100644
--- a/net/sunrpc/xprtrdma/verbs.c
+++ b/net/sunrpc/xprtrdma/verbs.c
@@ -256,8 +256,17 @@ rpcrdma_cm_event_handler(struct rdma_cm_id *id, struct rdma_cm_event *event)
 		}
 		return 0;
 	case RDMA_CM_EVENT_ADDR_CHANGE:
-		ep->re_connect_status = -ENODEV;
-		goto disconnected;
+		switch (xchg(&ep->re_connect_status, -ENODEV)) {
+		case 0:
+			goto wake_connect_worker;
+		case 1:
+			/* The later DISCONNECTED event balances the
+			 * ESTABLISHED get; do not put here.
+			 */
+			rpcrdma_force_disconnect(ep);
+			return 0;
+		}
+		return 0;
 	case RDMA_CM_EVENT_ESTABLISHED:
 		rpcrdma_ep_get(ep);
 		ep->re_connect_status = 1;

-- 
2.43.0


