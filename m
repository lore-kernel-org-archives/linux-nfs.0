Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000515;
	b=H93F47xjyyf5KJIhYLjTzMUGdImLO7osYxdElkL/1adXry2j6i1HaTXHV2u0WhsPcAhK
	 SOGs49/U4IHj1stj5eviTmJsT86QAeGpKmFMctOC9wQPZvYd6z2z5/BZ6vxLNMIgTtTgd
	 I03vqNohQmwk87VkuEOUJhsMsm0sSauAUOiUay++piR7h2Y6AC2CGikrvhHjTIIX96ube
	 dj+HOi0tetdpIAFhuwo4SohaaKiuxPEG39StS4/LYishcUlIGmsPr5Ub/AIvX7+iGlb6l
	 RjmxcVfF7SCV4ecAbGksLsbOdmCra1Rsk/rJfXgK+n8Q2ifrX1BGKyNbZu00t7xp4OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000515;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LLvrRzJ2GmbqBvAJV4NEzGGcKCstO8g8eeglH3XxmGo=;
	b=FNTxi0EqIL7ZVXzDmNLdVXIsr7hl7uMsB91WC3VBMjG4JENx94KYvCHsglpoJ9DvttGO
	 Tu+ofXlt8GMWy7rpWFo1avqFUqYOZMiN/U0/VY8pAgnY0hiIil2Cj1lgnwEucTCyVlzJZ
	 GgDA1heb8DtdnJfI5wlRXpdPXgdnBN2Von4ueEGdtiVJKhTl8RHQtd4d1VmnpUrfDObVS
	 uTLafBO2RoOdRj5c45LRryA8qSX3sbHgJpkSL9/kczPwAmN2GeFndIqpni4bI1vBcTlaR
	 J0IzXAEYhoQ+ynBpL8QRicVbk5ts7KKh7VhW2ylcY0cUAMp+02sN5CRI0Luqpu2heew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILNwHJhx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E669606A680;
	Fri, 11 Dec 2026 14:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILNwHJhx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 594821F01563;
	Fri, 11 Dec 2026 14:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000514;
	bh=LLvrRzJ2GmbqBvAJV4NEzGGcKCstO8g8eeglH3XxmGo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ILNwHJhxggXg9t3wJBHeFksU6JkUxCj+rGISPZ/r7A3XZXBDZMmNs1amGr6KOn9mD
	 tM2afu6muF+nfFbvXA1+uz/AzllGgraHJO/IYjK2PGxsWdbqlqMLA5AorMpopunUkA
	 wN6uknMvMlC119hx3Th9b1wLVh3bGoJlnPRSd8nVFP38/j8/SHv/4WIQoneN8h0TbO
	 zXMeSCTCv3fmKlGLLV2KDQvSmPnsNBswAkzN65ThNf/7MYjMieAoNW+fM/MoQpuU85
	 sWNeveAUqH9FqRCJfuY/n3I26LEgnV5GlaH5fthUPC1bAunsswPJZ7FdKVn4r4AMwh
	 0RcgMTH90HhaA==
From: Chuck Lever <cel@kernel.org>
Date: Fri, 11 Dec 2026 09:48:08 -0500
Subject: [PATCH net-next v4 07/10] handshake: Advertise the session-tag cap
 to user space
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
Message-Id: <20261211-tls-session-tags-v4-7-849356f6c73c@kernel.org>
References: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
In-Reply-To: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
To: Donald Hunter <donald.hunter@gmail.com>, 
 Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Sabrina Dubroca <sd@queasysnail.net>, Keith Busch <kbusch@kernel.org>, 
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, 
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, 
 Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
 Eric Dumazet <edumazet@kernel.org>
Cc: kernel-tls-handshake@lists.linux.dev, netdev@vger.kernel.org, 
 linux-nvme@lists.infradead.org, linux-nfs@vger.kernel.org, 
 linux-security-module@vger.kernel.org, Paul Moore <paul@paul-moore.com>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=3887; i=cel@kernel.org;
 h=from:subject:message-id; bh=n37NlXpiZwsNjug5PrZIxFuTtdOZCEkB9eySBQGX1zw=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrHA0r9TciAsv8HbPd9x7nrX8IpS9vGOyIhiHQg
 zMPBoB6pz6JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxwNKwAKCRAzarMzb2Z/
 l2oyEACnWIjiLlGkl9CwP8tF/rG4tpo6DQzwFh/VHbFpBGmZ/35zR4yZBqRfWKBClTb4gDbpXWH
 SdnWwWU581dwo/8M3siKbcslnn8ceHb1VtDAbfGSMtnoadhEy9q6DRvLNoIY2fdI4GXB8Oko6oO
 VvGbalOBdguvDxJGm7zEI68dw16DFJ1H5EsrW+vNYd+hq+DOHwOgIluRdMa4CaK/ibguRKb2bJW
 yCdaEO0fEsX1Z8Qw7KV3BLh57bQZZ2x5e9UnuVOgp9go3ICQmV4upJVetCIFZX6eBZZduw8ZGd4
 1T/8vAz6bHH2b1PlR3m5ohTjr36Vgv8y2cP5FcD7yGtNlg63LY225s8Ju6zZk09UnCMa58cDeJJ
 0zAeN8VnHQvmBfV8VpyjyibYsM+bJ2IHm4W8PqaxSmHMDEJlRGLOI1Y3wNcqwznZECqb+dF4DvL
 0j0DP0AjGkKjCJvI1oS9S5OtC6vjF+lcYtWtcL4RVhIsAKk7yJWEeGQGf9tcg17DdpsCqmqBmmU
 NpyzDSAj882U1pJ+Po1fG6kB18rPPxtrxlC29hdsAEPdXom7wb6z8lwlPQ/O2uDwRkWbXQitj0M
 CAL0CNK7EjmoxTTaveDdWzKNWGzs8zAlm+3My8guAPZQ/8tanB2XbywTM3Zb4P5h6WitGBNGFPU
 kJ/obs7RH4c8prg==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

The kernel caps the number of session tags it accepts in a DONE
downcall at HANDSHAKE_MAX_SESSIONTAGS. tlshd has no way to learn
this cap. The value lives in include/net/handshake.h, not in the
UAPI header, so a daemon cannot size its tag list to it. An
over-cap list is truncated with one pr_warn_once per boot, which is
recoverable but easy to miss.

Carry the cap on every ACCEPT reply as
HANDSHAKE_A_ACCEPT_MAX_SESSION_TAGS, a uint attribute populated by
the kernel. User space reads the value at ACCEPT time and can gate
its DONE-side tag list against it. A list longer than the cap then
becomes a user-space policy choice instead of a kernel-side
truncation.

An attribute lets the kernel raise the cap in a later release
without a new UAPI constant.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 Documentation/netlink/specs/handshake.yaml | 8 ++++++++
 Documentation/networking/tls-handshake.rst | 8 ++++++++
 include/uapi/linux/handshake.h             | 1 +
 net/handshake/tlshd.c                      | 5 +++++
 4 files changed, 22 insertions(+)

diff --git a/Documentation/netlink/specs/handshake.yaml b/Documentation/netlink/specs/handshake.yaml
index 17521b159e89..70d19780f626 100644
--- a/Documentation/netlink/specs/handshake.yaml
+++ b/Documentation/netlink/specs/handshake.yaml
@@ -85,6 +85,13 @@ attribute-sets:
       -
         name: keyring
         type: s32
+      -
+        name: max-session-tags
+        type: uint
+        doc: >-
+          The maximum number of distinct tags the kernel accepts in
+          the DONE request that completes this handshake. The kernel
+          drops tags past this cap.
   -
     name: done
     attributes:
@@ -136,6 +143,7 @@ operations:
             - certificate
             - peername
             - keyring
+            - max-session-tags
     -
       name: done
       doc: Handler reports handshake completion
diff --git a/Documentation/networking/tls-handshake.rst b/Documentation/networking/tls-handshake.rst
index 10b99316b686..a540b61a13e6 100644
--- a/Documentation/networking/tls-handshake.rst
+++ b/Documentation/networking/tls-handshake.rst
@@ -272,3 +272,11 @@ If the handshake failed or no tags were assigned, the stringset is
 empty. The handshake layer always delivers a finalized stringset to
 the callback, so consumers may call stringset_is_member() and
 stringset_intersects() unconditionally without a separate guard.
+
+The stringset delivered to the consumer may contain fewer tags than
+the handshake agent assigned. The kernel caps the per-DONE tag
+count at HANDSHAKE_MAX_SESSIONTAGS. Under memory pressure the kernel
+can drop individual tags or the whole set, and the DONE downcall
+still succeeds. The kernel reports the cap in every ACCEPT reply as
+HANDSHAKE_A_ACCEPT_MAX_SESSION_TAGS, so the agent can size its
+DONE-side tag list to it.
diff --git a/include/uapi/linux/handshake.h b/include/uapi/linux/handshake.h
index bbb9ea2fa4fb..a22393527342 100644
--- a/include/uapi/linux/handshake.h
+++ b/include/uapi/linux/handshake.h
@@ -52,6 +52,7 @@ enum {
 	HANDSHAKE_A_ACCEPT_CERTIFICATE,
 	HANDSHAKE_A_ACCEPT_PEERNAME,
 	HANDSHAKE_A_ACCEPT_KEYRING,
+	HANDSHAKE_A_ACCEPT_MAX_SESSION_TAGS,
 
 	__HANDSHAKE_A_ACCEPT_MAX,
 	HANDSHAKE_A_ACCEPT_MAX = (__HANDSHAKE_A_ACCEPT_MAX - 1)
diff --git a/net/handshake/tlshd.c b/net/handshake/tlshd.c
index a9c5e5bedced..36dd5959cef4 100644
--- a/net/handshake/tlshd.c
+++ b/net/handshake/tlshd.c
@@ -238,6 +238,11 @@ static int tls_handshake_accept(struct handshake_req *req,
 			goto out_cancel;
 	}
 
+	ret = nla_put_uint(msg, HANDSHAKE_A_ACCEPT_MAX_SESSION_TAGS,
+			   HANDSHAKE_MAX_SESSIONTAGS);
+	if (ret < 0)
+		goto out_cancel;
+
 	ret = nla_put_u32(msg, HANDSHAKE_A_ACCEPT_AUTH_MODE,
 			  treq->th_auth_mode);
 	if (ret < 0)

-- 
2.56.0

