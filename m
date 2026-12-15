Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322369;
	b=IZVtEhhzV8QChPBw8UTJnrxeXLD/ntAVoukWimkuuUYdYVtp+5A04hjF0oaxoGK2WZfV
	 r5V6mwrnnqfAeb/motAYmoOxfeegk2qW0lFYtsnVBAH19nvmG+uh5+aiBItrD2AbOx5Tk
	 tE0p4If0Zv+V6WVPRfpcIG0xoq2o7vGbqUTQqcBj9mvh+zIqVj06GhS6Yp/V7FXM6xWph
	 SQ5034O7l/XeJsrIBMmN7qSRBkwgH7KBZBsqb1FxmluKzTzFZTAKRuM4GRD8TaWYdsLYy
	 D8pdY7ZGilo0Oy3GZinBrd/CtVh7Ew/jaR5wEjpzJOPkRkdQXxKijoJkPlZ50WUeg3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2gmd+6Rqml973Af8ddaWW2LCdO4nAjPaCHZ9cZQLFcI=;
	b=Ebgv/ROgmrFFwfumNQQLBufl5CrCQ7XPgvyJaakW293hKw4XhMoj8Krk/P0yt7KAkTyd
	 dViShP5+dJvWH3QAV3QXPTVq1m8bDTwSvVbj6wcMv+hNkHw25AM+RxdFJopdEwlIa/KiB
	 1wEVC+x3l+bQGk+CdKxxmUec/7OPcgZstMq4qzrtDxtFrouaJ3W47A8P23W2WbxVHeE5U
	 7UMEVIi07Ojzql+BlEIcdX3Bxj3XKCvp1Rz80WK75hvx+Gq9NYMO7qYm7U1ZMjzULMK40
	 cqj111WLlTdjxN5MCWwNlHOQ+cY8+WEtS4Ljom4Y1NC3jTJlHje35oHc1mh72v8GmMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2nMS0kH;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFEF606A69B
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 08:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFFEF606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2nMS0kH
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-387362aa672so88151eec.0
        for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 00:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322368; x=1797927168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2gmd+6Rqml973Af8ddaWW2LCdO4nAjPaCHZ9cZQLFcI=;
        b=o2nMS0kHgeSJgzqdtax052dBvbcW/u2qu2VSEwC88gL+YGaOpoRpDsohF6CDrCWH/p
         adxfbcCUVKAMgu525g0k1KDJdTeTpImCgAOSIakq1/YaQQ88gkGoJ1qxr1+60fnmYzgY
         j/kL0jAJq7n6tyldZnmJ0I2lBb8dHiZKf3I7ANdREp8OMkyyAoUmvjjIz2vGulJZGIOW
         UfA+7d1k4C4MqzgLrWXQSsX7Q7ytKj3MC/pYONlyJh2hEtPQ2+S2fnj47xVQ99W1kcnD
         PAxtO+/OlxFJRmfYxdrERd3ETYZKycMPMrLmy7dyYYG64PpXLoRDXsp9Az9J89g5jTPZ
         4jMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322368; x=1797927168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2gmd+6Rqml973Af8ddaWW2LCdO4nAjPaCHZ9cZQLFcI=;
        b=AjP9sI++ORag49HxMOJNAOpq/vlWFHtE1GUaygTTyUqSslGQH4occz37W1uzVdu3fn
         cEejNaY7yN4m0Ws7YyIT0n6sSNljAOXPGGdDWWcAJVfvsrUtpl88m3cJtzKjixe9Owcg
         gCRbD3SIAe0uy0iVMhDEu90bivqAzhs2B0OBJt8cYiWpJ8jYupvYABQwXtuDH8fLreEc
         m/o6txsVKti9ljkbVuO/WzmwEJme9+vgj3DxEM1r3PUu0DeNpL+e17QxevEVAai/dVVZ
         lVP7lBkgkFbRQm6XHXp+vhEDgOdByYxGmvMeKi+LR16lKO2T4K8ZOOy1phezoihIi3m1
         sVTQ==
X-Forwarded-Encrypted: i=1; AL+hErEL4DarW1vm3dqOpTlzHUT8HRMV3XRm1WeS+b9bd0pgkvkk79p9djXAEVJOZIAj8f5Pfh0G492P7Hs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVLA34wsiGRch9IzZia6rdKMTmns+bzLDPQusV94EVjDiHTZ7r
	avvZcjQhqyJCJ/hR82g6K3alaFmYwlV9aPXNAnih7mUjye6pMeLA9lhw
X-Gm-Gg: AZFdTZdNcFQqYQNmMw84qVypvTeJaonZoWlVHNWxtrKOvZ8oPlXdL5YrpM4J7hUlcXy
	ZX4OcWs75PNwWSeg6EpjvGIdFo4c7pdvjFihzVDfy2aQdJhLkYkP9abBaKvc2FRHbT1gMOhgGXK
	/aTtfHHZsN7RRZTbfNNoL4N0eq8Z+36tWMVvvNGjr7Me6ImrjDBcpk7yuSP4T9R6scNoESdFRnv
	MfBEdSmjSmodIiIOA2hezk5zzN/fWsq7mUxsHyLtARgWYL38V7qs8jXyP9FCd0wU/qmGkho6dpU
	15zYysutj3D/N74LGWFaLzaihEMbLz8roFtn8lKSD/zEcT3DdX4j83zjPeD8ocDr615dqYHg/uA
	SulxI0XRdA03yZhLJRVCo//dX5+TUnHwCTw75hSQ1oM2W2noJQalsYJlle3nizqynCLdS9uxUhz
	B8a61Ct71aCgyJlejxZXFP6DbFgtwvunUDiI4mY/KijXgn8sypTgkxJ40ycuRKgp0fD9L2iUHmO
	YdPjKLzKDUAnsgwJKaOBrrMWr6Qvt1UDa6wwWCPQHVJrzUBS1CVr6bYktqH2YmGJc7zG+f3fSVM
	a1vRVyU+zgaJuWkLYCxy7Cpua5BwRgg9nudrH98tQ5oRXqST59/NWNSKAdSCmRh/JbXTvCWjRm/
	lzuwfofq9QHotJwptm1CUX14zkXUNgoWH72/8OgUxTnzYk5wrb+oyuFDdf321rolxR1dGkOxlEp
	Q/EA3V
X-Received: by 2002:a05:7301:578f:b0:387:4ed9:405f with SMTP id 5a478bee46e88-389fc961ba1mr10401905eec.24.1797322367763;
        Tue, 15 Dec 2026 00:12:47 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:47 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v5 2/9] filelock: age delegation bloom filters by elapsed time
Date: Tue, 15 Dec 2026 08:12:24 +0000
Message-ID: <20261215081231.96219-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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

The filters inherited from nfsd are swapped only once on the next
lookup after a quiet period, and swap_time is reset to the current
time. If more than two 30-second periods have passed, entries can
remain set longer than intended.

Age the filters on both lookup and insertion. Swap the filters after
more than 30 seconds; after more than 60 seconds, clear both. Advance
swap_time by one period when swapping, so a delayed lookup does not
restart the interval.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 2030f1b5f994..3435f012195b 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1514,6 +1514,24 @@ static struct bloom_pair {
 	DECLARE_BITMAP(set[2], 256);
 } blocked_delegations;
 
+static void age_blocked_delegations(struct bloom_pair *bd)
+{
+	time64_t age = ktime_get_seconds() - bd->swap_time;
+
+	if (age > 60) {
+		bd->entries = 0;
+		bd->old_entries = 0;
+		memset(bd->set, 0, sizeof(bd->set));
+	} else if (age > 30) {
+		bd->entries -= bd->old_entries;
+		bd->old_entries = bd->entries;
+		bd->new = 1 - bd->new;
+		memset(bd->set[bd->new], 0,
+		       sizeof(bd->set[0]));
+		bd->swap_time += 30;
+	}
+}
+
 /**
  * delegation_hash - return the key of an inode in the delegation filters
  * @inode: inode to get the key of
@@ -1539,14 +1557,7 @@ static bool delegation_hash_blocked(u32 hash)
 		return false;
 	if (ktime_get_seconds() - bd->swap_time > 30) {
 		spin_lock(&blocked_delegations_lock);
-		if (ktime_get_seconds() - bd->swap_time > 30) {
-			bd->entries -= bd->old_entries;
-			bd->old_entries = bd->entries;
-			bd->new = 1-bd->new;
-			memset(bd->set[bd->new], 0,
-			       sizeof(bd->set[0]));
-			bd->swap_time = ktime_get_seconds();
-		}
+		age_blocked_delegations(bd);
 		spin_unlock(&blocked_delegations_lock);
 	}
 	if (test_bit(hash&255, bd->set[0]) &&
@@ -1589,6 +1600,7 @@ void block_delegations(u32 hash)
 	struct bloom_pair *bd = &blocked_delegations;
 
 	spin_lock(&blocked_delegations_lock);
+	age_blocked_delegations(bd);
 	__set_bit(hash&255, bd->set[bd->new]);
 	__set_bit((hash>>8)&255, bd->set[bd->new]);
 	__set_bit((hash>>16)&255, bd->set[bd->new]);
-- 
2.43.0

