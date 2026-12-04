Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394450;
	b=xcc3cMTF/DkNI2EJivC5bjTrskhYVO64FrQKu8XRNtcto+FHxV8qsPt3ijaVf5rNAXZn
	 A7Qql1lb9rKzUeEbXVOEmiutaho6gkw2y+2PbvWHwqFrallamzvfj3OKgaLlrCysTPrM5
	 6JHlh7Q9pAaqeeNaT0WYvDR1IwBf3BcFnYeYncNeYwsfg8k8vRAZNEi6zGtOyD/Z3o4fK
	 TkizkrVU5FX0V8MZgX3Nw5nP1zU3lpvbAlPn0vH6D0PqAAtff6ct38IvTBH5JHUJUTnzY
	 /3mYaQD6zTNr8d+KmtpX5lr49PYkWSVAg0dsdaFdGO7xH7StUu+pf8iJhSHYeMwURMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UoQva/0Tr8QsBQZSg5ot415ylklP8OjyBtdrCsqpGZ8=;
	b=U2Eb1rZ3NxDW8kc+6ZwYP0Cb1uZ1CY1kCBxevGFyOhWRoJB3yK5sGpBO0WpcAgr2E9EV
	 q+XBh6tjuatIvo43wi1L7UECA69+A6sj9yg4mI0/cp707ksq9fmazXNtla0l/spVHWxzL
	 4k4V/W9F5gMoP03THlb42RpmiVqdULcihWC9DMlwN4w6CI/QWV4clKdizSqAPgKLdMyK4
	 Pvy6kDa+4p1PZU7DeZaFUnmgOdVNV51pD1HFGxf6+okFHP7TOm7AvSchPKEaVpbTpPm4g
	 AHial1KGOdSUZiFHP8E50079W05VUC8Ge7h+9LIXWSywdSJvFF3ft64A2eE/KRJPZ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+Lo4PFY;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADEF606A33C
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 14:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADEF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+Lo4PFY
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a42b34e930so871639f8f.2
        for <linux-nfs@vger.kernel.org>; Fri, 04 Dec 2026 06:27:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394449; x=1796999249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UoQva/0Tr8QsBQZSg5ot415ylklP8OjyBtdrCsqpGZ8=;
        b=s+Lo4PFYh4USg8P8d0rhOlByjxa8S/SJe8MzfsUObWoYQzAX9KXgOabd3mU0Zemdqh
         RA+KyaBo2SQoSUUgg1ee/GTYR1s7x/+0hIsu8UdUMM16/dWDBHLrd1Jg67qHQsdDKooU
         KsWUaZXnA9Ap5w7MRRUSG4/DRgVEFkjl4PQVoT0ZSyqoKF8XyRns4Hyhv0f5gZ1fzUWJ
         Mz7ZzCHYWR1QpoJAg/WFxveSLP64gNdVke63ehndLORT3F2PbcQYmgRqtdt+8flBCgme
         7/AdVkFkZrvcGonVwCDp1Q22gKnjtK4voB8MCe6T+cttKqEWdxsjxnsJUywECqbcROD4
         +bnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394449; x=1796999249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UoQva/0Tr8QsBQZSg5ot415ylklP8OjyBtdrCsqpGZ8=;
        b=Q9NG9d7KTQubKhHXrZVP43x0r0oH77g1e78bdVdMq3bYNsJFf/dBrmJj16rguX4ZLv
         L8GUrDAcryxi7fMDUqYN5LuTlMKMu+C3sAwIPbcwGHC7xDpg/i5YddnsVPdu2Vn9vf/k
         jOhwDsIHWTA/6HknYz2FG4eJO6qCf+bZLVweqzMY+RpQ+phXPsECCldE2iDIMWJ7bB4j
         P5c+PJIVxQYYZA4WyXCl0+iFku1gA2kmwzobozXSZ/Xfq5OT+NpcoOnKcwTqCcROYMv8
         nLYkyTyNdjVFXfWcHg81+0kqt6f5ps635XjDidOhffYtXQopmkpR4rE+uJ3WiZ6f0pgL
         /RNw==
X-Gm-Message-State: APuU4Z/nNYqXcAm5m3qvmLrq7rlUWmv3nPefHgeUPLqbhWa3FqBSyGze
	DJwGOhFfBREb1IKi4tABKE4LM8HqcR3mrb2aqtxi1UBeDNcMDGofzbC8
X-Gm-Gg: AZFdTZc846L9ckYD29jY0Tt6QZX9WOhitsgCyiHi7PKaNFAwYAUa7GGmkVxfWK3399/
	PuP/EHW7JbC8x52ZsaHiG5E3NyXMRXerdCj6zs56WGrm4XPyRHCpcXJEzpfhjweXt6jzhPeU/JZ
	+086zwVVP3+YESBffWAtBzTFKrb37F2BwWHBAU/WThXHGw0jdgA2++u6ezWPnfGLA/UgGIYNJmX
	VRTouv1x4zoI41N7xt8JRKi3YfvjZ0Js2aCrTLz/1vbP5QJ1AIv3ksLk0qyDdYOTNnjcgVCX3UL
	rgenBVmDZAXIPVgQsYC4DKzMZpLA19W5Uq67JbE8J9SF20hAHzOwDxLLe5C35pRDlxJf3IJh/Q7
	Esr6ADRt3HdIeQnaifJa/krlWHPocNL+YQ+CMH2nM7oc++VExKXco2lvJaWna1MJ6I7kUdOcgps
	s29Mx9jun2hjjjUPu45A48ARhBVDI3T7AcU/xqsffv96bflNgXHS7wq6bFMfY4udsVSjQv0kZCS
	XqQCclCPIiAk/e7WE/NpgDGCpv363+kqVyffcGvQ96ivtOZEWBocCdVCy8T0NBgqleh8Y9/XPb6
	5DBw5CXdKg1PT/eH7D+mtqJRzLoFHyHkAerdTvDBe4PFHegxnhXZtevWt7B0AraorBV6I85vOfa
	WbU6RJkI6yA==
X-Received: by 2002:a05:600c:1d1f:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bbeb850fb4mr41051145e9.9.1796394448574;
        Fri, 04 Dec 2026 06:27:28 -0800 (PST)
Received: from eldamar.lan (c-82-192-247-196.customer.ggaweb.ch. [82.192.247.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeeef5176sm25426475e9.0.2026.12.04.06.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:27:28 -0800 (PST)
Sender: Salvatore Bonaccorso <salvatore.bonaccorso@gmail.com>
Received: by eldamar.lan (Postfix, from userid 1000)
	id 61DC0DC04A2; Fri, 04 Dec 2026 15:27:27 +0100 (CET)
From: Salvatore Bonaccorso <carnil@debian.org>
To: Julien Leclerc <julien.leclerc@saatchi.fr>,
	Jeff Layton <jlayton@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	1153524@bugs.debian.org,
	Chuck Lever <chuck.lever@oracle.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org,
	Chuck Lever <cel@kernel.org>,
	Salvatore Bonaccorso <carnil@debian.org>
Subject: [PATCH 4/4] nfsd: fix FL_SLEEP being set unconditionally for all LOCK types
Date: Fri,  4 Dec 2026 15:20:32 +0100
Message-ID: <20261204142703.1100372-5-carnil@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204142703.1100372-1-carnil@debian.org>
References: <20261204142703.1100372-1-carnil@debian.org>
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

From: Jeff Layton <jlayton@kernel.org>

commit 246a90a5109bb2857db41f491277882ee2743b26 upstream.

The FL_SLEEP guard uses lk_type & (NFS4_READW_LT | NFS4_WRITEW_LT) which
computes lk_type & 7, non-zero for all valid lock types including
non-blocking ones. This was introduced by commit 7e64c5bc497c
("NLM/NFSD: Fix lock notifications for async-capable filesystems") when
refactoring from per-case switch arms.

Replace the bitmask test with explicit equality checks.

Fixes: 7e64c5bc497c ("NLM/NFSD: Fix lock notifications for async-capable filesystems")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Jeff Layton <jlayton@kernel.org>
Link: https://patch.msgid.link/20260611-nfsd-testing-v2-10-5b90e276f2d9@kernel.org
Signed-off-by: Chuck Lever <cel@kernel.org>
Signed-off-by: Salvatore Bonaccorso <carnil@debian.org>
---
 fs/nfsd/nfs4state.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 6487d9706de0..b911c08546dc 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -8398,10 +8398,11 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		goto out;
 	}
 
-	if (lock->lk_type & (NFS4_READW_LT | NFS4_WRITEW_LT) &&
-		nfsd4_has_session(cstate) &&
-		locks_can_async_lock(nf->nf_file->f_op))
-			flags |= FL_SLEEP;
+	if ((lock->lk_type == NFS4_READW_LT ||
+	     lock->lk_type == NFS4_WRITEW_LT) &&
+	    nfsd4_has_session(cstate) &&
+	    locks_can_async_lock(nf->nf_file->f_op))
+		flags |= FL_SLEEP;
 
 	nbl = find_or_allocate_block(lock_sop, &fp->fi_fhandle, nn);
 	if (!nbl) {
-- 
2.55.0

