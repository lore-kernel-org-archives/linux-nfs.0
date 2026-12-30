Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642228;
	b=C6/04aOx/shby11K5G5qI/2D7LPaFk10GDeBgCgrD7uCA7xxfCTihXbbsmLIJJ8J9Msb
	 1JhKa7hnx3CXknVrDAtGO2DkF6LgTDHxuXGKHISy6iWgHyB1bfWMajwuOabvMAqHpKkkN
	 Efejv6QzZ/e1MKVutlX1MIsk5F5KiIedtLymrs+LOHv31D+jEdhMBkNZhGMhxvNSYmAsN
	 6dKIpB8WTKUbtx4ZxD9jt6Lrv+lrJ9Vvc3155292vt/fUFkbF4rcwxXTPMoG6zOof+bQo
	 X/xuiDJhE+Aw2iZBBy4qPisQQ+V16NRu54XvuJa19T4rSD9XlNVmB54c/6e1Lq9L7jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642228;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7/s97q16HVhP4eul1vRJ4nXkfmeipIOc/rY35GJkpPk=;
	b=YJ5x7OLVSrjl3LyidixgOpxv3jKv3s0l1CSjMlElZ5md0R5g7bkvMzUYGVfPfnp0KpXO
	 aNNIBThyj2FtQik+zuz6viP+eSbBXpBPuciN0F666HcSTxfswkCfmZ/LfXCLsEYj/F+WJ
	 3VH3PWlnhee+eeh2p5p3wEtU7tvcLkQjxxTqrS3t+/6CncAXLXh877hUE4o2C61szLAUt
	 gcUxn6Ts3vK75Um3qQ9mtFB1ponXBcFEijMyHlBW7xYMx1/WAUSxI4NiKn3FATLkbsfIo
	 I+ZWXxgVaeeSP6hTcacS8FFONlLWvkSgwZj46SJTZSb0JwhgliujNaWU6hsqi3YA+tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgvBpPz1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B9C606A31F
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 14:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgvBpPz1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B46C01F000D9;
	Wed, 30 Dec 2026 14:50:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798642228;
	bh=7/s97q16HVhP4eul1vRJ4nXkfmeipIOc/rY35GJkpPk=;
	h=From:To:Cc:Subject:Date;
	b=dgvBpPz1/0rzrR1AT+j/WOyZQQq8Be4yr3ieYdeGmGjSk+yTTkrfL0gpA3wUoyxKT
	 EZ6lV3DcF6EFBFpyrxQ4TFPu7snVOXJurIzpTV6ELc5xxBBf7ahyGW1MM/jAlfrfkU
	 BfetF9ULiZDjIVwmy6b2eeItgM9rmFU88Q5RM4I5W2VyaoQmew9kqtQnnJmYy7kAoH
	 /7T5PyCDeBpvq9dxE0v5F5Dlp95JKiIp+d2tKm5vk3xxjosJXEqrZnTjzg2flNu9LH
	 zoqEj/7W0AcZpe8j7tnM/7oVwzuu63JIbnBfULYkBpIOYKBSoVNxGM8oFeqXy5VAt2
	 mYR8nz9WYHD7g==
From: Chuck Lever <cel@kernel.org>
To: NeilBrown <neil@brown.name>,
	Jeff Layton <jlayton@kernel.org>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <dai.ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: <linux-nfs@vger.kernel.org>,
	Yuyan Dang <dangyuyan0427@gmail.com>
Subject: [PATCH] NFSD: Remove the WARN_ONCE for a duplicate listener address
Date: Wed, 30 Dec 2026 09:50:24 -0500
Message-ID: <20261230145024.3116015-1-cel@kernel.org>
X-Mailer: git-send-email 2.56.1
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

When an NFSD_CMD_LISTENER_SET request removes a listener,
nfsd_nl_listener_set_doit() destroys every listener and then creates
the ones the request names.

If the request names the same transport and address twice, the first
entry creates the listener and svc_find_listener() finds that
listener for the second entry. nfsd_nl_listener_set_doit() then
fires WARN_ONCE("Transport type=%s already exists"), though it skips
the second entry and leaves the listeners as the request asked.

The command requires CAP_NET_ADMIN, so only a privileged caller can
trigger the splat, but a malformed netlink request is not a kernel
bug to warn about.

Remove the warning. After the change, a request with a duplicate
entry succeeds silently, as it does when no listener is removed.

Fixes: d093c9089260 ("nfsd: fix management of listener transports")
Reported-by: Yuyan Dang <dangyuyan0427@gmail.com>
Closes: https://lore.kernel.org/linux-nfs/20261228025706.1990-1-2020212063001@cuc.edu.cn/
Suggested-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfsctl.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
index aacfc5fc6933..1cf598edd05a 100644
--- a/fs/nfsd/nfsctl.c
+++ b/fs/nfsd/nfsctl.c
@@ -2293,9 +2293,6 @@ int nfsd_nl_listener_set_doit(struct sk_buff *skb, struct genl_info *info)
 
 		xprt = svc_find_listener(serv, xcl_name, net, sa);
 		if (xprt) {
-			if (delete)
-				WARN_ONCE(1, "Transport type=%s already exists\n",
-					  xcl_name);
 			svc_xprt_put(xprt);
 			continue;
 		}
-- 
2.56.1

