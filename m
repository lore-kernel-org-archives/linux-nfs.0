Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069881;
	b=d2OwDGvDlIrnNP/Sp2DjP1YU3Clf5pL0SUYAjKQ8MLWFlp5aa/KEReGupePCgfuGl6cr
	 on1BSC6IoDN18a2V3AeL6iY7yoCcyt8EBaR4ozGvhUGtmTR+ynJrlMgZJlnjpV4Xx5UPo
	 dmavoOB6S4V1W8BLlMDuFUUkIuKZ/jb8UoEFNE6Qeqjnt9PLOSr48AsdIky8HCuwGNU5v
	 lVzv9aeBJE57r09Bwjk9CsU39IdWDRPMRX90aUllWVUjy9/LMzyg3QzmzyNFAg1aaWvXU
	 nW8PSKgbfv74466rqy/XcUP9zItWZrneCXJIWz8Jh38GDtSzGjgNO5fLPZETNVlKu0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069881;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Action:
	 X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=TcVUZV9ulO9Jb2I1DwGLcpk/LlwZPcdpPvS6hhCzH8c=;
	b=GEWQlWenRL6+8vI3T9QFJDz5pzKrr+fg0WCS34zst8LO69BJMtzvcs22Ej1OoF3g66jk
	 O4qOIN64YycCKSVX9ADBhHHF8uGWxGSvhBXvoFWbZultWFbmGfm6VTyDWFz0vCEVDCHqG
	 ynaQVdHys3FMKEg4lMyGvgdNoPLt2qbTsEC1PuwSGok8hfX2J7Ze+oyZPs3ooCbTLLCNt
	 WH9vREx49Gt/hj5LRElt/pMFL8Zz8UH3AkzXvoBGCR0AcHcDYuwAq7tesU6Uso5dVxCjk
	 4jeKfw5CLknWQBFBLJ74Y7bJQ2luqkx/i7MaR8xSFueEBELTUIeHtmdUF0nVtEsipRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="Oql/a0Nt";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="A/9IcyMJ";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0805F606A325
	for <linux-nfs@vger.kernel.org>; Sat, 12 Dec 2026 10:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0805F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Oql/a0Nt;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=A/9IcyMJ
Received: from kunlun.suse.cz (unknown [IPv6:2a07:de40:b306:2000::2])
	by smtp-out1.suse.de (Postfix) with ESMTP id BEDA922038;
	Sat, 12 Dec 2026 10:04:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797069879; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=TcVUZV9ulO9Jb2I1DwGLcpk/LlwZPcdpPvS6hhCzH8c=;
	b=Oql/a0NtOaK9Yh2hHtuD1+YvMf8ZXbQU6JC7GNIzYv3v+Nz1STVMuWzVp9TJ12qRfyl+bN
	S22xl6CbqNNRbvSG1UdamYolGYo6Hox4KJyyOcAewUcmIJnHq1pmm5owfBIZC8146yp6Rb
	nBYgq+OPmHXcqmRTggCViiddSJ/kMLc=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b="A/9IcyMJ"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797069877; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=TcVUZV9ulO9Jb2I1DwGLcpk/LlwZPcdpPvS6hhCzH8c=;
	b=A/9IcyMJgrSfWfRlqqwXgYVbTiIO6rcKz/5pVnoVe/MNC4zbZO8dSwLOeXw69Tm2vOBi0F
	BfdvKJ+8X3lvCY7J0cK/P8hjEvSI1w1WOQWiyHe6rUuHVl3pehDPCzuqf5lYUkIwbw0GXH
	VtDOkj9rezhqlEWsXeZgQRS8ZkTSAeE=
From: Anthony Iliopoulos <ailiop@suse.com>
To: Chuck Lever <cel@kernel.org>
Cc: linux-nfs@vger.kernel.org
Subject: [PATCH] SUNRPC: removed unused snd_task argument from xprt_request_transmit
Date: Sat, 12 Dec 2026 11:04:29 +0100
Message-ID: <20261212100429.50151-1-ailiop@suse.com>
X-Mailer: git-send-email 2.56.1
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
X-Rspamd-Queue-Id: BEDA922038
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-7.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	HFILTER_HOSTNAME_UNKNOWN(2.50)[];
	ONCE_RECEIVED(1.20)[];
	RDNS_NONE(1.00)[];
	DWL_DNSWL_LOW(-1.00)[suse.com:dkim];
	HFILTER_HELO_IP_A(1.00)[kunlun.suse.cz];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-0.996];
	R_MISSING_CHARSET(0.50)[];
	HFILTER_HELO_NORES_A_OR_MX(0.30)[kunlun.suse.cz];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	FROM_HAS_DN(0.00)[];
	DIRECT_TO_MX(0.00)[git-send-email 2.56.1];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.com:+];
	RCPT_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[2a07:de40:b306:2000::2:from];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.com:dkim,kunlun.suse.cz:helo];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_ZERO(0.00)[0];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b306:2000::2:from]
X-Spam-Level: 
X-Spam-Score: -7.01

This has not been used for anything since commit adfa71446dd0 ("SUNRPC:
Cleanup: remove the unused 'task' argument from the request_send()"),
so it can be dropped.

Signed-off-by: Anthony Iliopoulos <ailiop@suse.com>
---
 net/sunrpc/xprt.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/net/sunrpc/xprt.c b/net/sunrpc/xprt.c
index c110806989c5..6568e3cb8345 100644
--- a/net/sunrpc/xprt.c
+++ b/net/sunrpc/xprt.c
@@ -1610,15 +1610,12 @@ void xprt_end_transmit(struct rpc_task *task)
 /**
  * xprt_request_transmit - send an RPC request on a transport
  * @req: pointer to request to transmit
- * @snd_task: RPC task that owns the transport lock
  *
  * This performs the transmission of a single request.
- * Note that if the request is not the same as snd_task, then it
- * does need to be pinned.
  * Returns '0' on success.
  */
 static int
-xprt_request_transmit(struct rpc_rqst *req, struct rpc_task *snd_task)
+xprt_request_transmit(struct rpc_rqst *req)
 {
 	struct rpc_xprt *xprt = req->rq_xprt;
 	struct rpc_task *task = req->rq_task;
@@ -1710,7 +1707,7 @@ xprt_transmit(struct rpc_task *task)
 			break;
 		xprt_pin_rqst(next);
 		spin_unlock(&xprt->queue_lock);
-		status = xprt_request_transmit(next, task);
+		status = xprt_request_transmit(next);
 		if (status == -EBADMSG && next != req)
 			status = 0;
 		spin_lock(&xprt->queue_lock);
-- 
2.56.1

