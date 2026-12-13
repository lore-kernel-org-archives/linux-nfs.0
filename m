Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199716;
	b=SDVECo3HCbcFzty3FcExVk5q8JMQ44eFmhbY5LQRRY5mZ/qohzOVLEMjBUyp6aiwhAGC
	 7laDnutW2rxgXkEtQoUqrv1ciIK9YQeY3N2L/67br5HLz8gC9UEtOV7i0usQRBH2sKtqd
	 4yhMJ8ibgeOdyrejcksytXNl/MJReP9RcSKybqonGaOqqeFejGw6hicLJE3rvMaMnshTS
	 p0wnzmmf8kI5bRTbiGoITvpAir/8Dav95m/UBIPyZA1kTs/7VjR3a0oGCNfuGAtl2IMtz
	 sy+jyB+k2AJyERN3Afg7+vpmwCU6HH8M/Sm75EdEG71Matp2WdIUumh5X+xAIZhpe8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+2AlMpBeOy0tBG/KJKjN5Hmtt0xE9LEkmaLi8eFSC6w=;
	b=NqyGEMxoP4dqd/06u2MvN48lRk3eenJCR9hv34JOt5zCRk4gBpgbcfARBerB/WE9+9+T
	 CwWgzuwm7GzBr1zLT3KHgTfJdr1YVSNSlvSD2rjdJttF1/WdPRgSNNMQOqlwuGycXsKUc
	 /H6R4ovjBUCUJmEWXqOG49W3M5fVOUdhHUKc7qZvUWRCUA8nvcrYyqvLgUTWhbkY+lYv3
	 aN8wSLgptjbipzAZpv4PPmPfNnX9AP2hyFAg0pvTFy9df0Vz4DaxSlHLLPsAaqJc+PlCk
	 BF1nD2c6cPMWqJM55CriHgWLdHn+Bq1MS6A/ccrY2r3knnvyMTpeE/+B9UymcyXTWeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ce5Pt2og;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8312A606A32D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 22:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8312A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ce5Pt2og
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so1144551c88.1
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 14:08:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199716; x=1797804516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2AlMpBeOy0tBG/KJKjN5Hmtt0xE9LEkmaLi8eFSC6w=;
        b=Ce5Pt2ogbDDJEXHklBJ0qTfK4wt8hks3kQKyz6I8gqVPTqYonjxn0jSK73xTSPSOk/
         sAKPmgoV6lc209dOBWoDEKZJDgoriawjqFwltydk1++V+hEdU29wWlNlbqN4b1M+4OIv
         lsNfJ7Odol0mPIgU24JHEFIGNDtGiLxv1Fh0m4e99MbbpkhGr0GUgyn7wcaUJjSuQ0Ih
         VXAeupDjV75kBig4gr/Gi1MteEpolM7zT6NlXSuR4g7VdZcZLpiUJcK2VhfrNmjN80xt
         zTFbWiZf/e84tYlhzaBuOr6dtrPXo+ouwGkxG1jIETYmQDgB0iw/rKsOyDaWJK5z76qw
         8RMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199716; x=1797804516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+2AlMpBeOy0tBG/KJKjN5Hmtt0xE9LEkmaLi8eFSC6w=;
        b=Ihcnwj5zHsSg313E/Q808dQTk+7pW9IZxxKIMiN5TEwYW5KXIO619aYiAXy5WG5GWf
         S/tfPhMGbVOgyqEZjOIEhhKtcM4xmfcmDN/GAdxwZlFhzRWcDjwpAEeqecWjki0l53/U
         tXHz4i+cHRrcJ66FgHkoA1usjmn6Ft6PqW5NEQaxhV4RjwQcxdD/PDKoztuU5xLLlEix
         xeC7GkUG2Sbph88joOip48ico1DeXRo/PShRfonW+NtqhgqVplPjRZnQKd9EuvzcjhFh
         ryT+rdnvlzR/NDueHKcE0Cp5I25jJQE3lj7YNzjtW/pZvh8k82WQRBCf/g7f14mHT9xi
         MpCw==
X-Gm-Message-State: APuU4Z9HM0+ANfp2K/vh3mjhA7xWG/gDad0/x+PG2xTRuNhoGgoSchgu
	uy8kaiulDQsgX42shxjgurg6SDyqMpjHhFQzdWq9R5ktZffEQsBttsJn
X-Gm-Gg: AZFdTZeADS46cK96FM8gl+8ZiTSyMgeY2UZICw3loY20GF6+Tm0I3jz2tVcZvOlVbde
	cvtVRAcu/yIHMW94u06CQ7wF8WawxHHr2taO3TsBpe253onx0KmJAek5qZ48QjSS2O47xGALi+U
	47lfJDc/tYFmYXRoVEkjBIn+oXlslo2DxzO14X2JBe0LuBv8r1l1d5rsTz+ea21G44EP6Y7qnG1
	iYrZEG7jhCdhhj6VexV8qqlIirlWavbYkpnGvdT4prEeF/ROKRcba16BtcSkmX6LcfWS6HOunpB
	qt9G56ZtzHxY+pBPGUG09wWjd4CtJ487ixvO0JMKi8RVvnXbB2wcNuXoz5TEfJxJlNceGYfi1jq
	LzZDg53NJuvPHswbAfJy9nCxpA5999lkM6P4sHjac+9NXG3xeP8kexe/mAtVx1abVYxXrme4XpC
	pb8rIIi5y2rblxOHiEg+Izx7oPGffhJXXHXtKQTilbSeNIJUT+/5X6cDYSMkcrMjcH5DkP9farl
	mgSeBucS5AJVHB+CEilJ+7KrMTxE6plSn0Er5xMBHb7hi9UhBiolUhrUenAjwPusY2QcF2/7jct
	rMhXIOLwkGwT0PeoRIvnwV5yM/KAOdE4AUX8CBq8FPtDXly5KXzX2BEfFOuEgVEzCp0mmTTLScY
	VGHGw8x9XOYFLbfTNYC0s1opdUmDoK+TYouksMhEfp8TFDKHodE5r3ZkIrH5hiB2kbm4jZ9q5Jn
	/Tn/IZK/jnBfXAOQ==
X-Received: by 2002:a05:7022:5f1c:b0:1b6:2dc5:d351 with SMTP id a92af1059eb24-1b62dc5d6ffmr2001865c88.21.1797199715517;
        Sun, 13 Dec 2026 14:08:35 -0800 (PST)
Received: from localhost.localdomain (2400-ec40-1112-5b00-744b-c6c7-7c9b-d0d0.ip6.pentanet.network. [2400:ec40:1112:5b00:744b:c6c7:7c9b:d0d0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7755ce247sm1080397c88.12.2026.12.13.14.08.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 14:08:35 -0800 (PST)
From: Evan Champion <evan.champion31@gmail.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org,
	Evan Champion <evan.champion31@gmail.com>
Subject: [PATCH 11/12] server41tests: port st_spoof.py and the COMPOUND tests from the 4.0 suite
Date: Mon, 14 Dec 2026 06:07:36 +0800
Message-ID: <20261213220737.5175-12-evan.champion31@gmail.com>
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
 nfs4.1/server41tests/__init__.py    |  1 +
 nfs4.1/server41tests/st_compound.py | 52 ++++++++++++++++++++
 nfs4.1/server41tests/st_spoof.py    | 76 +++++++++++++++++++++++++++++
 3 files changed, 129 insertions(+)
 create mode 100644 nfs4.1/server41tests/st_spoof.py

diff --git a/nfs4.1/server41tests/__init__.py b/nfs4.1/server41tests/__init__.py
index 3c48484..f04cc3e 100644
--- a/nfs4.1/server41tests/__init__.py
+++ b/nfs4.1/server41tests/__init__.py
@@ -25,6 +25,7 @@ __all__ = ["st_exchange_id.py", # draft 21
            "st_locku.py",
            "st_lockt.py",
            "st_lock.py",
+           "st_spoof.py",
            "st_readlink.py",
            "st_remove.py",
            "st_link.py",
diff --git a/nfs4.1/server41tests/st_compound.py b/nfs4.1/server41tests/st_compound.py
index d6bc486..25acf5e 100644
--- a/nfs4.1/server41tests/st_compound.py
+++ b/nfs4.1/server41tests/st_compound.py
@@ -4,6 +4,8 @@ op = nfs_ops.NFS4ops()
 from .environment import check, fail, get_invalid_utf8strings
 from xdrdef.nfs4_type import *
 from rpc.rpc import RPCAcceptError, GARBAGE_ARGS, RPCTimeout
+from rpc.rpc import RPCError
+from .compat40 import ported40
 from nfs4lib import NFS4Error, hash_oids, encrypt_oids, FancyNFS4Packer
 
 def _simple_ops(t, env):
@@ -123,3 +125,53 @@ def testUndefined(t, env):
                 pass
             else:
                 t.fail('RPCError')
+
+# Tests ported from nfs4.0/servertests/st_compound.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+
+@ported40
+def testBadTags40(t, env):
+    """COMPOUND with invalid utf8 tags
+
+    FLAGS: compound utf8 ganesha ported40
+    CODE: COMP3-40
+    """
+    c = env.c1
+    for tag in get_invalid_utf8strings():
+        res = c.compound([op.putrootfh()], tag)
+        check(res, NFS4ERR_INVAL, "Compound with invalid utf8 tag %s" %
+              repr(tag))
+        if res.tag != tag:
+            t.fail("Returned tag %s does not equal sent tag %s" %
+                   (repr(res.tag), repr(tag)))
+
+@ported40
+def testLongCompound(t, env):
+    """COMPOUND with very long argarray
+
+    FLAGS: compound all ported40
+    CODE: COMP6
+    """
+    c = env.c1
+    baseops = [op.putrootfh(), op.getfh(), c.getattr([FATTR4_SIZE])]
+    step = 50
+    count = 0
+    try:
+        while 1:
+            count += step
+            res = c.compound(baseops * count)
+            # NFSv4.1 has no NFS4ERR_RESOURCE.  A COMPOUND beyond the
+            # session's limits gets NFS4ERR_TOO_MANY_OPS, NFS4ERR_REQ_TOO_BIG
+            # or NFS4ERR_REP_TOO_BIG (RFC 8881 sections 2.10.6.4, 15.1.3.11
+            # and 16.2.3 Table 15).
+            check(res, [NFS4_OK] + _TOO_BIG,
+                      "COMPOUND with len=%i argarry" % (3*count))
+            if res.status in _TOO_BIG:
+                return
+    except RPCError as e:
+        t.fail("COMPOUND with len=%i argarry got %s, "
+               "expected NFS4ERR_TOO_MANY_OPS, NFS4ERR_REQ_TOO_BIG or "
+               "NFS4ERR_REP_TOO_BIG" % (3*count, e))
+
+_TOO_BIG = [NFS4ERR_TOO_MANY_OPS, NFS4ERR_REQ_TOO_BIG, NFS4ERR_REP_TOO_BIG]
diff --git a/nfs4.1/server41tests/st_spoof.py b/nfs4.1/server41tests/st_spoof.py
new file mode 100644
index 0000000..01a2aac
--- /dev/null
+++ b/nfs4.1/server41tests/st_spoof.py
@@ -0,0 +1,76 @@
+# Tests ported from nfs4.0/servertests/st_spoof.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from .environment import check
+from .compat40 import ported40
+
+@ported40
+def testSpoofUser(t, env):
+    """SPOOF test, try to spoof user
+    Use options --usefile, --uid, and --gid
+    Indicated file will be read and over-written.
+
+    FLAGS: spoof ported40
+    CODE: SPOOF1
+    """
+
+    c = env.c1
+    path = env.opts.usefile
+    c.init_connection()
+    fh, stateid = c.open_confirm(t.word(), path, access=OPEN4_SHARE_ACCESS_READ)
+    res = c.read_file(fh, 5, 1000, stateid)
+    check(res, msg="Reading file /%s" % '/'.join(path))
+    res = c.close_file(t.word(), fh, stateid)
+    check(res, msg="CLOSE a non-create open")
+    fh, stateid = c.open_confirm(t.word(), path, access=OPEN4_SHARE_ACCESS_WRITE)
+    res = c.write_file(fh, b"random text to write", 50, stateid, FILE_SYNC4)
+    check(res, msg="WRITE with openstateid and FILE_SYNC4")
+    res = c.close_file(t.word(), fh, stateid)
+    check(res, msg="CLOSE a non-create open")
+
+
+@ported40
+def testSpoofFhRead(t, env):
+    r"""SPOOF test, try to spoof fh
+    Use option --usefh="\xhh\xhh\xhh...", where hh is a pair of hex digits.
+
+    FLAGS: spoof ported40
+    CODE: SPOOF2
+    """
+    c = env.c1
+    c.init_connection()
+    if env.opts.usefh is None:
+        t.fail_support("--usefh not set")
+    path = _convert(env.opts.usefh)
+    res = c.read_file(path) # Uses 0 stateid
+    check(res, msg="Reading fh %r" % path)
+
+@ported40
+def testSpoofFhWrite(t, env):
+    """SPOOF test, try to spoof fh
+
+    FLAGS: spoof ported40
+    CODE: SPOOF3
+    """
+    c = env.c1
+    c.init_connection()
+    if env.opts.usefh is None:
+        t.fail_support("--usefh not set")
+    path = _convert(env.opts.usefh)
+    res = c.write_file(path, b"random text to write", 50)
+    check(res)
+
+def _convert(str):
+    out = b""
+    i = 0
+
+    while i < len(str):
+        if str[i] == '\\':
+            c = bytes([int(str[i+2:i+4], 16)])
+            i += 4
+        else:
+            c = str[i].encode()
+            i += 1
+        out += c
+    return out
-- 
2.54.0 (Apple Git-157)

