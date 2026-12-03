Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310958;
	b=xmYoiIW9ZpDjTN0aMffxsXdkexyfFy+Jai42cJZhW9v02LTg+223jqVyg4e0FkaVGYIP
	 REqCMIf6u1s4HE/WyW32xj17HaWdk5pu3rP98ngBMWNeC49+SIxXRG0Lue/TQO1kJ9ZR5
	 eaeEsC0qf/NKZgHDHvKAr8fYNlDa6TX1t6S2s9NHT3yJ/8fSkszNlsDzUFu5I3e+umo8+
	 8YMoeQkl83xgCzvsbX2Ltr80OLK7j+/I/A9zjmJx0Dk2ao4Cp5/yLrB5gDrdaL9IUAq46
	 9vxz5Sst2Ia53kiDEADAPuqyAgsdeypvoxUNoMfkOXtCeOdOVRWIprHfxXwM1twf++g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310958;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vlV5X3KZuVk11cbjN8hn5GF3WxiLhIgSDuxl4mY6T2I=;
	b=LiH1AkRKa8nsIOsaI/X7DIFejVYcCY6dO5pkPAs36NxVNqwp2b4CaNs2HbIhH1erB6xr
	 HkIxwmAXomvDQjUp9NOnuhJusJP5XTR7hDA8vvGbVNU39d01DPiMh9d86pjDj4RN6gdhN
	 kGur5HPWJi9O+SPNFdN+1V2nHK4+Jw7w1DpluW6oM/5HYo3vchz74feIyVGe5I40HImiW
	 xZfXrOjaOrhTv+3kE2uC1gk1snkk0X4zgGOP2EMvX2crTYK5ekb7ZOwRPOAb6ZgDrI4Mw
	 y2GNqb2DF/jDff4Fji6ONYUouf5Hpzx6gRRLARBZrxKC8lHAxozB6BfQasp1WacWiuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oe8YkS7g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E54606A690
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 15:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oe8YkS7g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC29D1F0089B;
	Thu,  3 Dec 2026 15:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310958;
	bh=vlV5X3KZuVk11cbjN8hn5GF3WxiLhIgSDuxl4mY6T2I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oe8YkS7gUbP4k2dulvgk46wB2CIf6QAfrZNXqQhyPsE9Cf3dHED8DO8TC4KNCWGTN
	 zSUMq43TkD9e7cNGaLMvvZEhs1C6GZoMVj3kmRRGyXhTksTc1kZIzsC8KzIcsGEx1J
	 m+R3Vf2lJbN67Eyksli+2udgy6Ec/w2/4F15VLfHhM0yaK3JT/MEmxlPgGRWuvgvTZ
	 P1Kqf/OQHJKD9xAMLI1Z6CS4xCyH59JPsi5mq0Xr1CfPwJd2tuK/TWP8HQPPzNR7IU
	 n+iyjsKEQtdqueOyX/LTHwgE5ieBo3asOsBX8UVX6q1ICGDjmAmiXtvRDBgsvSg0++
	 RM4zzZ923AQtA==
From: Jeff Layton <jlayton@kernel.org>
Date: Thu, 03 Dec 2026 10:15:44 -0500
Subject: [PATCH 1/2] nfs4.1: Fix byte-range lock conflicts and LOCKU in the
 server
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-cb_notify_lock-v1-1-9f18fbacc50f@kernel.org>
References: <20261203-cb_notify_lock-v1-0-9f18fbacc50f@kernel.org>
In-Reply-To: <20261203-cb_notify_lock-v1-0-9f18fbacc50f@kernel.org>
To: Chuck Lever <cel@kernel.org>, Calum Mackay <calum.mackay@oracle.com>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2206; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=xyirWkEXmtYNqOmnPDYOrRmmFDWqafKO+Preq1V9Ye0=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrEYesanBLFvv0uErK2zF8wR5ssxgaIXgbcILxF
 M7RW4WCYn+JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxGHrAAKCRAADmhBGVaC
 FRxkD/4rjRu0DbGukf7E0DGmSz2iqRdArA6xT2tPpFek1nSnmuL2KI9m8qLVrgerTy7qouU7lAH
 g+U9WdUov566T50RDrRPWPaZz0t2fB8M5RpS4sCxRnz5PUwHIw1cCiOCBppciA6VFL54s1Gftg+
 KPAc2PB9VR1xXOGt/DsONm+mORsJ+BIwuQIrnWiKczXy1NCAsjrRQRNMLTsAexmIQIg61QydGHe
 ftOqXPITbob0pJZGsX29FaiIqSTOMKBMb8GnOZr3g9N7ReH4tk4oLXzFYN6DBIsQQWJAnfkRrmc
 TZ7+agc94LrL3IY6dqprT3iHI17YzgTxIrJJHQYyrWgb+HgAcenA8cvxHTtzco8G5uSTgy34EP7
 td9uPAzhZPCWil7yL38sP++98PaBVQ0SsjTrzT5QRQ511hoyGHKk0wNDcAz0V/nF/fVA1MO3mJ6
 q+cn2dQimiZnIlksP5voSOm6PTLJx9RhNDUb+tnD7nP5LPjW+63yJU6Ii2dfelH8F6NZXksqyrJ
 TGRUobt0KBSO6bNnyl4ZGjr5edcWXXjbIc8HltWIcdAequUwRpcQaMCD5fNKRr2b+B8o3X/eJT3
 9nkb0cMHi53OP/3h0M0l5LbLJ9IHvI8ZK1AVc4tAHroXb7tTt6MP+/pUKVxG2CCrRS0+hCAWcv9
 eFLZwTiLGd8GQcg==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Byte-range locking between clients does not work in the server.
find_conflicts() skips a lock as the requester's own when any field of
its (client, open owner, lock owner) key matches the template, rather
than every field. Two clients that use the same open-owner name never
conflict.

ByteLock defines only __cmp__, which Python 3 ignores. As a result,
list.remove() in remove_lock() never finds the lock, and every LOCKU
fails with NFS4ERR_LOCK_RANGE.

Require every non-wildcard key field to match in find_conflicts(), and
replace __cmp__ with an __eq__ that compares the lock range. COUR1 now
passes. COUR2 depends on the first client's lease expiring, which the
server does not implement. After this change, COUR2 fails with
NFS4ERR_DENIED on the second client's LOCK rather than at LOCKU.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 nfs4.1/nfs4state.py | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/nfs4.1/nfs4state.py b/nfs4.1/nfs4state.py
index c34fb2931a55..4bd208007418 100644
--- a/nfs4.1/nfs4state.py
+++ b/nfs4.1/nfs4state.py
@@ -106,12 +106,8 @@ class ByteLock(object):
         str = ("WRITE" if self.iswrite else "READ")
         return "%sLOCK: %i to %i" % (str, self.start, self.end)
 
-    def __cmp__(self, other):
-        out = cmp(self.start, other.start)
-        if out == 0:
-            return cmp(self.end, other.end)
-        else:
-            return out
+    def __eq__(self, other):
+        return (self.start, self.end) == (other.start, other.end)
 
     def overlaps(self, start, end, exact=False):
         """Returns True if given range overlaps that of lock.
@@ -417,9 +413,9 @@ class ByteState(FileStateTyped):
         """
         def match(template, key):
             for i,j in zip(template, key):
-                if i==j or i is None:
-                    return True
-            return False
+                if not (i==j or i is None):
+                    return False
+            return True
         for e in self._tree.itervalues():
             if match(key_template, e.key):
                 # Ignore locks in subtree indicated by key

-- 
2.56.1

