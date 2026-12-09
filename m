Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834583;
	b=1WHFoXcdgfUp3GTXLNDGUfb+es1u3hCYrwAbMKJhyBcBgdHXmQbQmJ5g9IaAFpVmFyYS
	 ZaUmE0WtdM/wTp71R9vSlQmfI3Lu56fH7DeNDSnbuXuDTjEhw03WZeDIx91q7fnn0HMVS
	 /ra2GLG2Hwsjd5DyXj/nzExmcPlnv80EKt+QmGXXzaS0jEYsp/wmwADAB46ngtCEsPbyc
	 LERg+ep5P12Xpb8sZqm41sJinZTy0g60Fv68iVPVzDOrQdO2rqv5AjAXAz4gQEUVFE/6g
	 Bn7DfyyleQjr94E2m/gEmCycu1MbvbBbCsBn6VogyU6UdIRHwND60cULIcWevx1YN6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834583;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GddJSKm4oqRliFi6oeP8i80P+HAzBKBv6tUrvuqy0b4=;
	b=RNC5LaX+Z8WpDdjVjZCHsL7+Ieqnc1BiJTW5APa+jrxge8qWabl4tSR05/dNLweRC+Wp
	 W/mKOIqypXlUzJnl/F+ksuZmbduacx8NrnuOcHkwCrT9uhfBsvtZgWqWdv0x+5tiM/7wN
	 bCsIgXyO/JtoK7giTCsBNAyqtMyKRrzEDIOy1Gx6ym9PADzwKTIkvxqxVq6OyG2IHZLud
	 Ojuc3cjQCuBCY9cxKoo8BeYfOiMifAzxK5f6ylix2nzhd9a4tMeYoGu0wjkeB0m3IrJDp
	 DE3QuPjFNDyCkY6qQClUhmg4YdMuZS7e7MibW9VQVut9+leThTchXPwZo9Rw9L2Errg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejufSaig;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C32606A682;
	Wed,  9 Dec 2026 16:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejufSaig
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796834583;
	b=rOjwq+jeZGZOW6oVc+osiLq3VbSCROVG7Vt5ghYT8o43lxj4p3FagC6NivrgizVCle9t
	 7RFE77oZT5nZ4dsiqwTVBZx5SrlFpFSsAavZkp+K64LkdV6oI1kZfKXAj89dKMt1edUev
	 bSfpCroNmybNrg9fSkVVbqaZWl6IQXablYXs9yVQtUpMJPnFK2TfTplKsE3HOM5yt70Eo
	 Bc3sG2wUktTchs7j93/TanfQiwceDJEMvRdWt8jXX9eYaMfuLB+XdtPRennbgScSaISa3
	 B4fAXIK4cQQxlIE/+j878URik2CG13Xdj63vu49+DLVf/sVJbNZ0qxfLzKYTYAWTGTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796834583;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GddJSKm4oqRliFi6oeP8i80P+HAzBKBv6tUrvuqy0b4=;
	b=kEMCA0N+v1a7HXHocVW0YEAA6vXH9+eFUjttahDbS5HgXeYUtC3q6w9kij7dgTuEnSQ2
	 g+fIGVdTJC6TxFppxYeAv/bsHJRc0IwKTfa3iJ2shiqiXne0kWgIQgoUeU9XH+eGgQMaH
	 mcwB9Bk7awIZuzZqv8qTixjEMUPsoNrdSqkKIpA7rT0RvpL3w6h+6K/ikx4PyC691QT7L
	 fvbtfaBkpzSpFsm1Xqud4AUIuxKqBxCG+YqWK+xqcYNykBFm4zDVgm8E/euTdtW2zQzSU
	 VoLHNhlXcFEqXx5mwtpt4Uj94GX1gKBYwKNYB1WhbEKx5/tVU3KbVnQHh3g2Q69iHmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 846651F00A12;
	Wed,  9 Dec 2026 16:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834583;
	bh=GddJSKm4oqRliFi6oeP8i80P+HAzBKBv6tUrvuqy0b4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ejufSaigCpv1E9vRoghHe+didTG8+dFmhj+GSNNdyQqpAHWdg4M+FYOERgx358qMx
	 s6PJ5vBFoVaVO6fNlrbB5LKhZIKiZcBN7UUWkTaez+1Sq8TRWKMOegV5EvaxknxqUf
	 fJx9Ix0YTy5p+DncENQYdAVy3KnJZ7LNrNDUNupSwCo0uuMqknd1aYXvJOmDg4L174
	 1JhCxiSytB5R1fsWQpYiUjCCnzfMVdlvgm3DXJ/kx+/fdopw6bW3gQZ4eu16sgCMAn
	 Ov/DRahohToYRpj3k1jmHT3JHGIlblSP469SL5/xbmcLiYoAD4LBdvbt9bmc2djcSI
	 4yPtPQEgtWdpg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C45051A79;
	Wed,  9 Dec 2026 16:43:00 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Wed, 09 Dec 2026 08:38:48 -0800
Subject: [PATCH v2 8/9] selftests: net: af_unix: Run fixture teardown on
 early XFAIL exit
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
Message-Id: <20261209-selftest-teardown-from-anywhere-v2-8-fa01689bdf1a@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796834577; l=1161;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=YgHmtdxzXHwBZ96zfJawrXB44SlXtWGhp9MvWd8SDRk=;
 b=YTy0VIVpzGks5Pg/yMFuaYLY7/rU2C2C10HYImWXhKGKRn82aBCXvwl2dzXVaQD897M95Im0f
 wlStQEJVwktBZH/vLeUrZHCv5+aw+WHeAsPoUGDtKqIQKz/gyzTmf08
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

Calling exit() directly inside a fixture test bypasses in-child fixture
teardown. As an example, in unix_connreset.c, the datagram variant
always takes the early XFAIL exit path, skipping fixture teardown and
leaking the temporary Unix socket file on disk.

Use the harness exit helper so the socket fixture is torn down before
exiting with XFAIL.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 tools/testing/selftests/net/af_unix/unix_connreset.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/af_unix/unix_connreset.c b/tools/testing/selftests/net/af_unix/unix_connreset.c
index 08c1de8f5a98f..2f37157448a48 100644
--- a/tools/testing/selftests/net/af_unix/unix_connreset.c
+++ b/tools/testing/selftests/net/af_unix/unix_connreset.c
@@ -164,7 +164,7 @@ TEST_F(unix_sock, reset_closed_embryo)
 		snprintf(_metadata->results->reason,
 			 sizeof(_metadata->results->reason),
 			 "Test only applies to SOCK_STREAM and SOCK_SEQPACKET");
-		exit(KSFT_XFAIL);
+		test_harness_exit(KSFT_XFAIL);
 	}
 
 	/* Close server without accept()ing */

-- 
2.56.1.987.g2ec0ab4260-goog


