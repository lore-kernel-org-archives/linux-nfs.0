Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462291;
	b=yplozJ3D7Uvpe8+rDSOr5AKa62hI+ITxIxB6c76yow6pmPlZvazjHsrKEkgMRVhVbF0w
	 Vf3UjJ8mpQf7G+TFxh1RMbCU8liYQMdrZHvpupOtrzCCXBW+/IFSbw59wJT9l6aXZv2hl
	 mxDAMFtIXJbp1x07wE6R5CWnf6/PJ6Tsn31J8DKfkfANC6MHX7X8V0vqHHTN+q/xz0aeg
	 mRCt7HKUgNhtnJZifqdxh5yOzB+BxSf6JUR+PqZUaOcae9OXdN8CQ6+D59y+N2J6fFlTs
	 8hNwBWPEPUbaZjBVQHk0EdGntyBO6lUb0RkSCuO0r0269P1Rb2Q0k9XoL3jINK5E2iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7csmD63Ga7KmxKSnbrF5Q3c73dXyufEZj5WN88WFVrk=;
	b=21XO6y507vShuQvzjfyiUspEq0urgQq2hJ087xcaN2aqIIsBPAPDPsA2ZyjPboFKqVML
	 xmuhJtspZT6sbjxgIVEk5b4MYLXmAbQjS4yhrN/UZL9XHbm+haRiN9KnVxEoo/9KqkRDs
	 /7mcNrDw2rkG32pF5VD2Tj+fAJDpc2daUJLJUB8MAp0yAwVAspO1spd/2Kv6wn2rM3Awp
	 vuR+7L1oi9W237cOH9msrAzRn5s2jKwuBKpEW2Uos7wWNgXCfbVk7igyPqo6WfAo0Zmb7
	 WvIQwvc24qRlfgUH+xgZT5Unv6EsP9U5amWhGDHo6Q83btYy5SqBlHIl6jduqvu5WbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjKelWmD;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81295606A31D
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 23:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81295606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjKelWmD
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5364d86f7f0so2372241cf.1
        for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 15:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797462289; x=1798067089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7csmD63Ga7KmxKSnbrF5Q3c73dXyufEZj5WN88WFVrk=;
        b=bjKelWmDB9hfbLwFpDPCQQxIi9qUiqIXsFBaH51gZMBRyg/s3g/tEmu2lDNyzm93/K
         mroLXXmzWH2imfB9JP1iQ2SiH9vnZVRpxR1s+csAYaapO4/linXrUUFcI28wwE/hmQRr
         FV6B6RQnBC+8UhFHalsRlKGFZrggC+Gm6rO7c2S0Qt0zHjUrmJxgxG501UUSilZTFNjt
         HsF0QVyr3Hktw56/U7xK4aEyOtHkTlxaoR0F1QMTuDPtRelKnRU+3dECD3qJlPmjHcfC
         iZYQ90a/WSssl6BWU/+bvEaj0Oh7RlY0P2Eg5DxUbJ7jdtJrAH7Hu2FdmMAWxWsLpgsg
         y1iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462289; x=1798067089;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7csmD63Ga7KmxKSnbrF5Q3c73dXyufEZj5WN88WFVrk=;
        b=PWuAFlwO8h7JoA9gFMBOV3BhfRrHOPyBaOtrMXI2RftPQZU02TEqchm1xX2knnoFvN
         0OejYhqG0egy9lA8rXy5q9o5MSGzDOgxxwlCNC+TxpktkmYEpcabJ0q74tZNWVjYjmCE
         m621duW5hFH+nYSYxPA0eshEHNjVrywzj9LfozVSLJ9j1J1FVYI09GDfpwPEaekMGh6t
         UQxee7Bw6+KI0KzmWwu4+ahXYY83a34xI0wV/p4e9w3FTLUUz079P0ntu7fKg3tN9cQ2
         FTBeJ6ETzztoEjRvvzmGG16CCV3Vs5dL1d9A4Zd96Re7p4EEpD472/xwYhQWEIqdJMqu
         uQxQ==
X-Forwarded-Encrypted: i=1; AL+hErHMLsl2krkdrS4R1FcU35mcmlbLeOV19UYOkB1Nh3Am42CVbuYQFTgWJHQKOiv0u1qBmnYuC3UqQ10=@vger.kernel.org
X-Gm-Message-State: AB4q+uG43btQbsMzhABx4P+5lPYesrdzgsu7Ce/hBr0vhcRfWHKcJlUI
	amvaJvlZImlqli/SD5XW6O+89m3Tf8+QuDFUgtCF3xfqZfl+MDcMu3Xr
X-Gm-Gg: AZFdTZcziqMaHnLULMpl4QAuwmcofQzgPlm2gxpCjkLs2JXu30hHc9M1hzIztelxNon
	zvjAFPiRbZOEoCa/Dp+bFu4ec9Ng75p2qfpxUaubB5ouHWPHRxbGNCO8B3tiX+ut6N8Pdx6GS/E
	eNWe7Mqr4r3D845qmEuUUowJPqFcimYys0e8KofzUkeoZQYFg/70GFFBfQ7wu4C/t3vwP/LQdkm
	IT8i5V3B4SVtcEryL7zNQ3UAo2hk4P8H20K/NG4R/Z68PFQwaO1853r9CD3dcYkNb+frJpFkbTa
	ieQnm6bAY10E/aQuY3yctxXIGblDZm3SzGVrQKZiktmlu9Ep/xeRACIj/VXgOvNMtS3V7SNs4tc
	dFf8vtO3Fg6FMYjH0aIat8oTCx8OGin8VYb6ZLIZgE+KFU8C6dnmNR5h3ntlrG1sjWP02lhS2na
	uEFFg1iRUZGnsO90GErT/77meqZ2yVqZc/a5RQDlEjnWsEM1JuhwYao0SBCKsb7ob+lrl0Wun01
	hOs3AqYxOUolSI7KfuEUqY5veoUbF3+MbHoIp/qujpH06zSYgfqXD2K4ei51T+f+L2sdD0QdhT+
	4u+kAGCgvpqdH68jo112i8MGtGChJA2Bv/2+gxOw2aYHq3vtUfGvRbqIIcrfDkGKrLQXutj4ozW
	0LyKdp1cNoE780hc5LnAcRpr7c5MA4HPnECOVq7FOL/Vtv1KGPVHuKRgterCuRFS26NXoRD2nxm
	MQWio=
X-Received: by 2002:ac8:7414:0:b0:560:2bbf:8dd3 with SMTP id d75a77b69052e-5603de1eab0mr51751881cf.70.1797462289423;
        Wed, 16 Dec 2026 15:04:49 -0800 (PST)
Received: from princess.lan (pool-71-174-70-84.bstnma.fios.verizon.net. [71.174.70.84])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0cb9c0sm30519591cf.23.2026.12.16.15.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:04:48 -0800 (PST)
From: Achilles Gaikwad <achillesgaikwad@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Benjamin Coddington <bcodding@hammerspace.com>,
	linux-nfs@vger.kernel.org,
	Achilles Gaikwad <achillesgaikwad@gmail.com>
Subject: [PATCH v2] NFSv4: Ignore BAD_STATEID on OPEN_DOWNGRADE if the file is closed
Date: Wed, 16 Dec 2026 18:04:25 -0500
Message-ID: <20261216230425.8821-1-achillesgaikwad@gmail.com>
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

Commit e217e825dca8 ("NFSv4: Fix OPEN_DOWNGRADE error handling")
made nfs4_close_done() start state recovery when an OPEN_DOWNGRADE
gets a state error, so that files that are still open are recovered.

NFSv4.1 and later do not serialize CLOSE and OPEN_DOWNGRADE on the
open owner's seqid. When two threads close the last read-write open
and the last read-only open of a file at the same time, and the
client holds no delegation, an OPEN_DOWNGRADE and a CLOSE for the
same open stateid can be in flight together. If the server processes
the CLOSE first, the OPEN_DOWNGRADE fails with NFS4ERR_BAD_STATEID.
The file is no longer open, so there is nothing to recover, but the
call is still restarted. If the CLOSE reply has not been processed
yet, the restarted call is sent as a second CLOSE, which also fails.
The only cost is one extra round trip.

Ignore NFS4ERR_BAD_STATEID on OPEN_DOWNGRADE when the file is no
longer open, as is already done for CLOSE.

Suggested-by: Trond Myklebust <trondmy@kernel.org>
Link: https://lore.kernel.org/linux-nfs/da37748dc53e586b22753f85c9eeaf348d602094.camel@kernel.org/
Signed-off-by: Achilles Gaikwad <achillesgaikwad@gmail.com>
---
v2: Handle the error in nfs4_close_done() instead of serializing
    CLOSE and OPEN_DOWNGRADE. Patch 1/2 of v1 is independent and
    not part of v2.
v1: https://lore.kernel.org/linux-nfs/20261214230029.17198-1-achillesgaikwad@gmail.com/

Tested against knfsd with a test-only server delay that forces the
race in both reply orders: NFSv4.1 and v4.2 without delegations,
NFSv4.1 with delegations.

 fs/nfs/nfs4proc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 13f4e2570b73..2269caa63880 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -3638,6 +3638,10 @@ static void nfs4_close_done(struct rpc_task *task, void *data)
 		case -NFS4ERR_BAD_STATEID:
 			if (calldata->arg.fmode == 0)
 				break;
+			/* Nothing is open, so there is no state to recover */
+			if (task->tk_status == -NFS4ERR_BAD_STATEID &&
+			    state->state == 0)
+				break;
 			fallthrough;
 		default:
 			task->tk_status = nfs4_async_handle_exception(task,

base-commit: 089be476fb959ce5a348be492fbb8b707e976f7e
-- 
2.56.1

