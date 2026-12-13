Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143459;
	b=Qz0WRMMswiu+b+p49fSoM8O5X4ngLhMN7hnTCwbwu+wHvH2/Z5JaTCXJgEzQnngoVtuo
	 opaXiU/404mK5ESnE5bVoQHSPNuy6d2KkKISHLxmzQk6KAvhnfUu+I1xR4qwpSSr4GCNg
	 3iLgtjtXLr1h7zo/E6rUDQQThtVR6vflVWarKrl3bV5uL+syT8pAwAejgZ3PXhiT8kLd4
	 WhLsi4v0dWrSSSvEGrwZkByTpro4PmdufKDKnoa/UMIh1kw4WW76jWaTlhWfPPIkdC4KO
	 Q9S/bN2pwNjIjTEyA1xbaOVGmF/d+egQtyM4LbLOIPnTxbzJd7GhbH2s1Sw5hweo05g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V1c0Xy2DwR0PS2L1/nhIzWSNzf73g+RYdNSG472fF/A=;
	b=ayjzsTMkdRIAwR6MellaPxQtuvJ8APB507MTeHxNaqu21hhjSnpe5I30aNbxA4qeBJSD
	 AcpjxD0DZNROpPe32gdjuDT2dqVqe6rAakDEvlEvFZktAeZpPK3JQBuxTGJ9Zb7p9jz7U
	 pR/V9u0W21FiLpOf8utszy27DqQwSnGwyYbQJdEPCinnfPYNKzm1E121fDWXEVWtN0yba
	 /yxHphdiW8BLiDDEzX+J6W8SM6sjKDvboc7N5BHtnvjo2lCZKY0G5Jn1IM709cCHfurPr
	 1/hIUc50o/CcyKT/eAib2jIYAyDbRY1iehFxSiIcaR3Db/Dj0/rSe5v84LYcKA5xc8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Xa6kYa1a;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9046606A33B
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 06:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9046606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Xa6kYa1a
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-9496317b730so294229985a.1
        for <linux-nfs@vger.kernel.org>; Sat, 12 Dec 2026 22:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797143457; x=1797748257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V1c0Xy2DwR0PS2L1/nhIzWSNzf73g+RYdNSG472fF/A=;
        b=Xa6kYa1aoFSLripOImkEBKCSFe2nIEvBIVkda+t2PcdBG8I92oJ0+emxZMQEo9XmgS
         5qopmj7kumlrQv0cMGRY7YmsXmhTD5VoC0vSONIQTR4oIuJTTlM5V40AHhmu9X9XGf64
         WQ3/E6975WVB95NcYbLhS29hnrzB28OBrIfri7xcYduNtzWicrNtVyoWIBvho7khMXZn
         pQDVXZ+3udvLTTrGd4NFr2+tB7xrIJbyqje2R1PYGN++0ZOvVt74AHIynwVdkYHGglJm
         Sk25UT+CKALPRT3UCIhGOzXosYWQ9a3IwHaRW/PGsiSXTreMt9XfTNKvCUEuRLxpr2rd
         OfZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143457; x=1797748257;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1c0Xy2DwR0PS2L1/nhIzWSNzf73g+RYdNSG472fF/A=;
        b=2FpuLR4Onw9lkFr1GaiSk+I722htyJsAWmVwAnpTpLuSSfuVoMzZ6FC/mFlj6dnAND
         lcAzXFl5ouRXWTxHOwlUKMaaY7h27x1sqsnz1h813IrzrV2RsAtGeCxgGvkRld3XANrB
         2mJbwUP+zdCgeFyIxBAyMsATSxLiBbMMTt36npqlNhnpEuVnaRlSoeIVVQgoGQsGSln+
         V6z4vyW7vyFRvcf3DIMHZ+u8fwFDLqtUXEaOAD0acRLoxC80u0dfVEB6Qik+GXWpmMDw
         MybTdFMW38Q7fy3tf9TU49eOyeSx7TdsgiU5fGMA1J59SAEfCioTyyK7tHc05J8IrV3F
         g2+Q==
X-Forwarded-Encrypted: i=1; AL+hErF/yvWbOt/Ms1AprVJioFyU4UoqTNX63MdseDy5eFZuib0WsNYDCCZoQFTRlktvvMezInpKCtzx2Hs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+fn0L/HyTDn2GgybzTMa8YQyp+9kf61HXV+9+J/qfg+E83omS
	YgpDY2d5xTEpYE2CF2bsyjkdpl0scTyu9onZML5uVjnOi7i1fJ7isd0B3nOK/tCrYpw=
X-Gm-Gg: AZFdTZcCzXVznqQjT3RTmRJyHpv5ciACiW45iJA56x6gdOVJMf3ux8h6+jwT5Fqz7Cj
	qTg6deM1qn7eHvkviU1TxRc1Xmxthjpbk6k5NhC2CChP8cPqyVQlDjHpdTReFf0dWp0NtqCX3Qv
	XxX03XZQc7zmOLdH7TFcQMn/ASukg3nUatxsxCCuSjUjuQLF+2eyMWij6/V0wMPaQAtowrLSH/Y
	UZJ8iBNRnS5b0u+V7HvmsEGyWmdHRuzcZSoYe/71BGOVt/nbHGd/lPPHpTqTB4J24u/5KrcLLdJ
	1RcE4o8RHCjVhFZxoO/sgk3BMtqSIBX4TsUiviTsSZAZEnSamaSjImOKFC00ohAR6EzrlsYjiSl
	AGKc+c1qZu+FSxj4uu6Y8CnYgZUeB4hipWCH5QgwgEMSxAMwEoJVBZ9D38iYjWe5VeFGGK4lEhx
	Rz2RQwVWgLPeRc0o6WaZpJ4DAOMst35U2sg3tYn9SCb9xlSc/1cdBE8DDHg//dQIuNOnHpHPpJJ
	/5/V2RMaF1hNsmq1lwX1DrxHZ5DaTSnwmlHqZcsUN8S+lckSo9h85010S1Txh+V25Rhd4NNYa9V
	M1u//Dc33TYu6TCp9V2sIx8DVZcSUrwjH7YI62shaA4xaKyiTAbctfN75tuIvx0Dy0R2O9QX8aZ
	TLvRHK0KSovT6Js5BhVBFBBU=
X-Received: by 2002:a05:620a:3181:b0:93e:fa30:f1da with SMTP id af79cd13be357-94b0035c132mr585509985a.45.1797143457512;
        Sat, 12 Dec 2026 22:30:57 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407c1efb8sm7384386d6.26.2026.12.12.22.30.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 22:30:57 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Subject: [PATCH] SUNRPC: Advance cache readers past oversized upcalls
Date: Sun, 13 Dec 2026 01:30:56 -0500
Message-ID: <20261213063056.29646-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

When cache_request() returns -E2BIG for an oversized RPCSEC_GSS INIT
token, cache_read() returns the error without advancing rp->next_seqno.
Subsequent reads keep returning the same error even if there are other
upcalls waiting on the channel. Advance rp->next_seqno before returning
-E2BIG, as cache_read() already does for -EAGAIN.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 0c217d5066c8 ("SUNRPC: improve error response to over-size gss credential")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nfsd-next 73e7992fe523 in arm64 QEMU with KASAN: after a
2300-byte token, the next read returned E2BIG before the fix and the
queued upcall after it.

A reproducer is available on request.

 net/sunrpc/cache.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/sunrpc/cache.c b/net/sunrpc/cache.c
index 871ba9562684..f51eb8485045 100644
--- a/net/sunrpc/cache.c
+++ b/net/sunrpc/cache.c
@@ -867,8 +867,10 @@ static ssize_t cache_read(struct file *filp, char __user *buf, size_t count,
 
 	if (rq->len == 0) {
 		err = cache_request(cd, rq);
-		if (err < 0)
+		if (err < 0) {
+			rp->next_seqno = rq->seqno + 1;
 			goto out;
+		}
 		rq->len = err;
 	}
 
-- 
2.53.0

