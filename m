Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834584;
	b=qz7VMbKFWMglXDv9qkUxYy7evm8fEZ72by7f8SfSWx88gzod1G0cwl6cryicct8tswxv
	 HRsotOu51HbX2s1is+1k173Bvwm+LITc2SqOu7fUF2FN2vTCfC98e91ZQuv9dpcD/tg4d
	 wOFyz7AQOclhREwmpnYtz256LOFULLGUqgwvDII26mYbEJabJGdioC1w1IF+mznj9nOWd
	 8eXZdqzXHdJRU+bhYXp+T/LWFD+NNAeJPbx2xZ/0cuzAucJ5w5DMdk3GeXMSqmH/rVlv3
	 2NPfiGi7a//8JZPKIMTimYs8PKbGS11yfBmJ9fHJzkuBaS+2ClKDV+K3PFAdng6+ntQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834584;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h9apY09B9SoxsfLU/4CBlaw03SBNWDmKl8sxMzmB+LI=;
	b=gMNunkqMkdubVwCZ8kfIuON/nwE1VVVHe1vfi9gaL88Bi54z2QHAVag/LGzb4/wrri1D
	 k6Jgk0BIZ+kysHjLAW9VtJT2h5sGukPq/doyIkGnxmgJZdE//i3dQ6Rf2VVLOZsPybkRy
	 CBCkNQWH89/z5N6r5ZWlpOp7O+Kg1D3F2WiU+SXPbpKHQp8VpF5xnDepBkth3ezw+dXn3
	 H4iVt9lCvja39M4oNB7rLTt7mLOfdQfTULXrqJwA022JhCQlsrFhR6DuGLR+zK1yAhGE4
	 czhQKqcAI9j6KLBhlDeXX4tLD1fIF+ppaq2zVufE/kWPtVtti6Tb9LhAoYQDOPcx7VQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COIu+AHw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F4FA60A2630;
	Wed,  9 Dec 2026 16:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COIu+AHw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796834584;
	b=EOhsiPXXZD7MwBALbJ3VtloyRM/j5hxrfZJVteBfkHiqBFLCIPlyz95RZzw6fSAKkpzF
	 4g3hYK+H4ZGVyZ37EooqSDs+Bk/l0wPraTRik826cwaJxpPblgGSTT1hr2vzg3DCovLyJ
	 YCBKJ+2VRja9wawKoz5cToO5RauN3H9gmzm7sLhMlntaBb5AkEEAKCmHp2t9YyQ485PCd
	 XombZA8ByZgRFGVVKgAweago1+zeJWkSNe+ocriqSvW6xH2E36iDSpVmdnVYb2yg94uS8
	 G0aXUDX60Eg6AjJodlAq7E4+1ERaWnMxyLE1B56SzA6Kg4U34zrjV6xxlG81Zq3zueA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796834584;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h9apY09B9SoxsfLU/4CBlaw03SBNWDmKl8sxMzmB+LI=;
	b=tN6vZjzQ9jU2G7aNBkRgulbWp3Q/Mr3JbB3bJLNx4CfgQ3o9DENQoSYrTd0JNDY5M968
	 VgypPhtx1ac17aTKaGUpI6GAx559KVwdoc0PwBwtTnZjthYzldcAerTWPta79k1s7FJKt
	 4a8sA+9w83Bh2uXeUypmmuR7Ppbxtck/Q9xnKZwGhE4H4PBfHltTNoJefj7Gvacmbtfak
	 Ti0TDe1wKVPShspg6mHzUb4RN88/XU3SS4uCihqCaRKETUQ2yoR3bbjOnYH6ToauZg5oo
	 XV/5+RYKBZo+6mjQ00uJTfWcAxNUnS6sIBtvbKuPMp1HWadwbv6p6GjLHYbTVMIgz5w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9CE141F00A11;
	Wed,  9 Dec 2026 16:43:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834584;
	bh=h9apY09B9SoxsfLU/4CBlaw03SBNWDmKl8sxMzmB+LI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=COIu+AHwPvQnKI59VClST/rzlYBgS88YkqBoO/1VeGM8qLaSXwu+5o1kzoXc9kHc+
	 f3PN2b1QPmpVGeftLYcBsa0RGYqCilrFfn088P26hBZg5a1VP3XNpnJ+2tu0fwL8M0
	 UoeKNNOQDtNV3m7ZjwhVL/ph3zKLL2DdnnXoLIKOydiUTWm2KYWZxgwX/tF2zEKu9x
	 vGgFGMwFdVW3B7KpDDmqLWw/N9tFiBhuMWWDGKAal9icCsSMstgsGPqi0OR/whK/1G
	 Yc3Yn/q3KTI2i1QGBuaRwcvrk0FiYaMve04pVntXr6cIcYxtJBD/OMEDSPCkeu0QNn
	 YTsWs/f/y88Cw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5A58A51A7D;
	Wed,  9 Dec 2026 16:43:00 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Wed, 09 Dec 2026 08:38:49 -0800
Subject: [PATCH v2 9/9] selftests: nfsd: Run fixture teardown on fatal
 helper exit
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
Message-Id: <20261209-selftest-teardown-from-anywhere-v2-9-fa01689bdf1a@google.com>
References: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>
In-Reply-To: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>
To: Shuah Khan <shuah@kernel.org>, Kees Cook <kees@kernel.org>, 
 Andy Lutomirski <luto@amacapital.net>, Will Drewry <wad@chromium.org>, 
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Peter Zijlstra <peterz@infradead.org>, Darren Hart <dvhart@infradead.org>, 
 Davidlohr Bueso <dave@stgolabs.net>, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, 
 David Matlack <dmatlack@google.com>, Alex Williamson <alex@shazbot.org>, 
 Kuniyuki Iwashima <kuniyu@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kvm@vger.kernel.org, netdev@vger.kernel.org, linux-nfs@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
 Ackerley Tng <ackerleytng@google.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796834577; l=1133;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=oysUpHYK/6wovpz/gWBFS0SU3XPT67hy1weM4BjeMaE=;
 b=HGgTAXFJtAYBx3MutY19EkuLeG5jYKIYqP+mcIRTAn77R7UA0O5MtuMG5uujeZQJVSn66WkSM
 zzY3ruiKE0wDr/P/me1Dfa8i4UxXzMi8/TPFtwMvGm1dAi2gUA7f111
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

Calling exit() directly from a fatal error helper inside a fixture test
bypasses in-child fixture teardown. As an example, in
nfsd_netlink_listener.c, hitting the fatal helper skips fixture teardown,
leaving active listeners and threads pinning the test network namespace
and leaving the userspace rpcbind daemon running.

Use the harness exit helper so the active fixture is torn down before
exiting.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 tools/testing/selftests/nfsd/nfsd_netlink_listener.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/nfsd/nfsd_netlink_listener.c b/tools/testing/selftests/nfsd/nfsd_netlink_listener.c
index bef7e8b1ee71c..c708987db2942 100644
--- a/tools/testing/selftests/nfsd/nfsd_netlink_listener.c
+++ b/tools/testing/selftests/nfsd/nfsd_netlink_listener.c
@@ -63,7 +63,7 @@ static char last_extack[128];
 static void die(const char *msg)
 {
 	perror(msg);
-	exit(1);
+	test_harness_exit(1);
 }
 
 /* ------------------- minimal generic-netlink plumbing ------------------- */

-- 
2.56.1.987.g2ec0ab4260-goog


