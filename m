Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301231;
	b=i23R6/drb/uchplLRqnf0W48zITeYlyASWbbov+2boDeLaK8X1s2uDyD6nztj21znNUR
	 FRKoX3QXFIpU9jvnpMV6hTA9k6arePITLBzf9PXWoOBfhGApyc3c1Fz/IB5VYroxaeTNi
	 13OeD91dGb9Wxwd3ouSMLGyuMIZr0uE8uVl6uh0kdUl6bW+KhJ7mSyvBxkZ5XxxxBkgak
	 H1DJJbA5DgutSfiEBqKa7TBHTNAvWQXuGZAE2soJCkMCiKzkjPUjJMHs+0RHbp/i3Q7+6
	 T0+5S8CGjQGpOMOgA33MIAehwdHaIYS+t093zRrjosQ04jXc9x5FpQA0AGi0Ys6tAmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301231;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=iutux9OsKOQ6YPhutXgsEgeiYwcPNOIRhEf9u7MWTyg=;
	b=ADLKwaUJFeRgCwumRhUiCLo4QgNg9aT4G/v8buEJ0kQGOk2NQqs0td3v+3hkK9SVR+Df
	 QFgGpOdoBY7VhkrPTfxaX65KFSwg9n4aGSzMwQ/m2y6V0FkCauLdNsqhDDHs/41LIm+Ya
	 TjtS2QnTcG813uqMOqe7+YYlblSHvGBi7PUtrLRpDP1KKHSzCUB3WG9MLfuzjjPdQkGD1
	 SHtf85lHcVinzPZ4JlOGXwm6+RSSYZEbBPDahBbmEKp/ZMUwyULlqDg4QJ5zQwiXr1dB9
	 8GZYOO3WhXUOcUPzEjvF6Jyf22O+bEHVD4/AGFIfN0Uq67zpR0KpvNrFxZGgwVzoIvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bVTRyjNf;
	arc=none smtp.remote-ip=95.215.58.142
Received: from mta1.migadu.com (out-142.mta1.migadu.com [95.215.58.142])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD60606A321
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 02:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD60606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bVTRyjNf
X-Envelope-To: linux-nfs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QUiMQWzl6ImRIaXN00696DY45BpxMUmaKo3TpzBEoOw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797301228; v=1; x=1797906028;
 b=bVTRyjNfiehopsxCyMuuCzwHyFWtHCy9E5hTpoaUTXc4vzkuXTO94EtM/bBYlv/eQnn4q5CD
 DgsREr3k3znBbgjjDOwQP02AalMfLShIyGTYSdyiKuxP7WRoDxvzY1FH0NcubOINux+C57+tPZO
 fB7dB2tk9aUeJ+s2j7jSM514=
X-Envelope-To: linux-nfs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ed98511b63cf0a11;
	Tue, 15 Dec 2026 02:20:22 +0000
X-Mizu-Trace-ID: ed98511b63cf0a11
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 21:20:10 -0500
Subject: [PATCH 1/2] NFSD: Poll for nfsdcld every 10 ms when starting
 client tracking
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
Message-Id: <20261214-feat-nfsd-cld-poll-v1-1-47bb07a86638@linux.dev>
References: <20261214-feat-nfsd-cld-poll-v1-0-47bb07a86638@linux.dev>
In-Reply-To: <20261214-feat-nfsd-cld-poll-v1-0-47bb07a86638@linux.dev>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

nfsd4_cld_tracking_init() creates the cld pipe in rpc_pipefs and waits up
to one second for nfsdcld to open it before queueing an upcall, because
an upcall that nobody reads takes 30 seconds to time out. It checks once
right away and then every 100 ms.

nfsdcld opens the new pipe between a few microseconds and a few tens of
milliseconds after it is created, nearly always after the first check.
Every nfsd start, in each network namespace, therefore sleeps 100 ms,
more than half of the time it takes.

Check every 10 ms and keep the one second limit.

Running rpc.nfsd 8 and then rpc.nfsd 0 with nfsdcld active on a 32 vCPU
VM, three nfsd modules (base, this patch, and this patch with the next
one) rotating over 3 boots each, median of the per-boot medians of 15
runs, range of the per-boot medians in parentheses. The stop path is
unchanged; right after the faster start it spends longer in the RCU
barriers of nfsd_file_cache_shutdown():

  operation      before (ms)             after (ms)          change
  start          126.6 (125.8-127.8)      43.7 (33.4-52.3)     -65%
  stop            77.7 (70.9-78.2)        81.8 (78.9-83.7)      +5%
  start + stop   202.6 (196.7-205.4)     126.7 (126.6-137.4)   -37%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 fs/nfsd/nfs4recover.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/nfsd/nfs4recover.c b/fs/nfsd/nfs4recover.c
index cd057a7228803..ddc89a1e9b6b3 100644
--- a/fs/nfsd/nfs4recover.c
+++ b/fs/nfsd/nfs4recover.c
@@ -890,7 +890,7 @@ nfsd4_cld_tracking_init(struct net *net)
 	int status;
 	struct nfsd_net *nn = net_generic(net, nfsd_net_id);
 	bool running;
-	int retries = 10;
+	int retries = 100;
 
 	status = nfs4_cld_state_init(net);
 	if (status)
@@ -907,7 +907,7 @@ nfsd4_cld_tracking_init(struct net *net)
 	 * this wait is short.
 	 */
 	while (!(running = cld_running(nn)) && retries--)
-		msleep(100);
+		fsleep(10 * USEC_PER_MSEC);
 
 	if (!running) {
 		status = -ETIMEDOUT;

-- 
2.43.0

