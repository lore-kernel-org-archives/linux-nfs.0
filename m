Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834583;
	b=4lSYf9YC5nKBUBz0IZUwgqkODmTjBaZJS+/WR+raC21qrIy+fwUqHD4v6F+yf2zZ9GDw
	 cgoQZiLMfFX+TuE2LgMlv5pkc31zbn3rka6j0nGVUoRD8unIEtU7czzsnfEKW6r190/XZ
	 EzOVov1xq1DcF3+7yweJuAYNOsMS9vbSBxVqCV3bvgpYiZMJ3Zr1E7+ZJ0EDHNWTifjOx
	 fBj2V+oBpWODa1Ri6kRwRVCnvpu06XoGzPxQNLfTotHhrSIQT31Q60VT3dpAiSKo63nSw
	 +74WkKwwjbgH1rSt8kz0OabxGHT0Rg6Rxwiv2gtz3W5ahw1NLxB/twVRvaHikZamCVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834583;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PhSSGoLQ9L1ZSfdOE1HyLp5ZN36Kom0ZzHsty+MiDDk=;
	b=l6aOjk2fid9P1YOdmyO7chPo8vDAi3WA2bF50Oft4LW8DcQ+SmiaKVvwZ6BfFu+hVodl
	 +GJMTH8DsC4CKnxyPvK+WniSLWu9TRBdlJiyUxspkj949WkDdTdqiLO3tTUUBDJC/KEEw
	 Q9IsPoYlzcxASQcbGhIpjPp8o7gR8s7KHK6nJXiUyRDXT0Bc7xoquKOtyhPZs/+ZmdDVe
	 y0ZkkfwEu4urKI1L7Dtac8ki8yq9djbm3Zivl9btBurMZl3KyBPF8flBLRxxUtnF4UkXC
	 QY5oJJSX/UEtwAjHd1i9KSSdokgOFaItyU++75DbMDcqeMk5F2vn2UwfllCKWN7dCsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJPQ8Qut;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB29460A261A;
	Wed,  9 Dec 2026 16:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJPQ8Qut
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796834583;
	b=s1qhXGdGRN1FY5kB9gMFYPhMDpxAMcwVM8DdaCqJpRJGJwPFjJLhO/VVuX7Q8NwEBkCU
	 LKJxwlaR4zqDPP3NFqkLMp3CCBceZwdKCyUC/AiOFM+5P5e4O3jMVPtbI0ucrAb7LnaXE
	 HSv0ny+FW0060I+SMXEnAbEnC75r+46XM54xAwZOfGRm1kleDUtj2bFhsgQ/KhVE/Wlr2
	 4MbN+sXDaB+v66J+jGbKhbfK77E2BkTpdpNS4QHBWdOlGI0AR4+vJmleP3WXkWjMaSKh4
	 l0p/tlf4M4WXvwzllNXQG02/VwGT28xi5xVuP2yPZxs7Y3gZtteFfvpRhYvM5LHV2vg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796834583;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PhSSGoLQ9L1ZSfdOE1HyLp5ZN36Kom0ZzHsty+MiDDk=;
	b=jjqgPznNRKn7U6ajknoj25qfZtbj7MK+XBm+lEhgUyZbN7dmrEb5Bs0bWw/JmYeL/yVk
	 1lz9XFSQMe7EXSFcfL50rfXZIZKuaqSjvWFxdbAKGGr7xYMluOoq7kr96kEBeKchw0nyV
	 a12o2fRODr/UHxn8qiUTxhHE5d9XioYPRjENqx1wO4Zv2IgF/+00e2+plf+gpWsA75o6Q
	 mWaf0NrxeAb3Msp/84bBEmNpllsWaJHI6awFGAYoWEg2VKtHBxFFQbP1fFXwAAY87WQyQ
	 vKl0U0b1TRePxb1c0K4a5WCJ2kkb749IvHSim+65HnZOD4Zfu62ZwvSwbmG6A/mcLAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 805031F00A10;
	Wed,  9 Dec 2026 16:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834583;
	bh=PhSSGoLQ9L1ZSfdOE1HyLp5ZN36Kom0ZzHsty+MiDDk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VJPQ8Qutu9KLFHniisXHrMef5dNBEGE9/4THd4ni9gIR8CcdCfrLeswe8YhzPegAU
	 xQBS+pNYHjT63HZiH1reil17ESaAg5MZKj/nU2ob1+zcSQ5jximEHFhVNALC0zqEAe
	 SBdejcw9jp+WOTykftJ3MTzpKadhhHxfLzv7TnykDCSihyB4RwYglVe+nSUB3pUtFA
	 4u12vlmnxhfT4mND89MmY3ayEbHeOX/vJfd4Wtlz2f/bxXHE2oGPgKA/dv2wmOGxQO
	 MIXe7tQ0BtHXD275ppDr7diWMfYgzkiYAU/hBsgZMnv9KMA3F6Vkx4bs1OX4JSVKdl
	 4RpPagMwoDbOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F237F51A75;
	Wed,  9 Dec 2026 16:42:59 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Wed, 09 Dec 2026 08:38:47 -0800
Subject: [PATCH v2 7/9] selftests: vfio: Run harness teardown on assertion
 failure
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
Message-Id: <20261209-selftest-teardown-from-anywhere-v2-7-fa01689bdf1a@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796834577; l=1281;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=Uls9YpztBtU+0GjY4o0Tr76DZPR0vBEFcCVStQbSHhM=;
 b=hrPMzCHcD5/NYy8O7gRaW7xqpMkl0HMr/6+cH5JsmMkWpVOHaYJwwwcygbAOQf7AWQ4acKyKr
 JzYdZzC9eujC4DrOoOIVoSZGl2qPpplm2nRqR6M4rDhpcwXkOHj8QGI
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

VFIO selftests use the kselftest harness with fixture teardown callbacks
that clean up VFIO devices, drivers, and IOMMU state. When a VFIO
assertion macro fails, it currently calls exit() directly and skips
fixture teardown. As an example, an assertion failure in
vfio_pci_driver_test.c skips removing the PCI driver and tearing down
regions.

Use the harness exit helper so that active fixture teardown runs on
assertion failure, while any non-harness callers continue to exit
directly.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 tools/testing/selftests/vfio/lib/include/libvfio/assert.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/assert.h b/tools/testing/selftests/vfio/lib/include/libvfio/assert.h
index 9fff88f6e4e18..9aa94feed4223 100644
--- a/tools/testing/selftests/vfio/lib/include/libvfio/assert.h
+++ b/tools/testing/selftests/vfio/lib/include/libvfio/assert.h
@@ -12,7 +12,7 @@
 #define VFIO_LOG_AND_EXIT(...) do {		\
 	fprintf(stderr, "  " __VA_ARGS__);	\
 	fprintf(stderr, "\n");			\
-	exit(KSFT_FAIL);			\
+	test_harness_exit(KSFT_FAIL);		\
 } while (0)
 
 #define VFIO_ASSERT_OP(_lhs, _rhs, _op, ...) do {				\

-- 
2.56.1.987.g2ec0ab4260-goog


