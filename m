Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244971;
	b=z9iQ2AQnQ9/NaZA5JcIcW0wnYM5DeDiIpoEVGaRNkS/7lgp+FFp8ujcnZA15yDtolfKP
	 lRWHJhXCLrbGtyyPAvUCYLCYawUI9roeTPnws75nlnScIS+iZsJqaFf/L25Uhoyt6AG1l
	 Hi2TlG7GUNifD7fNlAh65pasmoT/VCXbmjL9+O0M/1tlvrvX091Yz7cigZRiyWmLRjAbr
	 WApFovIHZ0PloFEvGiwVXTfiPCpU1r1HWddFD12ue6tIyEYab5EpN0NDagwyccuIjtBd2
	 zhilymYfWhPpXguLtUd35Qgb67XMtdD6iRBO5PeEUf9mJW+AlWrE2e9vR/rEcM+bnww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VsadZCEXN0jUYxuZ0kmutgDo/uOQp2v+oC6adfNrAjE=;
	b=Gq/pprcdi32S02L+8BDmGbwAEw8YtEqB9doOcPthALSCteiQ/KqH1CtY/kReBgCgeT+v
	 oWFYC99PLqFytaKwGpFohUI3+8YNznNQ0QkPdo4vLacyWktnwsUxkC3vWqmBOb0J5wdXR
	 ewEIZhLqVtsfXsXXXO+DjB/mHE3L484XsQRGaWwM/jCwVMr16KpQ7DoQEFQfj0bm2hvqa
	 vUAv0vgT9ejDvEPw8fjHed8LnKjGWmUJzJjslcW84V6eUXGjEZIruXg6lqc0/Av3gPXC/
	 4ajaPn0Qp6FS5C8J3LlnLQh/mvZzm0s+hSGxUn6KZPhWzBjIx0+xuZh9Nn81Qmwg49Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WU+XF2Qc;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA27606A327
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 10:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CA27606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WU+XF2Qc
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c516a574bffso516940766b.3
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 02:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244970; x=1797849770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VsadZCEXN0jUYxuZ0kmutgDo/uOQp2v+oC6adfNrAjE=;
        b=WU+XF2Qce/UInB+g12uOph4VsTCxWRQdxEu4owKHit67ACIuvzoZuGX2gAeT6EfMEK
         f70Wn4LutBFn7Du3h0eEvusBtDggx/b0LxrV/iCQAW8bctHw1GbhITzFfPiXNp+m/LnH
         J2H4E0dDiVxjzFzfX1aOjf6EYjGz6edcXeu3fG94PSK2G4MbQKlGMIT+ppQDbQIYrYX0
         iSNeRjPYFYH7W5ooSdkAZ1r1ZP3sneWSix+DOKO//wtibwq1wy7FKAUy2NdQqWZO0cT/
         TBy+x7/3kOE7mxsvILCYvfoeg7Da/SxbH0IW6Z3LEdweg/q3qBNTDl2tRU3n1uRfbF6c
         ZekQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244970; x=1797849770;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VsadZCEXN0jUYxuZ0kmutgDo/uOQp2v+oC6adfNrAjE=;
        b=n1M8jjJxybqZ7gu+gg9xGvQn68VVHh7PHtbCY9MmSlYBefI0wy4kLf7VGwkqWDvaw3
         uraA0vdBIpjqcAQucu7Ptt++WOC3C/ANrEjgU/kxCYJ4MlwzAl4OzaVvROgFDtnv9t3c
         nQA3PZImkUWtFh7iriNM/Wexu4jPeQwSTkKhXkgUvfG+yBGm6kYCccC0GjCOQJ3m8aeV
         BlMgkD4fY4HXtvEofypTaSReEeNUipJJAIvWlHH/kDzu5VRwsAv4qYu1Qm+30DsB9ec1
         DaYN9nWzuonax5fpKfClCR9IXNwYVhjq2c11ekBiVmTxIW7Yf04qE0vvTLDLbT78h7Xu
         8IHw==
X-Gm-Message-State: AB4q+uHA1JiP3NgjOMEKoo/ajXWTXd3K0fNDWX/OaJo3G7YfKpGv2oFV
	BR3704xmiBEpbl+JUCWSIfBc+G1XPl66OKZMkul/0YlG+mJdbDYk+4Ij
X-Gm-Gg: AZFdTZe+OkVjmxrsvNMFcvGll1qoxVEFnr0ipPeWfoMVP8oH+Msc3BFC1AAh1CXaXmF
	/vHjN9Vtynqo6VAkZbRN2C2CSDHCA/+X93wZJc32j6BPMyua+FQtkv47db9xKCnyivbpdMPh3oo
	mRTKGLd7DQmzKU7WzWsq2wMH2B+mqZrNyzhELxe6YpxmCuvklbzMASvMJsZs/f3SVMBcAlSQNus
	9fgXm4cXQlPZ9ij2mrM2uNGBYwopafk74NtbbT0acXTMc/ynG1Bchf32AN7oefvZg36Tj2iuu0e
	xqCkYef6ykC1o1GzFdVYrzqMrchmJskMFV8UViKd6NzPevFGcTkyt7uY+m2ZBUyYNlWLR8XJVNb
	toC33TLtNQTqFqdrituKOnAepz+LDGxo6w9dYZ67RDQXfsu701MPPSPZaVNFpVFnpmftIgEHmg/
	2+l9oYpanNAobl0oWgntQfOOPeYzzY0bozopq+69boZ7gjlQzQYKA4woY1F1UoFGBSy+fCXx9t7
	ZcpswTMG7aHpG9I0ZnpKm7znPMSCXZdx38C5oY4Gx1nJPjb3KsuwGnyjYuH1w0wreXUssixhiSi
	Cx954OOsP7D2vsA4O4euzhhVsVbBXQlTs5fy70fjxDscIdk1DPaTUt+wEqhmkYtcBgWtK7YE
X-Received: by 2002:a17:907:519a:b0:c55:83d9:9817 with SMTP id a640c23a62f3a-c55f397dd13mr349371266b.9.1797244969730;
        Mon, 14 Dec 2026 02:42:49 -0800 (PST)
Received: from localhost.localdomain (173.242.112.181.16clouds.com. [173.242.112.181])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3cdasm166324566b.41.2026.12.14.02.42.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:42:49 -0800 (PST)
From: VeroFess <coderzeng@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] NFSv4.1: Fix error propagation in referring_call_exists()
Date: Mon, 14 Dec 2026 18:42:41 +0800
Message-ID: <20261214104241.215502-1-coderzeng@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Haibo Zeng <coderzeng@gmail.com>

Commit 8618289c4655 ("NFSv4: Fix a sleep in atomic context in
nfs4_callback_sequence()") changed referring_call_exists() from bool to
int so nfs4_callback_sequence() can check for negative errors and
return NFS4ERR_DELAY, but left the trailing '< 0' comparison on the
nfs4_slot_wait_on_seqid() assignment.

When a referring CB_SEQUENCE arrives while the referenced forechannel
call is still in flight and nfs4_slot_wait_on_seqid() returns
-ETIMEDOUT, '< 0' evaluates to 1. The loop breaks out on 'if (status)
goto out;', and 'return status < 0 ? status : found;' returns a
non-negative result instead of -ETIMEDOUT. nfs4_callback_sequence()
then continues processing the callback rather than returning
NFS4ERR_DELAY as intended by RFC 8881 Section 2.10.6.3.

Drop '< 0' and store the return value of nfs4_slot_wait_on_seqid() in
status.

Found by static analysis (Invar Verifier).

Fixes: 8618289c4655 ("NFSv4: Fix a sleep in atomic context in nfs4_callback_sequence()")
Cc: stable@vger.kernel.org
Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
---
Invar Verifier excerpt (ensures: wait_err < 0 ==> return < 0):
  error[E0401]: function postcondition (`ensures`) violated in `referring_call_exists`
    --> fs/nfs/callback_proc.c:525:2
  524 | out:
  525 |     return status < 0 ? status : found;
      |     ^^^^^^ postcondition fails (status == 1 after `< 0` conversion)
     = trace:
         |- fs/nfs/callback_proc.c:483  enter referring_call_exists(..., nrclists=1)
         |- :515  status = nfs4_slot_wait_on_seqid(...) < 0  [-ETIMEDOUT -> 1]
         |- :518  true   if (status) -> goto out
         \- :525  fail   return status < 0 ? status : found

Tested on 7.4.0-rc6 in QEMU over an NFSv4.1 backchannel proxy:
- Forechannel reply released after 0.10s (< 0.50s timeout): referring
  CB_SEQUENCE returns NFS4_OK before and after.
- Forechannel reply held past 0.50s (-ETIMEDOUT): CB_SEQUENCE returned
  NFS4_OK before and returns NFS4ERR_DELAY (10008) after; retrying
  CB_SEQUENCE once the forechannel reply completes returns NFS4_OK.

 fs/nfs/callback_proc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/nfs/callback_proc.c b/fs/nfs/callback_proc.c
index f9362f740..b8066b568 100644
--- a/fs/nfs/callback_proc.c
+++ b/fs/nfs/callback_proc.c
@@ -513,7 +513,7 @@ static int referring_call_exists(struct nfs_client *clp,
 			ref = &rclist->rcl_refcalls[j];
 			spin_unlock(lock);
 			status = nfs4_slot_wait_on_seqid(tbl, ref->rc_slotid,
-					ref->rc_sequenceid, HZ >> 1) < 0;
+					ref->rc_sequenceid, HZ >> 1);
 			spin_lock(lock);
 			if (status)
 				goto out;

base-commit: ba92c8e1771d5abde20da68570e7a5b1a2c63f1f
-- 
2.43.0

