Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199720;
	b=Q8ocMW51eAddG9jDH1JEwR14GtDYSby/OFYJtGiDBzbDdiRlumY6zhVJky9kFXfbiLu1
	 VsCctCAIHiWgBUYYg/tPXMDqrSI0JTC+aLDgFmn6Hy9lmeB8FNqPpOTXgqknLRNk/6W2x
	 JiFhwLavKfT0YQhuE04a3HXZ4YaeN4gDxk3xRWME5UCflSgJpwBN7PpdgDVmnAz6qw4Yc
	 sBsc5h4L8LS0kmE8bZSVxw/ru4kRCqn/BoxkIu2HNfew4CzqTDX2C7Uer/gIq+npWsmna
	 369VllE4k7BW5vrq/dMWbcAib3JD87WOFFrn0NKA2+MFNWH4HImUbzMEYJTgZ/gsR7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0+qzlQ/FkoXhjb+mk38SfNqhb0o2dEsN0n57yFuepLM=;
	b=4z25ou5X4Lej+ssKdefMO5Gi+TD9iRfRDob0huMLvh12NVzUqDjr/2uCWF/JUrpAT/EP
	 hD0SIFF0yfw6rh/eAE+GoQFGc0HtCVHPNgu71nR6VIYzCb5pOJC4alPZNyeRS/jNfnsII
	 74p1iXnGH1HTDWMPOovYBH1MPZfiEbTxbLFllyUhH2HeQ26sssNkxQW/TLaL3z+HK4SjV
	 IzqcLvtkZZKT+N+FsrOLptZQ8GHi0CKySAWAcQu8+c1QsxfgNI959tn+6RnbqUVKlvm8O
	 1/OuhRnl8BWEibf/A3TKCLpMctegE6h1VYpSuHk7oSVfc/DBxC4493aVV9/rac5l7Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4dqJ6uA;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A061C606A33E
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 22:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A061C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4dqJ6uA
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-19305bcb6d5so454898c88.0
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 14:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199719; x=1797804519; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0+qzlQ/FkoXhjb+mk38SfNqhb0o2dEsN0n57yFuepLM=;
        b=s4dqJ6uAcs/n9u2Ov6FG5WV0ObfoCwr67dZgdDzmds4wzHBTH7wza/IXYJuSrbAYwS
         9gQg8EPMGar+duGIfgg1gp/uQPH0HdGXvAaLpEb01rqTnRWcLA+Gny9Vezty5/btXibC
         yFOxL9EcT4/4Kx+Zf6lTNhdUHzt4X7Ur2XOwmBMBQLOXxxzwllI27mRLXDANqeZqvuyO
         VYyrlFy+lUbn5uNTdoQ2DqAZFB9dCvnjw5pMabGYyFiqcPgjiaYMqlj01NUtXyeA7r+f
         5WTHFBJ1AGl+iVlJ31cpcMYn6onubf8xQAHidJ4D7hZdizOOa8nxZfyVSfF+FvY3VzNr
         fiTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199719; x=1797804519;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0+qzlQ/FkoXhjb+mk38SfNqhb0o2dEsN0n57yFuepLM=;
        b=oss5mTNRKdzrn3rU0PV4tdKY8XG8RfAGgp0a+GWKwzH/zH9ka4LeD8I3Wso5X84iIP
         gyHEBukYsXVhNd7+2RrHK0uMUqUuq3zjsR2yrGnmhZIH4SpP3KpOicceFnt30agF4l7J
         6bS2r8Kc7YCIwFl7/oXpz29WUq7WoMHWyP1rwxG/yLYJvHx7zvVjJhQCv93AKm3YZFm9
         7vK511MUWdxa4dAlShahrkXKcpLCq6nB16v7jgQqCHn7V0OVlUektHo9ysBoAADCSiFO
         DqIds5rxKFvTz7CFJzRF0/S3b6ZPIyKiRVOP+MXX+SEGozWckMulGktvB83flxjdWxOj
         s8Qw==
X-Gm-Message-State: APuU4Z8PuYuY6Div47gnlSIWW9NV12zLQa9o47Vkod7Fw4t8v25yK1vD
	ak15Bz+nMsm8oaHmTvGfdisC+NpUS2ZMGmBwPOOLVmawEvIWtG/0fLlb
X-Gm-Gg: AZFdTZfQbPVWhJJCQWmh1Q4coFJWQyaQQ8vD9nVpLQI+cAwYnHUXbuFVHWCBPtKVfgI
	NTO2Y2j4d9c8ilnEpnWCPJHsarmtqkQZF4gxiMXwI4UROQNcbl1PgqMBYo2Fo0yA3PUQH1adDss
	dxBpo257B/8vlWsneK9xXatm1zGw/5t0z7dDWCcPkRLMBxy3Cpi9av2aZ0HLJde7K/iF0ct0GxW
	PGxb+/wRZ+ACmYts53tKpZUQfgJy6baFkiNWe9bz4VoaJV6r4vTqDbloIY1n+i3+ihCwtWoi3XY
	KweFy5a+yl9ooxMdi2Jrq9/HpSwJTTggJ3MWNTHL5+jvIGuXR95bY/Nf8QS8ubwH/JQlnYEAWaL
	vCwWQ4RFF+IctuEKSH4nj4nm7JNMSVaq0S0wWqOWKRlMb+XZeMgOt378Y4QgaI0S3dvkO9fg5m9
	6bxcq9yjtwFOtlLcd6lCxvHEFDXxOqvokcJ6rPIvXvZjyGSbLp0ScQUnFjSOHLpL3cTxJ3y0FWu
	8FyodUfhnlhsRwKdSKdbmvguzlu7+N0v0r973gEiMHces3+3jgSDB9GC1nVQUu208ygLqRDNboD
	PmjjHsF8pf5GbE/WX/adm+pJjS1jqw6bF86gPxLyd0uwkkxbCSkWg9fH+QokgOGUaQf4Hg9aRZc
	Ur3v2GzJ+Gr4X+PZrJTiVHhIfQP715h5fU9WyiNM9nUeoZ36OEsP1zF4JaxTQ0bYoqX98YJYZi/
	F98BtRjdOfTPj3VA==
X-Received: by 2002:a05:7022:283:10b0:1b2:4c54:d976 with SMTP id a92af1059eb24-1b621bc9943mr3925168c88.31.1797199718780;
        Sun, 13 Dec 2026 14:08:38 -0800 (PST)
Received: from localhost.localdomain (2400-ec40-1112-5b00-744b-c6c7-7c9b-d0d0.ip6.pentanet.network. [2400:ec40:1112:5b00:744b:c6c7:7c9b:d0d0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7755ce247sm1080397c88.12.2026.12.13.14.08.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 14:08:38 -0800 (PST)
From: Evan Champion <evan.champion31@gmail.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org,
	Evan Champion <evan.champion31@gmail.com>
Subject: [PATCH 12/12] server41tests: port the missing SECINFO tests from the 4.0 suite
Date: Mon, 14 Dec 2026 06:07:37 +0800
Message-ID: <20261213220737.5175-13-evan.champion31@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213220737.5175-1-evan.champion31@gmail.com>
References: <20261213220737.5175-1-evan.champion31@gmail.com>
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

Signed-off-by: Evan Champion <evan.champion31@gmail.com>
---
 nfs4.1/server41tests/st_secinfo.py | 134 +++++++++++++++++++++++++++++
 1 file changed, 134 insertions(+)

diff --git a/nfs4.1/server41tests/st_secinfo.py b/nfs4.1/server41tests/st_secinfo.py
index fbe6656..93221ab 100644
--- a/nfs4.1/server41tests/st_secinfo.py
+++ b/nfs4.1/server41tests/st_secinfo.py
@@ -1,6 +1,8 @@
 from .st_create_session import create_session
 from xdrdef.nfs4_const import *
 from .environment import check, fail, use_obj, bad_sessionid, create_file
+from .environment import get_invalid_utf8strings
+from .compat40 import ported40
 from xdrdef.nfs4_type import channel_attrs4
 import nfs_ops
 op = nfs_ops.NFS4ops()
@@ -66,3 +68,135 @@ def testSupported2(t, env):
     # Cleanup
     res = sess.compound([op.putfh(fh), op.close(0, stateid)])
     check(res)
+
+# Tests ported from nfs4.0/servertests/st_secinfo.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+
+@ported40
+def testValid(t, env):
+    """SECINFO on existing file
+
+    FLAGS: secinfo all ported40
+    XDEPEND:
+    CODE: SEC1-40
+    """
+    c = env.c1
+    dir = env.opts.usefile[:-1]
+    filename = env.opts.usefile[-1]
+    ops = c.use_obj(dir)
+    ops += [op.secinfo(filename)]
+    res = c.compound(ops)
+    check(res)
+    # Make sure at least one security mechanisms is returned.
+    # RFC 8881 section 18.29.3 does not say the list cannot be empty.
+    # pynfs takes the strictest reading.
+    if len(res.resarray[-1].switch.switch) == 0:
+        t.fail("SECINFO returned empty mechanism list")
+
+@ported40
+def testNotDir(t, env):
+    """SECINFO with cfh not a directory should return NFS4ERR_NOTDIR
+
+    FLAGS: secinfo all ported40
+    XDEPEND: SEC1-40
+    CODE: SEC2-40
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.usefile)
+    ops += [op.secinfo(b'foo')]
+    res = c.compound(ops)
+    check(res, NFS4ERR_NOTDIR, "SECINFO with cfh a file")
+
+@ported40
+def testVaporFile(t, env):
+    """SECINFO on non-existing object should return NFS4ERR_NOENT
+
+    FLAGS: secinfo all ported40
+    XDEPEND: SEC1-40
+    CODE: SEC3
+    """
+    c = env.c1
+    newdir = c.homedir + [t.word()]
+    res = c.create_obj(newdir)
+    check(res)
+    ops = c.use_obj(newdir)
+    ops += [op.secinfo(b'vapor')]
+    res = c.compound(ops)
+    check(res, NFS4ERR_NOENT, "SECINFO on nonexistant file %s/vapor" % t.word())
+
+@ported40
+def testNoFh(t, env):
+    """SECINFO should fail with NFS4ERR_NOFILEHANDLE if no cfh
+
+    FLAGS: secinfo all ported40
+    XDEPEND: SEC1-40
+    CODE: SEC4
+    """
+    c = env.c1
+    ops = [op.secinfo(b'vapor')]
+    res = c.compound(ops)
+    check(res, NFS4ERR_NOFILEHANDLE, "SECINFO with no <cfh>")
+
+@ported40
+def testZeroLenName(t, env):
+    """SECINFO with zero length name should return NFS4ERR_INVAL
+
+    FLAGS: secinfo all ported40
+    XDEPEND: SEC1-40
+    CODE: SEC5
+    """
+    c = env.c1
+    newdir = c.homedir + [t.word()]
+    res = c.create_obj(newdir)
+    check(res)
+    ops = c.use_obj(newdir)
+    ops += [op.secinfo(b'')]
+    res = c.compound(ops)
+    check(res, NFS4ERR_INVAL, "SECINFO with zero-length name")
+
+@ported40
+def testInvalidUtf8(t, env):
+    """SECINFO with bad UTF-8 name strings should return NFS4ERR_INVAL
+
+    FLAGS: secinfo utf8 ganesha ported40
+    XDEPEND: SEC1-40
+    CODE: SEC6
+    """
+    c = env.c1
+    newdir = c.homedir + [t.word()]
+    res = c.create_obj(newdir)
+    check(res)
+    baseops = c.use_obj(newdir)
+    for name in get_invalid_utf8strings():
+        res = c.compound(baseops + [op.secinfo(name)])
+        check(res, NFS4ERR_INVAL, "SECINFO of non-existant file with invalid "
+                                  "utf8 name %s" % repr(name))
+
+@ported40
+def testRPCSEC_GSS(t, env):
+    """SECINFO must return at least RPCSEC_GSS
+
+    per section 2.2.1.1 of RFC 8881
+
+    FLAGS: secinfo gss ported40
+    XDEPEND: SEC1-40
+    CODE: SEC7
+    """
+    c = env.c1
+    dir = env.opts.usefile[:-1]
+    filename = env.opts.usefile[-1]
+    ops = c.use_obj(dir)
+    ops += [op.secinfo(filename)]
+    res = c.compound(ops)
+    check(res)
+    # Make sure at least one security mechanisms is RPCSEC_GSS.
+    # RFC 8881 section 2.2.1.1 says a server MUST implement RPCSEC_GSS,
+    # but does not say SECINFO must list it.  pynfs takes the strictest
+    # reading.
+    # XXX Check contents of triples more carefully
+    mech_list = res.resarray[-1].switch.switch
+    for triple in mech_list:
+        if triple.flavor == 6: # RPCSEC_GSS
+            return
+    t.fail("SECINFO returned mechanism list without RPCSEC_GSS")
-- 
2.54.0 (Apple Git-157)

