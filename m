Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563766;
	b=RVQZSE9oTM1OWEVOxwNT57FYF92hJ7Br49OyUJ+7PRfCOvusVN1uYACd7N7wdBhRZh8H
	 KMr1EFFkvibJ0FxZwxeRAdSpA3XKlQkBLjHPiqMwsjWAv7GYc5Y1BeQ9Sp32v40/NHKzd
	 j8H0BCYCI2UOXT9j28MuXvMxk3FALmYOv2TtswKQrV48ZhATvUNObyNI0Foy9IH8v0uN9
	 mAQ8oREmGun3Lb/37mbvFCYuB8P2TRsvaT9KC1QIqjXiFOCLXiUzqwhcmnHoUj4xWsUai
	 X17a6Xnd10eZNLoT6MbWjWekIP7QIlpVXaiCaM/CZtjlf8+vsOuMDiKheyVhr6hJTrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kBy4ON+ikiaqg7eq7bguupBSSD5tXrxGHJcgTT3juS4=;
	b=xvI+Z1J7NPHM/qYO0iyTnMVJufqV9WE98i1aE4Cx2sXpQzJfgkDXkqeN4JxaKm9yqilF
	 RJlp0A56LqiNSyqhIv0SLlAYN3ZLUYbH9ncBb+ViTysnvMg8u8neI46TjKQEk3Te8x806
	 H6/H/VapxLUhAL0MSiBpL4Mto0QG/PphMHr0bANpiEzHINIGrQZP3cOfNA14BP4XBjH5n
	 4QiXIeEr1VbTUowNgpCo0N9Ll0c+VFtybngO5PsGuLDHyCqFa4VL07P4MbpWfYjDPV8uA
	 3whzdl9XM6cZpwAaDqrzvdMCvXiVmdtwjIEBq2BhYfVOmYBTyLapdUqSihBeVWGfAuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BOAI3OhT;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5715606A684
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 13:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5715606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BOAI3OhT
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f041f88577so14495795ad.1
        for <linux-nfs@vger.kernel.org>; Sun, 06 Dec 2026 05:29:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563765; x=1797168565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kBy4ON+ikiaqg7eq7bguupBSSD5tXrxGHJcgTT3juS4=;
        b=BOAI3OhTkW9TXqbShtuj18iJkqONzQDbDgQlMv+CZxoQ9yoJR5Bd17tOMiWmk+As38
         YUok1Z/awLbWTl9U48CWDldazIqo88YO4yIkHTsA+FhB9fbP8aNRb4gJJX7M+u8TzzpZ
         LM63OhgbUsRIXzVShxN+oSaGBmsDyMidIvWZZkjRwSMzU5i43/oGq6QWRPLAKCdQls1s
         HhlMnptN9hSS/QuMXX7jUy37ERIkT3GdQBgjw6oCw8y/PJyN5FNqZdkZLLDaM8J+VnGd
         5E/9/s2tSOBjnkKeQrZmQ7WRcVik7r9S1jMnF05NNc87gSwsYVBOMaHC324z+ZdXPNU5
         xjKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563765; x=1797168565;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kBy4ON+ikiaqg7eq7bguupBSSD5tXrxGHJcgTT3juS4=;
        b=m36io6dKYkDFwcc9nfAPjFrhprea5p8fz7iRp9OdiRGwSr1Ve+Ead4zyGAwknW0P9b
         Cgccazy60BZ0K2a3tHXhoKUuy6RdkiSWw7EY9wj3jHLoQQgxFmuENCc95GlCChcTZXW1
         MKlKRPWiM00zKjDzaFe5Fq+eLoT8VSf8MlO+BzgWYpOXIPE53b4bL4qOjilj1pW6vRkH
         zgtU4xpw0onspNOcuq0zdKrvsLI3CENADYi94tDUEi5SOa0Jt7rCVj7kLwNF4a87Ev1u
         VVqtYm294esjbraZ6cYd46n08HhHdxqbaUvC3e4wcPU3vyHIIZPLTvMO5Q9b83tHQjtk
         R5wg==
X-Gm-Message-State: AB4q+uGLTJyhGNxUAO0UPEHDousj4g59w1APqrR+Jh2qwYcHEt0LYZ7t
	j749F1SNyS7eSyhqcHyvTgulTyysr2PVa4AKB/6/F7npnRBaC99vDt+C
X-Gm-Gg: AZFdTZesD0NhTch8oPSGRusXiz86RKUS0xZjlNsdhyFWoU49T9SyOT6B859u12AKGyw
	ZtBzifXJpDMuTl/8La+5FaaEnHW4XazWOYXnvrlPAVNGgdTS9VoXqQbLXwA7A3iNlyvyzbS7Haq
	fGqx3LXsQpbYdBDU2/jj23rXsPdTOiQt21rwivAZPr6UFrma/Vu/ccgdqwF2a/jGdKZ0UpsWtZA
	CRCDNc40i1GXQjP8Hol1OFB0l5rVbbGB+39UQRA/EacJKIsaWjZs5JL7Sjjm8YyqyIyqiOeIMBz
	LF38gN+xlBXEZfkCgbON9OaaoBDjg7lzSRFnKfD+ZnpMgnNaQpC44QA6HatcSAiSfvQAp1Yv044
	2zAFRfOzMg6+gxzMu6J0bDBbslNI09mYCpgnJ/DNxnBUXc/tDYnTHHCp488TBtbcm8Lmq3Q429t
	Zdak4WPh+8aBCcu1Sl+YbUu4AIqHcQhJbzlV9RFqaIZIy19pgvPUkcuyZk/YB9FbvQHP/oj/wzD
	W2QTDnIEpbUsVNojAHGyjMG83IWq647CWMjUc/5pUBNT27Q8m7bYNobmRXZvGIU524BC8RK6Cwe
	mcQStIDPknCGXH04Rp3dBXFt6IPfhlKbbqbUWvGagsuk6e2bdQ5A0g==
X-Received: by 2002:a17:90b:2d4c:b0:3b4:127a:2bbd with SMTP id 98e67ed59e1d1-3b5e069200amr7274143a91.10.1796563764999;
        Sun, 06 Dec 2026 05:29:24 -0800 (PST)
Received: from localhost.localdomain ([183.96.27.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d5e934sm18079219a91.10.2026.12.06.05.29.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 05:29:24 -0800 (PST)
From: Seunghun Shin <18shshin@gmail.com>
To: calum.mackay@oracle.com
Cc: linux-nfs@vger.kernel.org,
	Seunghun Shin <18shshin@gmail.com>
Subject: [PATCH 3/3] 4.1 server tests: add LOCKU test with an old lock stateid seqid
Date: Sun,  6 Dec 2026 22:29:16 +0900
Message-ID: <20261206132916.45047-4-18shshin@gmail.com>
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
test (LKU7); add it for NFSv4.1.

Signed-off-by: Seunghun Shin <18shshin@gmail.com>
---
 nfs4.1/server41tests/__init__.py |  1 +
 nfs4.1/server41tests/st_locku.py | 49 ++++++++++++++++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 nfs4.1/server41tests/st_locku.py

diff --git a/nfs4.1/server41tests/__init__.py b/nfs4.1/server41tests/__init__.py
index 156c5e3..13c778c 100644
--- a/nfs4.1/server41tests/__init__.py
+++ b/nfs4.1/server41tests/__init__.py
@@ -23,6 +23,7 @@ __all__ = ["st_exchange_id.py", # draft 21
 ##           "st_debug.py",
 ##           "st_loop",
            "st_current_stateid.py",
+           "st_locku.py",
            "st_sparse.py",
            "st_flex.py",
            "st_xattr.py",
diff --git a/nfs4.1/server41tests/st_locku.py b/nfs4.1/server41tests/st_locku.py
new file mode 100644
index 0000000..37b511c
--- /dev/null
+++ b/nfs4.1/server41tests/st_locku.py
@@ -0,0 +1,49 @@
+from .st_create_session import create_session
+from xdrdef.nfs4_const import *
+
+from .environment import check, create_file, close_file
+from xdrdef.nfs4_type import locker4, lock_owner4, open_to_lock_owner4
+from xdrdef.nfs4_type import exist_lock_owner4
+import nfs_ops
+op = nfs_ops.NFS4ops()
+
+def testOldLockStateid(t, env):
+    """LOCKU with a lock stateid older than the current one
+    should return NFS4ERR_OLD_STATEID
+
+    RFC 8881 section 8.2.2: a stateid whose seqid is older than the
+    current one for its "other" field is NFS4ERR_OLD_STATEID.
+
+    FLAGS: locku oldid all
+    CODE: LKU1
+    """
+    sess1 = env.c1.new_client_session(env.testname(t))
+    res = create_file(sess1, env.testname(t))
+    check(res)
+    fh = res.resarray[-1].object
+    open_stateid = res.resarray[-2].stateid
+
+    # A lock from a new lock owner creates the lock stateid, at seqid 1
+    open_to_lock_owner = open_to_lock_owner4(0, open_stateid, 0,
+                                             lock_owner4(0, b"lock1"))
+    locker = locker4(open_owner=open_to_lock_owner, new_lock_owner=True)
+    res = sess1.compound([op.putfh(fh),
+                          op.lock(WRITE_LT, False, 0, 1, locker)])
+    check(res)
+    old = res.resarray[-1].lock_stateid
+
+    # A second lock under that stateid advances it to seqid 2
+    locker = locker4(lock_owner=exist_lock_owner4(old, 0), new_lock_owner=False)
+    res = sess1.compound([op.putfh(fh),
+                          op.lock(WRITE_LT, False, 10, 1, locker)])
+    check(res)
+    current = res.resarray[-1].lock_stateid
+
+    res = sess1.compound([op.putfh(fh), op.locku(WRITE_LT, 0, old, 0, 1)])
+    check(res, NFS4ERR_OLD_STATEID, "LOCKU with old lock stateid")
+    # The lock stateid must have survived
+    res = sess1.compound([op.putfh(fh), op.locku(WRITE_LT, 0, current, 0, 1)])
+    check(res)
+
+    res = close_file(sess1, fh, stateid=open_stateid)
+    check(res)
-- 
2.55.0

