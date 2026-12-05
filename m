Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796429130;
	b=NqZIHKfLcu9bhHkDBcpKOV8qOApNC31BqHwMYI9rgrKW/x41XHbCgs2IFAEOpOiw9xP7
	 lr/VLbAcbeosv5pDj/C1gTgjbsLa6FBoyVA2NGzZpsSxJJzHhDJkxjG7z8f+6+enSTJXl
	 uxm/4pwLQmkTEZakyOzGq+uH3DA5sh0H9DDcVOFMCsSGQbG+vBtRhsvuamqvNW5HtLSh8
	 GG1v1LN4WkVAWg0WSJRdwkJq56KRruJUKhOv1kpdX4mqqeHCtdeVc9IOErjjGM/0uxT+I
	 I7ZAkuzD2pzjeP/ClKyYwTwPgJcO2CXqscdrhutX31BhR+bJcEEVCNhFLaHTRtYcmHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796429130;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rnz0GecVvzde5Jvr0vaSbNCyUYRtwLji6E3t3NzLlV8=;
	b=OAgAlrErmBXr1G4kR0vrvg91v01ZK3CjVTwkSaRzdmdk/WA9i2N2phmlMYtHOOmFzbac
	 /O9SwKu4TpdPkoePKgqJaompiLhn17ulB0hGoueV4IBFvLZrIiTqoQZquO2ymuYH1QeWH
	 NZrirwSyn6i3uiqyZ3vNRpOow8J1OY8gnrMnlLe4SfyqOmd+NI+zcNXOBBQgCzZXy4L8T
	 BNrglCC9sw2ZMnHtC3ZH19qlOawUcIKlFbRxS8N6TE+awfXZsaI6rXnTlXsp2BlLphBCV
	 yMdEFxXSDkUYond84iLuF3o0YZrlqtt0x/Ttw4qh4nAvHc8Tsp6LV/2ozuo57Po3lAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvuhBXiH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453F9606A322
	for <linux-nfs@vger.kernel.org>; Sat,  5 Dec 2026 00:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvuhBXiH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796429129;
	b=Sl47B8AOBCTC5zDMttbNYLWN1C8BwV5LABB0479wKqHwxEyOq8ud8fnvrTEz2X/WrWp9
	 LEn04sxSZ3pO6spaPE3JVGSvQIElZibmeoN8DH6wxP699NAEGHMG+pn43zzQIyUc+Hh6n
	 syV67rnFXUpfW3D/Tfzab5lqm/sqlSRzYmqqbL9OUw9xQ10WIN4bUApgwPNpcIDolScjB
	 /4Z7btRBt62npHoyPjENgBKa/80pXGmMfswMxqI/NsB6BOTiXDpfTcwB3vLnyC9Q/oAJ1
	 icWzIJzSIPHxgqa6uxFWeP7mLX5OXpqSRtlO7c1fX1ao405tsC0G4bpLsziCaJoIvNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796429129;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rnz0GecVvzde5Jvr0vaSbNCyUYRtwLji6E3t3NzLlV8=;
	b=rA80efkcJXPGuu6QxN3hXsijSh76q5jlQOShFgg1UuhDIje2AD/BRVvy5z/lWh6VXrtp
	 fB0cA+MBnS/LEh7ZOx1vbxslyKMXRzX4Rt0+zAecwFRCnPuqoSy51QKKYbF0/ZU2VYP7k
	 HUvaJ2EipLq5ZcriWIpGNNmaUOb2TgUi6laSYzflpGAVpHgdnP2+f1qX/Dh7IFfTepJNw
	 5QfjS0ic1T4fr1344kyLS5C7rY3TxnKBUWNTyN0kS3KDLKgKmqMgJOZ6QfvslqywwGxUy
	 Zk+1V5hCKuJiKTb3RF13UTAmEJ0gwlAdw8rLWw5WDf1+i8j8w8oz+nAactE/LwckpXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 51B771F00936;
	Sat,  5 Dec 2026 00:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796429129;
	bh=rnz0GecVvzde5Jvr0vaSbNCyUYRtwLji6E3t3NzLlV8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=BvuhBXiHoTVVFG4g5Ulma+rKoXPhmcIiQYcGjWi6dB6xOsqW8QIMAW+7x3lJjVcs5
	 GMxytnYtf9ddVJnyYqZwQ1sV8sKjfHIGDuTl7lZQ6KWFMFfo33fIMBsWTOY3mlzUhr
	 iyeNREQz2IyeKcXqveMS/HoOFeWembcFIY9G8cvb+ZH0HY7xr/wIMNMiTUmOCYibWO
	 PewKVi7fPFm67zbYdEAaeNMZk7sCJokSObRTP6me9PpDSqnBfylRTnOYBNDknPlFLw
	 1W9MnNZWcjD3EQMY4aKVwFFaCZR6/g8R/+fR15Lz9rIuE/imO4E52DkKP3+D1U2696
	 hI56uBFIhEAGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C684C500D4;
	Sat,  5 Dec 2026 00:05:28 +0000 (UTC)
From: Sarah Martin via B4 Relay <devnull+sarah.martin.hammerspace.com@kernel.org>
Date: Fri, 04 Dec 2026 16:05:28 -0800
Subject: [PATCH] FFLOOS: expect NFS4_OK for a LAYOUTRETURN within
 VALID_SEQID_RANGE
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-ffloos-valid-seqid-range-v1-1-9fac972b3f8b@hammerspace.com>
X-B4-Tracking: v=1; b=H4sIAEdVE2sC/yWM2wrCMBBEf6Xss8G2EBF/RXzIZdOu1ER32yKU/
 rub+jJwhjOzgSATCtyaDRhXEipZoTs1EEaXBzQUlaFv+0unYVKaShGzuomiEfxo8uG10drQ2ZS
 u0YHO34yJvsf1/fFnWfwTw1z/quGdoPG6DmOtCtNA+fxyMiPDvv8ArPQ7Q5wAAAA=
X-Change-ID: 20261202-ffloos-valid-seqid-range-0d55c15ff8da
To: jlayton@kernel.org, calum.mackay@cdmnet.org, cel@kernel.org
Cc: linux-nfs@vger.kernel.org, Sarah Martin <sarah.martin@hammerspace.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796429128; l=2907;
 i=sarah.martin@hammerspace.com; s=20261202; h=from:subject:message-id;
 bh=7M9+8hHQHAPurn7GIyE2VcqrAfFv+iTWRkyLZwmeo8I=;
 b=9L+gc1e1m9m8i9u7cVc8XkZFwZ3QySN2QqIkvYNjupng8oJoPgF7aK5RL2aJ4zde1ernNZkOj
 keOrtRia9pfBHELM3ymSDQZMVdgC8PA2cbQT8N+kzq9VSEmydEXZqRW
X-Developer-Key: i=sarah.martin@hammerspace.com; a=ed25519;
 pk=V3QbI7NvfMD8qgjho19qscB/3wpW+8BlAQk3hyLsXVU=
X-Endpoint-Received: by B4 Relay for sarah.martin@hammerspace.com/20261202
 with auth_id=1724
X-Original-From: Sarah Martin <sarah.martin@hammerspace.com>
Reply-To: sarah.martin@hammerspace.com
Content-Transfer-Encoding: 7bit

From: Sarah Martin <sarah.martin@hammerspace.com>

testFlexLayoutOldSeqid sends a LAYOUTRETURN with seqid 1 when the
server's current seqid is 3, and requires NFS4ERR_OLD_STATEID.

RFC 8881 section 12.5.5.2.1.1 says:

  "It is permissible for the client to send multiple parallel LAYOUTGET
  operations for the same file or multiple parallel LAYOUTRETURN
  operations for the same file or a mix of both."

Section 12.5.5.2.1.4 says what that means for the seqid:

  "If the client is sending multiple layout operations to the server in
  parallel, by definition, the "seqid" value in the supplied stateid
  will not be the current "seqid" as held by the server.  The range of
  parallelism spans from the highest or current "seqid" to a "seqid"
  value in the past."

It defines VALID_SEQID_RANGE = SERVER_CURRENT_SEQID - PAST_SEQID, where
PAST_SEQID is the lowest acceptable seqid, and requires a minimum range
of the sum of (ca_maxoperations - 1) over the client's sessions. The
test's create_file COMPOUND has at least 4 operations, so the range is
at least 3 and seqid 1 is inside it. The range check does not
distinguish LAYOUTGET from LAYOUTRETURN, and the test already expects
NFS4_OK for a LAYOUTGET with seqid 1.

Section 18.44.3 describes one case for an error inside the range:

  "NFS4ERR_OLD_STATEID can be returned if the client is using an old
  seqid, and the server knows the client should not be using the old
  seqid."

Its example is a slot being reused with an old seqid, which is how this
test sends its requests. But the error is optional ("can"), and applies
only if "the server knows". The seqid alone does not tell the server
whether the client is stale or sending in parallel. It would have to
track the layout seqid returned on each slot, which the RFC does not
require. The default is the range check, which gives NFS4_OK.

Signed-off-by: Sarah Martin <sarah.martin@hammerspace.com>
---
 nfs4.1/server41tests/st_flex.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nfs4.1/server41tests/st_flex.py b/nfs4.1/server41tests/st_flex.py
index 766b213..4f13066 100644
--- a/nfs4.1/server41tests/st_flex.py
+++ b/nfs4.1/server41tests/st_flex.py
@@ -158,7 +158,7 @@ def testFlexLayoutOldSeqid(t, env):
                                          layoutreturn_file4(0, NFS4_MAXFILELEN,
                                                             lo_stateid, empty_p.get_buffer())))]
     res = sess.compound(ops)
-    check(res, NFS4ERR_OLD_STATEID, "LAYOUTRETURN with an old stateid")
+    check(res, NFS4_OK, "LAYOUTRETURN with an old seqid within VALID_SEQID_RANGE")
 
     ops = [op.putfh(fh),
            op.layoutreturn(False, LAYOUT4_FLEX_FILES, LAYOUTIOMODE4_ANY,

---
base-commit: e315fb80532a0d304d5abc8b5cd2801c00a4fe4e
change-id: 20261202-ffloos-valid-seqid-range-0d55c15ff8da

Best regards,
--  
Sarah Martin <sarah.martin@hammerspace.com>


