Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796447308;
	b=wV1zkZqiHWaueeT7eJKyBVucZnTpmuvtLLNo/XwTyTsO1Y9E22iU9wexVR4y5AkWmjMt
	 urnbygeNbFDZZr2K1c92TWX+QESJlwDuTDcK45tcn9pXQ4afYRy9+sARdOUNq8i2i0GTF
	 U9OquixzPZPJO4asPQKb/eGw7nNw+oVbqTVLIrtCZ26IDx8S3L43dVwZWTWhRpJCHOCgS
	 RmBYHr2Rw5BnyNPjjBcJf2rvwVVnBmEKrXuzfuKdQILei7ooMUCHlzVRTq9Zzt+kbAvSh
	 AMBKRA/s7+m7EXdEGHEowWto5lArKu1gUcnbE2qamHbkzpAJp8bEol8ICbGERoCpQPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796447308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0oXK5VEH2hKzNojGBlaZ651TyWCtypbWQJa7HRmYp+0=;
	b=nHe4HZl6e39TObmvkOo4o1/c+V6VeGYvt211PhZDaP6clwBrbkyE2VFA6qi3j4Csa2bp
	 9NikIe+adPahLIW0NgF0sCkMKZ8XcqoHJ/FEEFg6YYK4DeztCgEtkhseHvIiyK1H3nTFw
	 y09+gFsBWfG6oRRSHJNZjg/unxnooayXxUxQnTdOGxDGREdH6P9efLMgfzgWampiDjXwE
	 o9/W9/FBLyqyexd3jauHMylQVIJeBdQRNHtElA14jFxrVlm0tawqyZZfjkNIUw81LJUsf
	 2iTb7/LYpsjTMTkTiTnSbIIgso7JtbOfqeOw84sK8jVn0N7VoKHGE29NmVINOoguOrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="au6fe/A0";
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A0EA606A322
	for <linux-nfs@vger.kernel.org>; Sat,  5 Dec 2026 05:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A0EA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=au6fe/A0
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so316790a91.0
        for <linux-nfs@vger.kernel.org>; Fri, 04 Dec 2026 21:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796447308; x=1797052108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0oXK5VEH2hKzNojGBlaZ651TyWCtypbWQJa7HRmYp+0=;
        b=au6fe/A0CQAWI+2j89YRhpNN51fPyZSvmHgCGblZ71FeW+SMCeNV9jksnNlg3ijoXe
         da6Vx607ZSvnZNszRkVNicbZfModS9+w7FxlohWpptilS7TsESkHwk600ic7RqHwZg8O
         rf31rty2VJIbcwtYZbai9RP6s8yIPu4F5++TWqF+AguA6SLj2k8O7O4Q4ceIpkTcAZTF
         7OpTCTFx+ZgQjAEOgLIRubkU2tWfCaO5XSUgTD2RaDKJnTW11N7GBW0/rlt1KaSZ+bEU
         EChKA1sl5JfHA63Hpe2Fj781Ufce2KKd/nVU7btiRvBKc4xktCO74VpDCjigm8CSo9W+
         JGCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796447308; x=1797052108;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0oXK5VEH2hKzNojGBlaZ651TyWCtypbWQJa7HRmYp+0=;
        b=d3Q+hd6WtFrxS7JadoWPGWZ59upluyrBIszEpt4tyGcHAhQSqvzEd83GPXLJwIua3X
         mB+DcIIoM5lMOplnmIslGy6ldTd7s+aOuRg1nrWt2EIkxKpsOlF2b+gzW+A2OO60Gl1C
         Iu/+mmJulRYhTs8fu4v6eFQwPXZ2K+2wZVLs2KJ/9CY9LF4hBvmaKtD8wwMbOs7WjhFy
         HrF1mLM5NMph466ypbEpG61/AvPLXDWAqt1PD175BuVB+dLpbX0/NnPn8RgzikGXIKge
         KsWMHwkrut4rW1Pp8AMB7wbDHBLrM6KlW3bSOnXQsNrCNN8SagCTb6KFVPJEohg8wZZh
         h07w==
X-Gm-Message-State: AB4q+uF1cTXNi1WePy8KTQGZev0pFmPezMnnxmykRlWD/doQ0fwihIlI
	6JgtRFHX6XJWdHKTzWDtW7VCF2JjSjSBjPOii/VyCK+nMRISjlIDk7rt
X-Gm-Gg: AZFdTZdvH0hQcFi4fZJiVXltTkBTaINsq5yjLs/5iZMXbNSWoSFZC7y71wtnCMEFDoQ
	8gShPetn2SQ/nEoM/2gK6m4jQQ3Cli8hQwpIN4YuQbNMkXE7dZQXxjVgbtcYGNMAPG+ifFUZCOT
	d1x1BYzK/mxmzLjMu0waf5bTG5nCk4sV7OmRIt43wM7goQOF2JaEyLXcOXxXxxet9s1jvRI+85J
	QRf3kVeXxfZTtJyLeacHifbtxhW6RlkO0AkiB6CyT8d8qcWCnbdHcY9vS5EHupSYJDBvT+wPwil
	qy+hfCTjNxQibcjQ9G74KYJjGMbYQvxDVlny9nm1lZzl1OWoGf7b3Il5X+A1+5lnZW2PCxpeQGc
	BpBabvOeq7YboIRVwHnS1C9onElYypLE3UCmnCs6/qYy3lx/kWnPhxYeMLBcHwjsSY4u/aOZiOT
	RTX/Kk5E5rrJzINo1b5Yj14xz5UV9Loiw7eRI55vC7ybLMDNMAAZYajYWfaBqhKCV6tPBzPlOGq
	rEiCAlh4eIb4vikAB4g3nWMzAyuh6uOEa65pBppbK149qB1KVUiFAUQ2ZBcZZnxaFDPzDizlm6I
	jEJbWn9Xy05dMuKly9gIbBNyXdSgPdhc8/o3ydapAHr9stcmFJErN2Q2jLhwk2b9L3r/eQhaZVM
	NtRkRJFnookc+WmBYAZSODDhstDCI+8NoGLs=
X-Received: by 2002:a17:90b:5306:b0:3b3:c675:d923 with SMTP id 98e67ed59e1d1-3b5e06a0c44mr3742744a91.28.1796447307654;
        Fri, 04 Dec 2026 21:08:27 -0800 (PST)
Received: from localhost.localdomain (103-225-229-184.cgn.wa.pentanet.network. [103.225.229.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d2cec5sm12614806a91.4.2026.12.04.21.08.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 21:08:27 -0800 (PST)
From: Evan Champion <evan.champion31@gmail.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org,
	Evan Champion <evan.champion31@gmail.com>
Subject: [PATCH] pynfs: retry the conflicting GETATTR after CB_GETATTR on NFS4ERR_DELAY
Date: Sat,  5 Dec 2026 13:07:59 +0800
Message-ID: <20261205050759.2295-1-evan.champion31@gmail.com>
X-Mailer: git-send-email 2.54.0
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

A server may answer the second client's GETATTR in _testCbGetattr
(DELEG24 and DELEG25) and in DELEG27 with NFS4ERR_DELAY while it
waits for the CB_GETATTR reply from the delegation holder. RFC 8881
Section 15.2 lists NFS4ERR_DELAY as a valid error for GETATTR, and
Section 15.1.1.3 says the client should wait and then send the
request again. These tests currently fail in this case even though
the server is behaving correctly.

NFS-Ganesha works this way. When a GETATTR conflicts with another
client's write delegation, handle_deleg_getattr() in
src/SAL/state_deleg.c sends a CB_GETATTR and returns NFS4ERR_DELAY.
It returns NFS4_OK only after the CB_GETATTR reply has arrived. The
code in release V15.13 is at

https://github.com/nfs-ganesha/nfs-ganesha/blob/V15.13/src/SAL/state_deleg.c#L1100-L1167

After the CB_GETATTR has been received, send the GETATTR again, as a
client would. SESSION.compound() already retries on NFS4ERR_DELAY, so
the test does not need its own loop. If no CB_GETATTR arrives, for
example because the server recalls the delegation instead, the test
fails with "CB_GETATTR not received" without retrying.

Signed-off-by: Evan Champion <evan.champion31@gmail.com>
---
 nfs4.1/server41tests/st_delegation.py | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/nfs4.1/server41tests/st_delegation.py b/nfs4.1/server41tests/st_delegation.py
index bfe3f6f..86d3cd2 100644
--- a/nfs4.1/server41tests/st_delegation.py
+++ b/nfs4.1/server41tests/st_delegation.py
@@ -384,12 +384,18 @@ def _testCbGetattr(t, env, change=0, size=0):
 
     # create a new client session and do a GETATTR
     sess2 = env.c1.new_client_session(b"%s_2" % env.testname(t))
-    slot = sess2.compound_async([op.putfh(fh), op.getattr(1<<FATTR4_CHANGE | 1<<FATTR4_SIZE |
-                                                          1<<FATTR4_TIME_ACCESS | 1<<FATTR4_TIME_MODIFY)])
+    ops = [op.putfh(fh), op.getattr(1<<FATTR4_CHANGE | 1<<FATTR4_SIZE |
+                                    1<<FATTR4_TIME_ACCESS | 1<<FATTR4_TIME_MODIFY)]
+    slot = sess2.compound_async(ops)
 
     # wait for the CB_GETATTR
     completed = cb.wait(2)
     res = sess2.listen(slot)
+    # The server may answer NFS4ERR_DELAY while it waits for the
+    # CB_GETATTR reply. If the callback has arrived, send the GETATTR
+    # again. compound() retries by itself if it gets NFS4ERR_DELAY again.
+    if completed and res.status == NFS4ERR_DELAY:
+        res = sess2.compound(ops)
     res2 = sess1.compound([op.putfh(fh), op.delegreturn(deleg.write.stateid)])
     check(res2)
     if not completed:
@@ -586,17 +592,23 @@ def testCbGetattrAfterSyncWrite(t, env):
     cbattrs[FATTR4_SIZE] = size
 
     sess2 = env.c1.new_client_session(b"%s_2" % env.testname(t))
-    slot = sess2.compound_async([op.putfh(fh),
-                                 op.getattr(1<<FATTR4_CHANGE |
-                                            1<<FATTR4_SIZE |
-                                            1<<FATTR4_TIME_ACCESS |
-                                            1<<FATTR4_TIME_MODIFY)])
+    ops = [op.putfh(fh),
+           op.getattr(1<<FATTR4_CHANGE |
+                      1<<FATTR4_SIZE |
+                      1<<FATTR4_TIME_ACCESS |
+                      1<<FATTR4_TIME_MODIFY)]
+    slot = sess2.compound_async(ops)
 
     completed = cb.wait(2)
     if not completed:
         fail("CB_GETATTR not received")
 
     res = sess2.listen(slot)
+    # The server may answer NFS4ERR_DELAY while it waits for the
+    # CB_GETATTR reply. Send the GETATTR again. compound() retries by
+    # itself if it gets NFS4ERR_DELAY again.
+    if res.status == NFS4ERR_DELAY:
+        res = sess2.compound(ops)
     check(res)
     attrs3 = res.resarray[-1].obj_attributes
 

base-commit: c512a976d2e3962141f7990845d921ff4f8a03f4
-- 
2.54.0 (Apple Git-157)

