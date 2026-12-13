Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124763;
	b=wTCdj0GQZbE71Tgevx214HisVGQwaemHia+C9fmRKU1stoBMYJoiUwKXIW7YSdduTpEz
	 HXQn2V2TVtrfvhsGjLmAfqo2taZGTSdJBmBa8i1Vz+vSR1Wx1DvcMsBVc7Lz2CovFzTfO
	 38UpZaLmbTimjeimOasZmDeDH2rj7YMrSTNpxu697gTJ+PcfHZb6qyviHkmH1IS++6Sbu
	 byVa1p4xS9WqNvTq144YTrBwoPBYe3eQptxFUtAe9bUAUOhDubfdTyeiKcs8CJMFKzT6A
	 MvCk+tK6WCT58Vev94rX6ZXI0QidNVZTSP6JhVT4wnW0vTM4JYXLygWoHUZgI5KFcaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O3cLTg0cdOjTemk/GaHLBu77dZhYW/jZ2BkYq2RQUvE=;
	b=foHhPIp5C2wBqmbhKEuBW8Rbi5b6O/ndjZRtmR5kkTcgjMBs5PdIwJ5F5DKB6rloC0Yz
	 mERwxNntQkZTu4W9p6i0hR/y7YNRAfDIXCrjaJgyOG9/X3OZc50fTJMfolnocMVAn19T0
	 3ZxR7Sh5Z7JedwtUE/CiHiXwqYZYSVSHhpUDxEK/VY/f+FI9P0pJ7N0sxpHIN13OgicfB
	 J1b3LoHdo13WJaFFe11AEdqul+xI0m9UT5DF57MmDsUc1aABSsOEJSu/VzSVRCxkJTPlA
	 FOk/yK8MThrTttjbmeXYBGcid9fXXOGn4c8/atM5hdJScmiip0pXc3+eDWKPQU5wt3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bPq7MFRg;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1DA606A31A
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 01:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A1DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bPq7MFRg
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f05b465cd1so12568025ad.3
        for <linux-nfs@vger.kernel.org>; Sat, 12 Dec 2026 17:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797124762; x=1797729562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O3cLTg0cdOjTemk/GaHLBu77dZhYW/jZ2BkYq2RQUvE=;
        b=bPq7MFRgvc+aV/EUpF/xZ2mNNq0Ovp2i6LSbsnqiR4z2FW36dPJ3HpxdF5E2zGVE9k
         ffn5OL7jsjZtjFkytO/LSEQjOWfV4oXVKf8dfea57KWsmA0Tmn4cpFm/7YQ4VE5jMtzx
         n2Weloo0QhUdc2xJFDfpexQhrD+ExisaG1ybfHQLKAAzegakh6pmgqdYKthFf1Uvtpkv
         Zq3Ix/DZUCqNumT7yrppmHA38nYObpR5Kae7DiP/8URmWJCNMATaV4ybMcwVUjJ/dKMt
         DHacMTr3UD/pK5NOIFOhbuoW437V7cf7+FIloVo1oxmhJb1hVZXhLPwvax9kXYGESzuW
         M0hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797124762; x=1797729562;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O3cLTg0cdOjTemk/GaHLBu77dZhYW/jZ2BkYq2RQUvE=;
        b=UW6KG0nMF2i+cn/9Mr6xzaNaArs8sMH7D2mMI2LdbZl/AJUTioT53JBnjpGsndlVdG
         HYozOi4KmJcoH0LWNi8SLN+Z2JvmfUGTiXL+Sln8+1EDdXUTPnVbGMOp5AyjZfb89LnB
         r+87LhEecxVubMqSkI4N+ChMspUTqjhJyzWPNZUFM0k9Nk7im4Pmz6TvHJPHMstz8jWM
         mGX8xs/DEXW7yd9a+6xdxi8wPAumJNh6oFvG+akQ/sia8GaLPN3Ua4ZxZm5m5W6V/l9u
         I4tumR/uxKJeWkQ15BeQ2jzTL537KyvOYtOy/bGqZKvwhPz8wuMxbpB+b20WcQXuv+3l
         Af+A==
X-Forwarded-Encrypted: i=1; AL+hErHQ4YoRWS99Uo2/VCJBs9uyH8TMfFIzlNITe/VGrNfLKA7rOhWRpB8hsI3GePsE1Jz6jd3aAohx3Hw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSN23BnaAn7Z0eVbn3burtLla/diIb0rWZdiOPAyZWrPGMhf+m
	Jy8IEskyQ7r9rD3LzjQ5DtCrLcheATX3WdZoyM0iOdTyYUIPgqjdPktdQAy6aj4b
X-Gm-Gg: AZFdTZeaBRHWqIPjgFv4oGDEV5L42piaQpabj/CdTHEl/cQbR4iYUKf8vzPMAb/1xPE
	2Ji984GmEeDoOFBwzyE/gq/8T4080BBGxlw5nb7dDLrJv6nfIty8unyFT7u3p53yJeKbD9XwKug
	v2xz/1iR7VFUXYkP7hlLILLsDixYY0Gxq++jum7iI8b4zygdDHMvLwqE2bEpvdeGDG9XfHpEFlc
	oAeB/leKTbB/QAmGXTv0USR/Bb+AjxH52xh3/A/9/+NumrbAR2Paf25sH/7BnG9eBM020Urci3l
	q3THFVWFGJxzGWC0t8RRLnUi2Olp90HbRTiyU7GGuuODN4L7faQ/E3xmzXfiFAD+/6NZdADWuYX
	7+GaEv92azLY7AktYlBAtHi5Qd5hAGAFGLoZ6qxk2Heg2c2+o2zlho00rmSFu/bgNqfARZcmu+1
	Yx4zU4eL3vzfHUwF9vIijpODVB5jw1kAzluUV+BWTs229p19NK7WHTEs8lp1IDImWjYYFJI506K
	CVQ/iSW13wjDy1EVL2eRV6BW/CfKBMjGVvcC1zRedB38jXkmbsXjLpr8r2ZWyyMJqOHysKnjQhU
	ZSz18HCwY6uS/F6ZDlm8GTb7dCU5YPgMVu018Z1Y2jbVZilEvJbPHXi6umQiDfl99g4ioraWTXF
	+iKGodVcBGNDmHHGlsbcTE8RsIy2tn43B1iw/b8Y8uOjScJncwcJhrAGo/6fLvg==
X-Received: by 2002:a17:90b:1f91:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b8e072d658mr1974768a91.54.1797124761873;
        Sat, 12 Dec 2026 17:19:21 -0800 (PST)
Received: from localhost.localdomain ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3db534sm5792598a91.2.2026.12.12.17.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:19:21 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: cel@kernel.org,
	jlayton@kernel.org
Cc: neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com,
	linux-nfs@vger.kernel.org
Subject: [PATCH] NFSD: Do not WARN when a cached reply exceeds the session limit
Date: Sun, 13 Dec 2026 08:18:59 +0700
Message-ID: <20261213011859.6154-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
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

nfsd4_check_resp_size() fires WARN_ON_ONCE() before returning
NFS4ERR_REP_TOO_BIG_TO_CACHE. That status is the specified outcome
(RFC 8881 Section 2.10.6.1.3) when a client sets sa_cachethis and the
reply will not fit in ca_maxresponsesize_cached, and the client picks
both values. Commit 47ee52986472 turned the earlier
WARN_ON_ONCE(nfsd4_has_session(...)) into this unconditional WARN.

Any client can hit it. Create a session with ca_maxresponsesize_cached
set to 200, then send SEQUENCE with sa_cachethis set, PUTROOTFH and
OPEN of an existing file:

  WARNING: fs/nfsd/nfs4xdr.c:6787 at nfsd4_check_resp_size+0x108/0x1b0
   nfsd4_proc_compound+0x16c1/0x3830
   nfsd_dispatch+0x271/0x790
   svc_process_common+0xe9e/0x1c40
   svc_process+0x5fa/0xb50

The reply correctly carries NFS4ERR_REP_TOO_BIG_TO_CACHE. With
panic_on_warn, one such COMPOUND from the network panics the server.

Remove the WARN and keep the status.

This was found with an NFSv4.1 fuzzer written with the help of an AI
coding assistant (Claude Code, model claude-opus-5-5). I reproduced
it and tested the fix on a KASAN kernel.

Fixes: 47ee52986472 ("nfsd4: adjust buflen to session channel limit")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---

Tested on nfsd-testing 5d9c97c9246c with KASAN: the COMPOUND above
triggers the WARN without the patch; with it the same COMPOUND returns
NFS4ERR_REP_TOO_BIG_TO_CACHE and no WARN, and a two minute NFSv4.1
fuzzing run is clean. The reproducer is available on request.

 fs/nfsd/nfs4xdr.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/fs/nfsd/nfs4xdr.c b/fs/nfsd/nfs4xdr.c
index f321ee32b97a..770824fd60ca 100644
--- a/fs/nfsd/nfs4xdr.c
+++ b/fs/nfsd/nfs4xdr.c
@@ -6683,10 +6683,8 @@ __be32 nfsd4_check_resp_size(struct nfsd4_compoundres *resp, u32 respsize)
 		return nfs_ok;
 	if (!nfsd4_has_session(&resp->cstate))
 		return nfserr_resource;
-	if (slot->sl_flags & NFSD4_SLOT_CACHETHIS) {
-		WARN_ON_ONCE(1);
+	if (slot->sl_flags & NFSD4_SLOT_CACHETHIS)
 		return nfserr_rep_too_big_to_cache;
-	}
 	return nfserr_rep_too_big;
 }
 
-- 
2.53.0

