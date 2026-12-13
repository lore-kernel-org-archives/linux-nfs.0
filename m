Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198785;
	b=vFzUcck8ML4bbWLQHmdoq9N+kpzmN7M0a8IffVh1AjOhPioGWiMfo9GrJsa2BQ7qvYA3
	 A44qfrCHxvLRB8wtlHNNKNt9RbgkBpxu7ESwKKPhxYXBa4dk9QAVW+eK1t57v2Um6w3rc
	 f7HtngfptQ8mXiCUyl4Zz1vcn0SUH9CRNBDTjrAYL/Ut7dqHCO0FKjfmHYyoXJOxb+E20
	 IybI82Ls7GVWfXSnBj9rmoV2i9wQTfa4HrGB/nOzG+TuvYz2Yk2aHwgtLtMsLDxju9Me3
	 MLHrHRKR6iIip/iY50gJELKMTmoIMk1bdBYzqpdKs4LRvU/ikUDxhvTtHjv7eCWXp3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FKWCbzbUEQFFuCIyZaEnR13yftPhlsHdy/pThGSY3tM=;
	b=WOEGghBLBx+LMTSkWKJWYR+mp7HJiCcw44svX1xl09pWcYHdOWCJh+ReUuDRq357e9PH
	 ml/FQx75h8ZaZEUsSYtVu9D1TeGbCH1yc7Uhaeumq9TqxsyKZnxCOMBC6m1WDBQjWySFL
	 cb9bqUmJFgxA+2RKOewFFfP59XUFRDYmhSul9FmSfmojYTBPajP0Sx2+Zpmyh7ZOAJ2xx
	 PSvt2QCM4mgMzO7hcafJ7PsRRjfQAXIpkcQ2q2VP2TEDaOgya1nBvCKNcHlaTe8j6X2pu
	 sk1pVuk3BDSHGvqnRk00ybv8xv8TLzC81jSs6Osze+cYHut+4Ygnaz/rxa5IZg4iGWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=erSHlh9Z;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0934D606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 21:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0934D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=erSHlh9Z
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-13985f8229aso2787086c88.1
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 13:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198784; x=1797803584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FKWCbzbUEQFFuCIyZaEnR13yftPhlsHdy/pThGSY3tM=;
        b=erSHlh9Zcuu1i8zW1Cb9TUeSxeaqWUUt83F/Qhs9YKzqDLDLcU0QuMz2BkjOiy6qeI
         y5JfjM7sVrcen5OH1idPTr+jtXfOT8hkW75Ojp70eagtBi/xlYOmm3A+U9DrpcHQLpPM
         ZgGbkfyoC2cgGlWNfMbVYNR6iotqn2p06U1azJKWw8tBjZp99EorxzBa6mVdCe3k6Gy8
         CjxcNyfI3yKF70nrVO7NY+aPcJ6bWVNd8QmtqpZBdIbO3v1I27n5PLzBVPX3//AqfYvA
         d+e1b0z8041COs5Dyv40N7nlnJ5yJ5gVczMNrcvvmrEBAiFmcYVsH7eJekjEhGJrdRcm
         8zhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198784; x=1797803584;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FKWCbzbUEQFFuCIyZaEnR13yftPhlsHdy/pThGSY3tM=;
        b=PjrmjrTIyJDPGksaz/Vo1hs7ET6k5bXnY5hdPW1utKNbN1Mey0v/MWrrED400OXesI
         FBucxFPqou+6Xlk8hb8bPqMklF1nWbX0p9/rXQL0bhu6D8x+7PUPARJSKLC9prh7KpJB
         lhf02/NZBKZ54PUZMbf3SmEfAastaipmhmqYwLE7WQLx7SLzYFhj0z1dCuZegQjmrlIB
         BH5UAZR68GP+7oYWPssAb6gb6QMUXlrV/t8QKq9UzKslatRGwjxhPJMHNk+5DaGauKtb
         dYWfIgRTYTWolyWl2DWqOSnPNd7jsNfACPBYCYWIJQKlAvEVrovvu6/Cvg58pObec+mz
         XwtA==
X-Gm-Message-State: APuU4Z/jpQ7ahzwVipwoK3uNY31l8vTnFwy7pXFJX23xPWR1/3J61z3m
	+IX1mCd9bpo12ua/jDbL+kO7wO4ABY9jYHC79RsMtrI6gbFCWZbnslXl
X-Gm-Gg: AZFdTZda7TQ7P/aoBXXtZNr0tzhQPEPNrgJTyL2ivYVrj/m8JpawL3Dfw/yAnobAHSp
	0jjigVOUJDEEKflATpepNHkLUBXkkxc1LMrz/u3ZPKfc7FBFq7fks4LQR2RItAdEQTnfEsIJLvj
	brUbRl25jKc6wZaXNSdgNsvixASCKcwKJ85eFnSr9tGX5v0rbUTnOunXcC73g3D6RB6Zie6XQaI
	UdmF5gIEuy9aSL55fOSOT0MGGVtMb7un0cC88fMp9eHYU3ZRDs+mN+mg/cnpkFj3VLlVttGBgd+
	EXazLcJ36Qnlk5bsWDXa5L7rL+A8AQDw6yK0L9Uq4HtCbOGBKu/aubIbPF3u+cmJnFtag0KAGMo
	D5WCgMKTzoLAVWZCtpqjEbR2og5efrKBTaN+U4kkxQyCE5VRCqbeTYgHfjGQH4oq7T7Xjy+VdDk
	Qy59MRHFjVYapVxfQSVziOutN+GDd8JEuTfybIzFWkxYQqXHazGGC0XtawGGC+aShWyBd14SD9H
	FMmkQFgslA6A92As3eAjLn/tV72yeseqnf5j+jj182oP3NP8Rv7HPK063qOVHgcvhE+MfqROgUa
	DTD0BkXC8G1n2MWP9SMny3tjdSHPi/8Lttgafm7fGoq85SpfqT4UNcb0WCBVy5j9F611gnGtlxH
	7bbGHfZQZ79qPL4aHPc1bWgjnMEBSfw9YvX7RI3rbsSddJxWVsvh4VPK6JYJmNjAiovy1+og=
X-Received: by 2002:a05:701a:cc41:20b0:1b5:ff72:bf58 with SMTP id a92af1059eb24-1b621bdb00bmr3786324c88.28.1797198784065;
        Sun, 13 Dec 2026 13:53:04 -0800 (PST)
Received: from localhost.localdomain (2400-ec40-1112-5b00-744b-c6c7-7c9b-d0d0.ip6.pentanet.network. [2400:ec40:1112:5b00:744b:c6c7:7c9b:d0d0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b621faf433sm16978366c88.0.2026.12.13.13.53.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 13:53:03 -0800 (PST)
From: Evan Champion <evan.champion31@gmail.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org,
	Evan Champion <evan.champion31@gmail.com>
Subject: [PATCH 2/3] server41tests: fix the environment helpers for Python 3
Date: Mon, 14 Dec 2026 05:52:24 +0800
Message-ID: <20261213215225.4148-2-evan.champion31@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213215225.4148-1-evan.champion31@gmail.com>
References: <20261213215225.4148-1-evan.champion31@gmail.com>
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

Under Python 3 the helpers in environment.py fail. The sample attribute
values are str, but the XDR packer needs bytes for opaque and string fields,
so packing the nfsace4 and fs_locations4 samples raises TypeError.
open_arguments4() with no arguments does not pack because its fields are
None. makeStaleId and makeBadID add str to bytes when they build the forged
stateid, which also raises TypeError.

Use bytes for the sample values and forged stateids, and give
open_arguments4 empty lists. makeStaleId and makeBadID are synchronised with
the helpers in nfs4.0/servertests/environment.py.

Signed-off-by: Evan Champion <evan.champion31@gmail.com>
---
 nfs4.1/server41tests/environment.py | 32 +++++++++++++++--------------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/nfs4.1/server41tests/environment.py b/nfs4.1/server41tests/environment.py
index 4a9d23b..3b5320a 100644
--- a/nfs4.1/server41tests/environment.py
+++ b/nfs4.1/server41tests/environment.py
@@ -61,8 +61,8 @@ class Environment(testmod.Environment):
         AttrInfo('unique_handles', 'rm', False),
         AttrInfo('lease_time', 'rm', 0),
         AttrInfo('rdattr_error', 'rm', 0),
-        AttrInfo('filehandle', 'rm', 'nonsense'),
-        AttrInfo('acl', 'rw', [nfsace4(0,0,0,'EVERYONE@')]),
+        AttrInfo('filehandle', 'rm', b'nonsense'),
+        AttrInfo('acl', 'rw', [nfsace4(0,0,0,b'EVERYONE@')]),
         AttrInfo('aclsupport', 'r', 0),
         AttrInfo('archive', 'rw', False),
         AttrInfo('cansettime', 'r', False),
@@ -75,7 +75,7 @@ class Environment(testmod.Environment):
         AttrInfo('files_total', 'r', 0),
         # FRED - packer did not complain about missing [] about server
         AttrInfo('fs_locations', 'r',
-                 fs_locations4('root',[fs_location4(['server'],'path')])),
+                 fs_locations4([b'root'],[fs_location4([b'server'],[b'path'])])),
         AttrInfo('hidden', 'rw', False),
         AttrInfo('homogeneous', 'r', False),
         AttrInfo('maxfilesize', 'r', 0),
@@ -83,12 +83,12 @@ class Environment(testmod.Environment):
         AttrInfo('maxname', 'r', 0),
         AttrInfo('maxread', 'r', 0),
         AttrInfo('maxwrite', 'r', 0),
-        AttrInfo('mimetype', 'rw', 'nonsense'),
+        AttrInfo('mimetype', 'rw', b'nonsense'),
         AttrInfo('mode', 'rw', 0),
         AttrInfo('no_trunc', 'r', False),
         AttrInfo('numlinks', 'r', 0),
-        AttrInfo('owner', 'rw', 'nonsense'),
-        AttrInfo('owner_group', 'rw', 'nonsense'),
+        AttrInfo('owner', 'rw', b'nonsense'),
+        AttrInfo('owner_group', 'rw', b'nonsense'),
         AttrInfo('quota_avail_hard', 'r', 0),
         AttrInfo('quota_avail_soft', 'r', 0),
         AttrInfo('quota_used', 'r', 0),
@@ -110,7 +110,7 @@ class Environment(testmod.Environment):
         AttrInfo('xattr_support', 'r', False),
         AttrInfo('time_deleg_access', 'r', nfstime4(0, 0)),
         AttrInfo('time_deleg_modify', 'r', nfstime4(0, 0)),
-        AttrInfo('open_arguments', 'r', open_arguments4()),
+        AttrInfo('open_arguments', 'r', open_arguments4([], [], [], [], [])),
         ]
 
     home = property(lambda s: use_obj(s.opts.home))
@@ -414,14 +414,16 @@ def makeStaleId(stateid):
 
     NOTE this looks into server opaque data, thus is very specific
     to the CITI linux server.  All tests which use this function have
-    the flag 'staleid'
+    the flag 'staleid'. This is also valid for Ganesha (and probably
+    other server implementations, putting a 32 bit epoch into the
+    first 32 bits of the stateid is the easiest way to detect stale
+    stateid after reboot).
     """
-    boottime = stateid.other[0:4]
-    if ord(boottime[0]):
-        staletime = "\0" + boottime[1:4]
-    else:
-        staletime = "a" + boottime[1:4]
-    stale = stateid4(stateid.seqid , staletime+"\0\0\0\0\0\0\0\0")
+    # The first 4 bytes of the linux stateid correspond to a time.
+    # Choose a value older than any reasonable time, without
+    # risking the chance of conflict with the zero-stateid.
+    staletime = b"\0\0\0\1"
+    stale = stateid4(stateid.seqid , staletime+b"\0\0\0\0\0\0\0\0")
     return stale
 
 def makeBadID(stateid):
@@ -433,7 +435,7 @@ def makeBadID(stateid):
     """
 
     boottime = stateid.other[0:4]
-    bad = stateid4(stateid.seqid , boottime+"\0\0\0\0\0\0\0\0")
+    bad = stateid4(stateid.seqid , boottime+b"\07\07\07\07\07\07\07\07")
     return bad
 
 def compareTimes(time1, time2):
-- 
2.54.0 (Apple Git-157)

