Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984962;
	b=5Np1Cfn1liGnEpNyMUoAVoKaKp9xn+SkDBCe2bFTMcNWbu8Pv3CuvmJVvfElHaTqsbar
	 TCybtyuDi4GG4r76k7QEN2BARindCp2hvctaf+jnoEisKChof7eh9yitEdJZvnre+dMrd
	 smEpOtj7kLar3FROTgvRJjTd+G//cJXt23z4+SZyKTP6k7FhONOSr8WARzcmlzCl8KYL8
	 hCaNZzU55H7dFbvOopvyBtFuTbAkTA1ARhHa+r910VPfKivILLJm8im5MgNNneIKPoPEx
	 fYYIpBRdsSMbMpxaZms0/E83gJ2yYj085HlSCHinpJQLUnsrkok+JfTpiT7b+ldYu2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=DLQe8Lh0hNhx278oTQMS7uUXf5OIrfNweMRhptcMN7c=;
	b=qMSpXr/+Ff6k/0xWXskXEz6EBk/Kd/tgGLU/OgucAai+Hrm+KxDl/A/9QxTvE/47jOC1
	 pESg1DDunou10KGXLYhC6/SZd21m2znfxqhnH+n/d1bgVWbtrz7idKCj40YrfZSfw5k6n
	 lBkkqzFnBEZBy8YruXBwc0blmVSclNzDxW0Jul3H30H4wmD1qGZKLzt2esgHsU2ubsjwn
	 24CnDf1cRcu/Ybm1Xn6rChmWkmdA6cnSI/PZBlcB54s3Cov341+gF33YE4RoiCg1HIZlJ
	 TNnjShuyFfwzNpK1v0rZYVlc8Pl6/Kh/1JeyvrqzUAIlvpmfEbRm5rz+lbGiV5ACjqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="i/wbNLtu";
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C2C606A31A
	for <linux-nfs@vger.kernel.org>; Wed, 23 Dec 2026 00:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i/wbNLtu
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4b597558c4cso1332274b6e.1
        for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 16:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797984960; x=1798589760; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DLQe8Lh0hNhx278oTQMS7uUXf5OIrfNweMRhptcMN7c=;
        b=i/wbNLtuJUcKHXCegoDE2+Mk8hzF+V1QCzR8yASCxXKYdGO/3R8y7u0p//tJoqFP6H
         Y/Buc8kSCQHWI3lZbKy26fefvOswkH0CDqjxTfD3TI4Y7r0ZRnx4MGVVnWA5S2ZCrKXB
         35q4gjU5htyG7utTym6tmZorMxIPyYjSDvau8iV/429coJXRjjZKcNGjijykbyW/GED2
         L/DQR077JiXViAOcBvirUQgjt2odUtiyI53O+uLNriP4eX+nVcrORXWt1DIJIt+SnIFJ
         ozkkb+M0qi3hCtTGIq7J6U4738Ywcoxa2GHHjcBif494sl04ji8/sw2c89xAh7P2KAun
         Jgvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984960; x=1798589760;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DLQe8Lh0hNhx278oTQMS7uUXf5OIrfNweMRhptcMN7c=;
        b=wQIKdg/C4+Yi4WECns8N9tGBtmsOe9gGVYFLxjcP4Vrqy3THDCIwVKXlAeKXRoHN+o
         +97C1gqiaLCm/Ex/oPWEvJixaqQZtYHpS3jHWCZB7EyGn45InIDgscfsCznsP7Gfw6Ba
         H9mlVU6G4Mu2a433HsfTKMpbWiRyp0/gQphG+eipAGRLaCPViWFLFyxygYNJMw9h4G4y
         l9Dc2e2n8tz3R0xQDNHyqZq5Q/nTgT69VKadLIB8nJaYOWoO/1pLq5ZWMO9G5rl1TpUw
         u76lPKU4VMP0G74Ac9317SZkmutD0lNJzOPcAr6Q3w5Y35FDkb+NTZiP3EKtmUDajAJd
         B2xw==
X-Gm-Message-State: AB4q+uGxsVsbTXnrSduJV0wyvo2v3i9oygPL3jvSfndnTMjtw3p1Q1ei
	+nEf0CqyL8odS6Wd6ppP4FzkeQmxoNYFv0KAxZ6Lmp668wXK87wvznbGsjhdJuPhijMuJSNAa2L
	aFKgnUzeEhEWVEJAidQePjaI1mExbvHSXmTMLPi8S986K+GGM026M5tjmqm/woW0NQbrttJ8NAC
	jFxr6mGdMbToxXqwnhldFJNQwsJFHhU0XogQ7a36ItxIF24mOeqnZzZoKmR9FHS+KS9ekKbajZ
X-Received: from iobmp6-n1.prod.google.com ([2002:a05:6602:a2c6:10b0:9e6:44b3:11e])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:251a:b0:586:b4cc:95f4 with SMTP id 5614622812f47-589a4f94149mr2887824b6e.57.1797984960304;
 Tue, 22 Dec 2026 16:16:00 -0800 (PST)
Date: Wed, 23 Dec 2026 00:15:59 +0000
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223001559.3711242-1-zhenwenliang@google.com>
Subject: [PATCH] NFSD: Don't expire a client twice when the laundromat is
 reaping it
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>, 
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
	Tom Talpey <tom@talpey.com>
Content-Type: text/plain; charset="UTF-8"

Writing "expire" to /proc/fs/nfsd/clients/N/ctl (root only) can race
with the laundromat or courtesy_client_reaper(), which unhash a client
under client_lock and park it on a private reaplist through cl_lru.
force_expire_client() takes a non-empty cl_lru as "still hashed", so it
unhashes and expires the client again: __destroy_client() runs twice
(refcount underflow, use-after-free) and the reaplist, walked without
client_lock, can be corrupted.

Test cl_idhash instead, which only unhash_client_locked() empties.

Reproduced on next-20261218 with KASAN in an x86_64 VM: with 800
unconfirmed NFSv4.0 clients idle past a 10s lease, writing "expire" to
their ctl files while the laundromat reaped them gave a refcount
underflow and an oops in 2 of 3 runs (one also a KASAN use-after-free
in client_ctl_write()); with this patch, 8 rounds ran clean.

This problem was found with AI-assisted code review; I have reviewed
the analysis and the patch.

Fixes: 89c905beccbb ("nfsd: allow forced expiration of NFSv4 clients")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
Against nfsd-testing / linux-next; mainline lacks the nfsd_mutex block
around this check, so the stable backport needs the one-line context
adjusted.

 fs/nfsd/nfs4state.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index dc284cacb530..74ec9da9bd5d 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -3717,7 +3717,7 @@ static bool force_expire_client(struct nfs4_client *clp)
 	 * this client or is seen by this wait_event().
 	 */
 	spin_lock(&nn->client_lock);
-	if (list_empty(&clp->cl_lru) && clp->cl_time) {
+	if (list_empty(&clp->cl_idhash) && clp->cl_time) {
 		spin_unlock(&nn->client_lock);
 		return false;
 	}
@@ -3732,7 +3732,11 @@ static bool force_expire_client(struct nfs4_client *clp)
 		return false;
 	}
 	spin_lock(&nn->client_lock);
-	already_expired = list_empty(&clp->cl_lru);
+	/*
+	 * A client being reaped sits on a private reaplist via cl_lru;
+	 * cl_idhash is emptied whenever the client is unhashed.
+	 */
+	already_expired = list_empty(&clp->cl_idhash);
 	if (!already_expired)
 		unhash_client_locked(clp);
 	spin_unlock(&nn->client_lock);
-- 
2.98.0.rc2.307.g244b56dba8-goog

