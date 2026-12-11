Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014145;
	b=AJLxNMLeLgMYrZaUd/65m0jdhkEdQwlPu7Es9r1b+e3tqn47MiHYJpcnfhVK7OPStpAy
	 8ymf+Vn8SSgpgp/KubBWYlZdpzblOUJ2Wgm8j7EloAZ2++sFZFOV3abAOCb/LdiAHZbsV
	 U9Yz3ywR2lUCYOM/Y1WvEvH15aFp5q/m06+pkDE+UknH4h496b54q48Aj5RfdNcAb8IEq
	 BXW4tcKn+pj1o5Lapj8X1ReMLQXR+lqU/mM1uiF18M7U237K/QJLucobZFFrr47dRVH5j
	 y+AtxxiUf5SUSl+nuqBrJbS2QS4nqUy88A+2WicW5rv/ztr/dOwOI/hNUu9DfVqIZ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014145;
	h=DMARC-Filter:Received:From:To:Cc:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:Date;
	bh=U9qIzvMTZ/G4+mPWHp8NCLcAofJdWoISQ/zIAB7htI0=;
	b=PqSZcB07u7tpr4/ktXGPdRoeabFKz1Yg/QfVQ/jaup+ceCyuGoBppCNNJ4G6hu6I5dAa
	 utKAac49FjEQ7gT3USGobPPsBP14PrSSRlNvXXqsd1YxjPycMj7RXJAjhC5RkPskd25hI
	 g3ItB0q0fGS/0juYjMF/AWnC2Skhnqj1ghpkX7W0a1UzzyDbze+qoZvaO7w5Sg1Qd97gx
	 yfwqGUuaPshUAklECcowIUr93t3gN/YSD8gWMYYNxOfvTGLhhEmxQbki5vX9m3jx8QRsA
	 HJoLhDFunLeKUp2RnPRcxR3LSgJfLa/bPU2iQURE8KV9TcR7PlvYXvQBNC7aPS6TIXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF96B606A31A
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 18:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF96B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id D6EDEC92FA; Sat, 12 Dec 2026 03:35:36 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>,
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>,
 linux-nfs@vger.kernel.org, zakinko@snowrabbit.org
Subject: [PATCH] NFSD: Leave room for a third bitmap word in (N)VERIFY
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-Id: <20261211183536.D6EDEC92FA@bambi.snowrabbit.org>
Date: Sat, 12 Dec 2026 03:35:36 +0900 (JST)

_nfsd4_verify() sizes the buffer it encodes the current attributes
into for a two-word bitmap.  nfsd4_encode_bitmap4() writes three words
whenever an attribute in word 2 is asked for, so the encode runs out
of space, nfserr_resource is taken to mean the values differ, and a
VERIFY of any word 2 attribute returns NFS4ERR_NOT_SAME and an NVERIFY
NFS4_OK, whatever the value.

Fixes: 8c18f2052e75 ("nfsd41: SUPPATTR_EXCLCREAT attribute")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
I ran into this while adding an attribute in word 2 to nfsd for
testing: pynfs's VERIFY of it always came back NOT_SAME.  The same
happens on mainline with the word 2 attributes already there.  A small
pynfs test that hands GETATTR's answer straight back to VERIFY and
NVERIFY, against b3b75d4f18c4 on tmpfs, gives

  GETATTR 75 -> {75: 2417851640355373004623888}
  VERIFY  75 -> NFS4ERR_NOT_SAME
  NVERIFY 75 -> NFS4_OK
  GETATTR 82 -> {82: True}
  VERIFY  82 -> NFS4ERR_NOT_SAME
  NVERIFY 82 -> NFS4_OK

while type (1) and mode (33) give NFS4_OK and NFS4ERR_SAME.  With this
patch all four give NFS4_OK and NFS4ERR_SAME.

I picked the Fixes: commit by reading: it is the one that first made
a word 2 attribute supported, and the encoder already wrote a third
bitmap word for it then.

 fs/nfsd/nfs4proc.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 3372b34..1551028 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -2869,9 +2869,12 @@ _nfsd4_verify(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		return nfserr_inval;
 
 	/* count in words:
-	 *   bitmap_len(1) + bitmap(2) + attr_len(1) = 4
+	 *   bitmap_len(1) + bitmap(3) + attr_len(1) = 5
+	 *
+	 * nfsd4_encode_bitmap4() writes three bitmap words whenever an
+	 * attribute in word 2 is asked for.
 	 */
-	count = 4 + (verify->ve_attrlen >> 2);
+	count = 5 + (verify->ve_attrlen >> 2);
 	buf = kmalloc(count << 2, GFP_KERNEL);
 	if (!buf)
 		return nfserr_jukebox;
-- 
2.55.0

