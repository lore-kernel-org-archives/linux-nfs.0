Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834583;
	b=E2cNehCFMReBiK+5eqIkht8Rymcwd1rN42tyla6zWninMBIebm35Kd/rrtdtQHl+3Oib
	 DbPBJKJCZOxJ7pN175WPZeMUlic+YplHN9g3kYaxyZ+wa9LnyzzLOVVcEFYT9blA0wjWm
	 BiIxE3FF75sxdi8NXewMTtv0J40CTJA12vIXbMUi/2sG3/d6w3j+FGbuGlauMA8YjMpxr
	 8H6jmyazz0zoo5o6fHWiEBi4xHoS31mCRazCYoaczjMH2/QgqxlQnQk6XUxDyeoeu6hiC
	 Wv0W1AtViGz7FtsbzCgN2gPFnLs7NYGRJ/l39PhBsKeLqXNZQVXwS1SkRJG1lOAC+Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834583;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xClH9MKMNJwDQNpOpKC/cb30SEdS7BBm/JNSfzK8p5U=;
	b=YpF1qIOhuqc0KCRx1MHkLiPRVL9B2miDw83RrJ7uuldprL+94/JDPg5p5eb2GCLnjJ1Q
	 VSQFSW3E+WGTpYr5SFLuMEN6tX49Fu160j7UBSlNozXjEDgTGvT0PDKHR6re+kPkfr7a2
	 L5FcCYn2FgG+NRd6H7DNY3Bn2u5PoRgZv59GMGSEOcquDdwe9MngxQEwcZMs2bJBXdPYY
	 nkDWewj4RKcHhd7fPZQGL/NHU81UN0mUddwyy1EQIdK9Y1O7tN/OTPdYRkG+04rrUUu9k
	 YU9Wpr1H121nJ+KRIrmX+RWY1i/vH/u/mwgOMDIkTKIqQRuUU/XS/y+Ls/hDoSMgHLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i8ZJwou+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B996606A6A6;
	Wed,  9 Dec 2026 16:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i8ZJwou+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796834583;
	b=n6VIPi0vdUwGSn+SvCUfVu9IW0m0Mn10JeZerU68ZwvRg9cDrTS2uloIIbNVj0ygZYZk
	 lftgDsO+R4Bf0D7xunWvFvTikRquoEpfgZem45S+T/5Xjx+Z8G7/TgXUR0/J/huuDfqIh
	 AjpQyB5iE/DajDRdcNyRWtHucPw4TTAVabADCaI3R2VD+uRQ/RSo89A1EIAiqhl4XlcVB
	 4ArFGw5N0XJ8XVIHVltcmVGlY3Ygs5SNLgcGlIOYmaRq3rcHjE3ob/FgQWW21clh9OFy/
	 toqpVgHTzsbLQHWAS+8hhKPbYPIhxEtR53Fo0pTohA32dwvubScPmMCIi5pLXFiJSfw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796834583;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xClH9MKMNJwDQNpOpKC/cb30SEdS7BBm/JNSfzK8p5U=;
	b=y53HTWSlqH70dzfOpLHrcCSEpoUmjAUZMEroQwR2F4MJWq4sUrR3AvvQpU2o8If5+K3z
	 FVpiUS5aPiGDbxEyXhAepuC2EiCtoIIUcC+99XWIxF3HLVJEMRno6oREWM5pXFi8ZuCCJ
	 f+g9S6qIqRJTSNYx1qKEF3gAWhO/SEuBNNVy71mZk4b5bXG2ZWJVsnEFMCAJ4hifMJ9JU
	 exNfVXhqy+VulHhxmX30N6WAwrN1n/1GVOwqxWxdR59JdHwNRUB9/b6HZUc9i3oZPvrwG
	 u4bNpZAV4Vvk8C2/OyIDZlTN/r0TxZdNnDSlFB6kn54j6+fXbRx5tNRGhXYH4Ab5yrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 532311F0092B;
	Wed,  9 Dec 2026 16:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834583;
	bh=xClH9MKMNJwDQNpOpKC/cb30SEdS7BBm/JNSfzK8p5U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=i8ZJwou+985uGS1H6G4O3fXPmioMNl/qTTrmoQRVoeUbdVYDSr76hbGEcgyr+U0s3
	 9DpyowAAbXwWzZw3eBCXEV/u0K4Ox1R+J6cYYcOYCeVMlPZEkizZxih4hNN49CxxlJ
	 xY0u96ZNpyG3bCCbV+7ol74y0zKRyCC0efs28N71BDP/PM2NlqdtFR+nGzsmosyrBp
	 dM2mWV8lRDyrCdux2MQeLbKvkS2VLyu1+DL70P5M8tp7r3d4JAJ2Cgrq7ciTTHqQlo
	 mzU/E5IoH/0uCQzrIVlLvYk8MDzFxfIacP18LnlOAxyteMa28fHDbWUUQv6pN2gxXS
	 avO14xUeAiN1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 90F6651A6D;
	Wed,  9 Dec 2026 16:42:59 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Wed, 09 Dec 2026 08:38:45 -0800
Subject: [PATCH v2 5/9] selftests: kselftest: Run harness teardown on
 ksft_exit_*()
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
Message-Id: <20261209-selftest-teardown-from-anywhere-v2-5-fa01689bdf1a@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796834577; l=2213;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=2fNsBNPcdJUCaJ1nrZzLqC/2AD9x3Dk3TUPV7/+0h7M=;
 b=/G+Mq6lG0hpYqvw7Z2XY7A113H7M4FbIiyFNWNWbLJvDvwVd7TOgzSxC/eCSlenPLCV75ADat
 /USqfOpuojbAFvuySTLDGkbv08NioBw4Idgy1rFaU4wYpFo+mRGV5UX
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

Some harness tests call the low-level kselftest exit helpers inside
fixture test bodies or requirement checks. Calling exit() directly from
those helpers bypasses in-child fixture teardown.

Route the low-level exit helpers through the harness exit helper so
that active fixture teardown runs when a test is executing under the
selftest harness, while non-harness tests continue to exit directly.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 tools/testing/selftests/kselftest.h | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/kselftest.h b/tools/testing/selftests/kselftest.h
index 093f6c2648f4e..3428c2543f127 100644
--- a/tools/testing/selftests/kselftest.h
+++ b/tools/testing/selftests/kselftest.h
@@ -397,13 +397,13 @@ static inline __noreturn void test_harness_exit(int exit_code)
 static inline __noreturn void ksft_exit_pass(void)
 {
 	ksft_print_cnts();
-	exit(KSFT_PASS);
+	test_harness_exit(KSFT_PASS);
 }
 
 static inline __noreturn void ksft_exit_fail(void)
 {
 	ksft_print_cnts();
-	exit(KSFT_FAIL);
+	test_harness_exit(KSFT_FAIL);
 }
 
 /**
@@ -440,7 +440,7 @@ static inline __noreturn __printf(1, 2) void ksft_exit_fail_msg(const char *msg,
 	va_end(args);
 
 	ksft_print_cnts();
-	exit(KSFT_FAIL);
+	test_harness_exit(KSFT_FAIL);
 }
 
 static inline __noreturn void ksft_exit_fail_perror(const char *msg)
@@ -451,13 +451,13 @@ static inline __noreturn void ksft_exit_fail_perror(const char *msg)
 static inline __noreturn void ksft_exit_xfail(void)
 {
 	ksft_print_cnts();
-	exit(KSFT_XFAIL);
+	test_harness_exit(KSFT_XFAIL);
 }
 
 static inline __noreturn void ksft_exit_xpass(void)
 {
 	ksft_print_cnts();
-	exit(KSFT_XPASS);
+	test_harness_exit(KSFT_XPASS);
 }
 
 static inline __noreturn __printf(1, 2) void ksft_exit_skip(const char *msg, ...)
@@ -486,7 +486,7 @@ static inline __noreturn __printf(1, 2) void ksft_exit_skip(const char *msg, ...
 	}
 	if (ksft_test_num())
 		ksft_print_cnts();
-	exit(KSFT_SKIP);
+	test_harness_exit(KSFT_SKIP);
 }
 
 static inline int ksft_min_kernel_version(unsigned int min_major,

-- 
2.56.1.987.g2ec0ab4260-goog


