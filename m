Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563763;
	b=b7rqatb16k+WV/X2UY0Icau4wo9W6WgO8qSMs5wyY8Pa+I8j+MeuKyjT/QWZQzx2IISX
	 TF+FNETglmRdyXE7JXobGSQmdOYJrpQVsmtION7n8iCpJcUletoDUig8ekGB91w+6Iqa7
	 Y1+WdISMJEjCXNf3E2H6AMJcGpYvIN2ns5nRXs5fQVR4APehaZYRFmQIcC/tJzPbkT6lC
	 U9aMf2moUnLv53b08aDSa2RUg91OFZuqHBsJXPLb7J2DISw/QKfLc/89T0VQGDColK1h7
	 rvh9AIKp7Dua92qd1nRaU1KJIYtZK8a5bWhdcafAmsOdZLOGgxlOvgBV9+ub9yp8V0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rQbTOthQHhJE6VXkLs4KLl2B8nsIu52uSf052G6wFXc=;
	b=TnHR1ElxoCucgmNVQsZhmvXEqcFRZMk6szxPSgUl+K4m+Uxk4X68laoWuHPVCjKtIQKu
	 wB5Fa8Z/2j1PT+/6kQVeBhLSmFNrKf4xKlaEok1Ceyx+IY9FLr0WdVp3Pq8Kxf2mMQAZ8
	 eFU/LTFWcOrCDkcCZfTEVBKZGJHEpaHGva8MTeLfHLRNF7t2yU2fzwg4h0Sr1iflQLyJR
	 QGjR3vt3v7rScU73UEucq1yZZV4J8MfWKFV8JGmWJjshNUYZW7Rxquh3A+5JX55Iyze15
	 4mKpU6/lBqo50Ehqi6X/pYlQH4ebj5P7JIc7HgaunSMH/mOYuqst+h6KYxAL9o96oeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pe8Q2BId;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D009606A31F
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 13:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D009606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pe8Q2BId
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so177975b3a.2
        for <linux-nfs@vger.kernel.org>; Sun, 06 Dec 2026 05:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563762; x=1797168562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rQbTOthQHhJE6VXkLs4KLl2B8nsIu52uSf052G6wFXc=;
        b=pe8Q2BIdbH8xytwuNCLb9FqYGeCx1FzzgEEwzL45SILneV7ltkblOyso5QuffrGV1k
         ZdV7ZDufWJqRgFyVMwI77wlutt2OKJbgPgdDnyW6BZiG386EP68lNLWLKtFDqDVtiYKG
         kyZz9y+k1jlhhjVw5JubhagP3Dhju0EVq2JOVO32zCEW8YfdDW86xN3AJZPmgQRtu+Eg
         OiumR1QxoLAzBOWSgnPgqtc+CZW2SWPL/UUT288kHVqMQPu6EqtJDULU4U2inhKmRHkn
         Obm0j1piV1r9/5AOL5RdKCBQeDzCxZv9k322UG4YgjOaDql6u+vUg7KqIQVkSigJZzE8
         5spg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563762; x=1797168562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rQbTOthQHhJE6VXkLs4KLl2B8nsIu52uSf052G6wFXc=;
        b=O4HO7LGRFppOYomLtFGExBRz1H3rREtjW/JzqJW305d/X2gOiabQDN1xZ3tdJb6pMf
         6Y8i3mPIRV/BS+PUG5Lbe+NXG/bMQlsU3SwHNiszjTR73gFJX4P0N6MxDjv7uQu6vX8Y
         LS6G+tN+wXKv17v6mrAXCcWOvaFYL36iEboCmV2tn6/SZAg8sbCHVGSK9+/JyWk8UUdQ
         9gNZMg5hzeLlc/DVPljk9aSdJAwcI5fGHsYv2VM2BnnNncBunofyp8Vs2eP4HTjBy3wI
         wE8NvqTyNmu15qreQxWHRsOZ6KXGjfRHuIfKS5n+3vFqbMuw9OdGuo696yFivb+aGyyU
         TkOA==
X-Gm-Message-State: AB4q+uGuvAi09AbQWUspns58CttHotMD2vKXBova3e2KtPGfvMCJLzUk
	4kpMEeg5rzenjTg+CCsiBB8FP2W3Fw7m1BCY8+0I5YBljtzlgpnhcTMq
X-Gm-Gg: AZFdTZeV3r2IBmjv0ZAl6buSDnuUIVdGkv0UErV9F2H7O8j+Xg6OM8QY/BeNfJkWDja
	4Hv0RtTYm0J+2QE1E7rzUC0mORW0aRFizwtNouWbponv7lXDuBXjHD7uGoylB3LhNJKF3fTllV1
	ky2XuZSoCuSs6hNRECv7Pin03pX9RL4DR7ja9wPQyFHwIRflCJT3TCev4xZMdiHIbVUacflhwh+
	ODRJBs7hwT9xb8Fv+YGx4b2rgS7RUIWIVsl85D49r/3P/7gL5Zww4xEMMPpV1Wkas1m44N4f2ez
	aeFadKbsOznsohuDicO/2mn9YtyBo8oVoBJb+q7Jus5q8i42WKo5P13WQF+8CNolqdtTjmXBhBm
	v7lrf3Q9aCXRqjzfTUgluTllUGxPBZWOCuLxD1UpXRioa03qCWSpOj+jw55tFSHb1o7uFk2NgIV
	Oc+U1SCHjRBpNUkopDNNU0ro8jpQzqpaTHyMU6XBi9U2Pj2CsG66OFQa2QYMg0v/q8Ezq+t2F5H
	9UM2WR03PM4g8rVmhiSxz8aJCLgw+cgxKQvPhKv2N6m2w/BWyFjU4wcj9Inh6m7/6qypvdwFux2
	itSXWt6gTu2OshnaBTG/X0C2dj4q0tiHfSxGFZLSJoTKpf2uPdzvAg==
X-Received: by 2002:a17:90a:ec83:b0:3b3:b595:2473 with SMTP id 98e67ed59e1d1-3b5e06a0c4fmr6797365a91.24.1796563762533;
        Sun, 06 Dec 2026 05:29:22 -0800 (PST)
Received: from localhost.localdomain ([183.96.27.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d5e934sm18079219a91.10.2026.12.06.05.29.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 05:29:22 -0800 (PST)
From: Seunghun Shin <18shshin@gmail.com>
To: calum.mackay@oracle.com
Cc: linux-nfs@vger.kernel.org,
	Seunghun Shin <18shshin@gmail.com>
Subject: [PATCH 2/3] 4.1 server tests: add OPEN_DOWNGRADE test with an old stateid seqid after OPEN upgrade
Date: Sun,  6 Dec 2026 22:29:15 +0900
Message-ID: <20261206132916.45047-3-18shshin@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206132916.45047-1-18shshin@gmail.com>
References: <20261206132916.45047-1-18shshin@gmail.com>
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

RFC 8881 section 8.2.2 requires NFS4ERR_OLD_STATEID when the stateid
presented carries a seqid older than the current one. NFSv4.0 has this
test (OPDG7); add it for NFSv4.1.

Signed-off-by: Seunghun Shin <18shshin@gmail.com>
---
 nfs4.1/server41tests/st_open.py | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nfs4.1/server41tests/st_open.py b/nfs4.1/server41tests/st_open.py
index 92c06ba..a42b10d 100644
--- a/nfs4.1/server41tests/st_open.py
+++ b/nfs4.1/server41tests/st_open.py
@@ -232,3 +232,21 @@ def testCloseWithOldStateid(t, env):
     res = close_file(sess1, fh, stateid=stateid)
     check(res)
 
+def testOpenDowngradeWithOldStateid(t, env):
+    """OPEN_DOWNGRADE with the stateid of an OPEN that was since upgraded
+    should return NFS4ERR_OLD_STATEID
+
+    FLAGS: open oldid all
+    CODE: OPEN33
+    """
+    sess1 = env.c1.new_client_session(env.testname(t))
+    fh, old, stateid = _open_upgrade(sess1, env.testname(t))
+
+    ops = [op.putfh(fh), op.open_downgrade(old, 0, OPEN4_SHARE_ACCESS_READ,
+                                           OPEN4_SHARE_DENY_NONE)]
+    res = sess1.compound(ops)
+    check(res, NFS4ERR_OLD_STATEID, "OPEN_DOWNGRADE with old stateid")
+    # The open must have survived
+    res = close_file(sess1, fh, stateid=stateid)
+    check(res)
+
-- 
2.55.0

