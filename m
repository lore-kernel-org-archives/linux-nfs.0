Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000498;
	b=3EKriYQbNtHCMgn8A06Qr/6xBFAPQBo+9qATeq84rULQZ0+IRuNvQxZ91DLxONoxcjiW
	 zEJZ5KEUsg1n2ALPWMQGZBBDC3AMZ94DSzypJ4VNxnNajPK0qEBpLDkrILZ/8kBAUkgu0
	 8q1xah+X+aBN/8xiHaPSfSJQjgzJ4LVMcx7ETdDVa9zPle9ge92SzMtih9o+fQPFR0AXD
	 GDpz2lSTXOxw+eSRcwk2bcRiSxXMVMpDzpJxIJSd1UjwGUteubSZ6Un2cHM/OSeDUR2jn
	 KBe+F/Z006/spVAWolY8jvLQQcWb1KncTKz4Mr7vhNCN7uoyu+MsiQSIRny8Xxnkr1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000498;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=E0V3AyyWL6QZG90aiy2jEMAHEMmYHsBas5AW52wql4A=;
	b=r1pMCqqS/66r1HC5q7I7wJy+uhlVKUe5YoANXmsyt5FwhFsmMFGAfTVD1hEdvbL/KM0J
	 f2+4QkHwzc3x4axVyGLZs0Tfc2MzyJpSU9e1b+Or/+mAVnWKkUvpvtLsSMza42fCrC87+
	 lNgP42VZMKJXvnGmySfr4eWiGfoX2Ig1Uxjys1xcM6O5Kude2bZpVIlNmiWU4AnZezrSH
	 woGgcYod+3MurENFBP59AJcRCHPL10jkKbCWsqxxPn1vf+PkgmtMoxPEOaHGEET7wIUgO
	 ePEOsmHpaRNv3C5OIWOIPJ1BtQAT5PR1vLitIfYxme9aJVwX6fYuUszscVRwNk3eV1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IGCK/XQq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960AA606A327;
	Fri, 11 Dec 2026 14:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGCK/XQq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C6DC1F01562;
	Fri, 11 Dec 2026 14:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000498;
	bh=E0V3AyyWL6QZG90aiy2jEMAHEMmYHsBas5AW52wql4A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IGCK/XQqbhftYjRZNNkwfJ2pR5QOpDhXNK1pg9VsPB6A6Lf/HX8y+BOVkPbN1/pCf
	 kNsUR43yI5zE2zDACQTUQ3JXPyp7T3qXE78aIXzi7/6PCYZDeClu+Sr7KMIZTQg1IQ
	 Kr4boYn8ATfb7/7JNuxyX1VlaoIEJ5U0l9PWwYqJrtuP3fzPGI7NFGC7y2WXT+8FTh
	 Z0aHSnmf+yhVaoolpjG+mKMg6OorWpVRCTYxmFEPF2JLgMLX/PopeDIcqrdRGpwQr8
	 zXcX36Y3w1bIWBhsCuRXF43uAwtgmCNvUMmh/5cyNEweTx79gv+6Z0whNRMSAwYP4y
	 VX6qWz0psPtNw==
From: Chuck Lever <cel@kernel.org>
Date: Fri, 11 Dec 2026 09:48:02 -0500
Subject: [PATCH net-next v4 01/10] handshake: Add tags to "done" downcall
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
Message-Id: <20261211-tls-session-tags-v4-1-849356f6c73c@kernel.org>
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
 linux-security-module@vger.kernel.org, Paul Moore <paul@paul-moore.com>, 
 Hannes Reinecke <hare@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=4028; i=cel@kernel.org;
 h=from:subject:message-id; bh=rMFD/1BNRQW7ATk8syeRlVpVXC9iYUiuLZkECUvx0bk=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrHA0raB4ivScfGAOviP357Rp0Dc0EJGB2Vk17/
 ybFm9la4V2JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxwNKwAKCRAzarMzb2Z/
 l/4mD/9YoA90z5anWcPchBd5qVh3x8JDpb2bN7MVn0YdwAdA3W2iUPebrI+P+nf6NyUQzV/o6Pd
 PYe4eW/gjUu/wtAO9PPTSZwLYq0dJlJUktIa0oIcM9XgOgQ+Lffd8gR4zL+BN4pK0UnCF12U9X0
 qYpZkryzOWhMf0+3xaPNg8lUFsu5Tf/NxyhJZqNSROc5HBL2sD7oSWUeH5weJZgVx0Cb8+ex35F
 4fc9xFWdK2fCYUK6iwv9oyXZNWhAskNq65hCGoD1Cpjra+vjwLTUMkouUSKHdcBPMeODPEtfYsp
 AbTMGs5eL0dKH0S3cvgp+oJBO/Qzi9j0apzNdYWjMmSImD+pWAURlVOjSbIcExBhDLI+9f1Gix2
 Pkc/x7oMDXPs1LtZBlfLtd0yTT1v2dPATvuyXWspNAZ8hhi26yuGTZEANyPP6fYnkRLmCMqZRrS
 RCH3UAkpY7J17/RQ4kxngU2W7ki8rJSU8djJ3GDr+gW8Thsqhcx48zgTaEQyoPr0cn8YIl3VC+m
 7heOIdFCHpXAOnCvcO9R9RqHemWugVpjN42VLE9Qxtidi2UzRyw8VwcUGVbKO5PZOtApDExzOjs
 pTG/Lo9IpMa9wU+PIMJogNolWragEG85f3WzUE58clnBM/UdwsIhpwK+t1eljkV9bKysBxdRniw
 Wr4P6tgQWkQaY9Q==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

tlshd has no way to report certificate characteristics to the
kernel. An Upper Layer Protocol (such as NFS) therefore cannot
authorize access based on what a client's certificate contains.

For example, an export might be restricted to clients that present
certificates whose issuer DN contains "O=Oracle". tlshd can parse
incoming certificates, and add an "oraclegroup" tag to handshakes
where a client presents a certificate with "O=Oracle" somewhere in
its Issuer field. NFSD can then be configured to look for that tag
and permit access only when it is present. NFSD needs no knowledge
of x.509 certificates.

Plumb in the netlink protocol elements for tlshd to return a list
of tags to the kernel when a handshake succeeds. Subsequent patches
add tag extraction and storage in the handshake layer.

Signed-off-by: Chuck Lever <cel@kernel.org>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
---
 Documentation/netlink/specs/handshake.yaml | 15 +++++++++++++++
 include/uapi/linux/handshake.h             |  3 +++
 net/handshake/genl.c                       |  5 +++--
 3 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/Documentation/netlink/specs/handshake.yaml b/Documentation/netlink/specs/handshake.yaml
index 0498ada2dd97..17521b159e89 100644
--- a/Documentation/netlink/specs/handshake.yaml
+++ b/Documentation/netlink/specs/handshake.yaml
@@ -18,6 +18,10 @@ definitions:
     value: 4095
     header: linux/err.h
     scope: kernel
+  -
+    name: session-tag-max-len
+    type: const
+    value: 255
   -
     type: enum
     name: handler-class
@@ -96,6 +100,16 @@ attribute-sets:
         name: remote-auth
         type: s32
         multi-attr: true
+      -
+        name: tag
+        type: string
+        doc: >-
+          A tag the handshake agent assigns to this handshake. The
+          payload may omit the trailing NUL. An embedded NUL is
+          rejected.
+        checks:
+          max-len: session-tag-max-len
+        multi-attr: true
 
 operations:
   list:
@@ -133,6 +147,7 @@ operations:
             - status
             - sockfd
             - remote-auth
+            - tag
 
 mcast-groups:
   list:
diff --git a/include/uapi/linux/handshake.h b/include/uapi/linux/handshake.h
index f907aa082520..bbb9ea2fa4fb 100644
--- a/include/uapi/linux/handshake.h
+++ b/include/uapi/linux/handshake.h
@@ -10,6 +10,8 @@
 #define HANDSHAKE_FAMILY_NAME		"handshake"
 #define HANDSHAKE_FAMILY_VERSION	1
 
+#define HANDSHAKE_SESSION_TAG_MAX_LEN	255
+
 enum handshake_handler_class {
 	HANDSHAKE_HANDLER_CLASS_NONE,
 	HANDSHAKE_HANDLER_CLASS_TLSHD,
@@ -59,6 +61,7 @@ enum {
 	HANDSHAKE_A_DONE_STATUS = 1,
 	HANDSHAKE_A_DONE_SOCKFD,
 	HANDSHAKE_A_DONE_REMOTE_AUTH,
+	HANDSHAKE_A_DONE_TAG,
 
 	__HANDSHAKE_A_DONE_MAX,
 	HANDSHAKE_A_DONE_MAX = (__HANDSHAKE_A_DONE_MAX - 1)
diff --git a/net/handshake/genl.c b/net/handshake/genl.c
index 26e3efec64ca..7150b32a54c4 100644
--- a/net/handshake/genl.c
+++ b/net/handshake/genl.c
@@ -18,10 +18,11 @@ static const struct nla_policy handshake_accept_nl_policy[HANDSHAKE_A_ACCEPT_HAN
 };
 
 /* HANDSHAKE_CMD_DONE - do */
-static const struct nla_policy handshake_done_nl_policy[HANDSHAKE_A_DONE_REMOTE_AUTH + 1] = {
+static const struct nla_policy handshake_done_nl_policy[HANDSHAKE_A_DONE_TAG + 1] = {
 	[HANDSHAKE_A_DONE_STATUS] = NLA_POLICY_MAX(NLA_U32, MAX_ERRNO),
 	[HANDSHAKE_A_DONE_SOCKFD] = { .type = NLA_S32, },
 	[HANDSHAKE_A_DONE_REMOTE_AUTH] = { .type = NLA_S32, },
+	[HANDSHAKE_A_DONE_TAG] = { .type = NLA_STRING, .len = HANDSHAKE_SESSION_TAG_MAX_LEN, },
 };
 
 /* Ops table for handshake */
@@ -37,7 +38,7 @@ static const struct genl_split_ops handshake_nl_ops[] = {
 		.cmd		= HANDSHAKE_CMD_DONE,
 		.doit		= handshake_nl_done_doit,
 		.policy		= handshake_done_nl_policy,
-		.maxattr	= HANDSHAKE_A_DONE_REMOTE_AUTH,
+		.maxattr	= HANDSHAKE_A_DONE_TAG,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
 };

-- 
2.56.0

