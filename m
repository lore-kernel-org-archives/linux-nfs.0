Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834583;
	b=E7odzTJqzWksT/iTQJjMihZQrelpYpU/W/aZGXuUeibYyaPMEWGeSN/x89gB0vzra7KD
	 j5K1JSWEUYeeKwSoslBWl5xi4RUWbmCVGIggHS1K0iEy6XPfOxZ4G5SMRB6RZw7Td9GxF
	 WmTcPtVjlz3QOIlu6vinysRZJvHz9Pg5u0ZhGCTOSzg4JOT+JncDl4bhVMYtGBpc4yAhY
	 8Jz6kBLXJ6i8k6ZrCR9FW4PqlN5TkDN6hqX+NQFt7Vz869Sf0BalztLMnGlu8ysQcmoUM
	 fFTfZ6lR/CRx2J3u/cO1AyDe+LJmRlDCGMdGCST99ao0VHzyKnaBBkF8v2JAaPbPVbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834583;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FBHBDxcAZv3tvVyUVCQVuzc9OnD1d/omTSvz+wMsP34=;
	b=fpD4lCFmBvLsWzKMbZ2BWVOYbAPuEjNTtGJ0CEx2pLRA8+a7arT2m4GTBN3B+0pR7ydS
	 nhi+tsfzmL4WkEHZvqU3OhxVSrRcGn0nOT2cHw8jj0LSDsc2oWx+bGMAvsemWPeuv/zUU
	 ZMfS0cV41Ic9OzDiiu6wx6bO4gX6ANA3jeykQsmN3yVjemAaq/x3ixhSkKR9AMJJQXO/8
	 i79FdNGxuTE0oYpnLZgLJh6iNQe+8aZrPUVxUKOGJnu/+Yl4VTfDMyvxtQWYYdrpw6j2+
	 HqFq+UyCAq67y9b3xno4xIVjlN/J4zX0voNKdGR57edb9LPaIm3wYDaTF+lspY886Xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcRhfrK8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A01360A2605;
	Wed,  9 Dec 2026 16:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcRhfrK8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796834583;
	b=GUPNoXkkpBovGhbs7RmRGFxJi/T+v2WCQ2lF1HgPqnkid8VlNJTbFuK2hE0sJNgPPDRz
	 B+AsAIkI2JsxfjBHTIlxu9Sfy6stQbMjtSv/db9s3gFYflKff2n9WZV4inqH04cRTSlop
	 ntcCWYXnPSCjEIoMmuiLpcspjzAf2iuVTdp7zxNGf15Q0iH+tcF9fVKOQCTT/DoknYvcj
	 625O1JsXjAaXS69D75pBOpHrEHkIA3o3PTlswPeGGQMfIdHZmDyPpHAjIKXdD2RzbVaJE
	 kd50nimPZBghBsWoT6PRAZ/brYX/tuXSkvk5XU6F7pqKLRJaxtJrKFREK2yI7e3fUWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796834583;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FBHBDxcAZv3tvVyUVCQVuzc9OnD1d/omTSvz+wMsP34=;
	b=BrHNonj2WeQlenhLOaq1RgJoOFCqo1TdnoRKSmCqV9v2rs573eKiTXUaz8JcrlqYz8Kr
	 4IVfZACWgb3zV9+BdLNaaG9d5IsaSAnhPmVBcykFE5Ez4QuXTLHg2OerMQtIjWpe9W9Ee
	 RfFq4rdonEnRHUGzhR6VhYf3zDZJ1E7q3QhtVHMAVixSwr5nku3RlqhNnaJNg19EYxcjV
	 U+T42/XReRgR7u3qVlODMYT6JNfda4jC3W0XXHAcYJH4OV2eTO99DnwC+a0FKhLzzrGyj
	 Y6UxxZ4y3XsuEP+AztKoS5Ncm1NVqEg7/35dEAszbZTq5MJM4G8inamZfKfVOC3m+oA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 58CA21F00A07;
	Wed,  9 Dec 2026 16:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834583;
	bh=FBHBDxcAZv3tvVyUVCQVuzc9OnD1d/omTSvz+wMsP34=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UcRhfrK841i9+/uHpQqlyCPc6EFAwPlR0+jGp6oBCWkByjFYHx96Dftqyl/mWxs3p
	 kcv26ddMJk2sLSuISblah9aXmn6FWWEMLtPKtgA6uqgupX8/mPY6YkmtlIlDyOwCem
	 btZLxXHcK/0Gt+U9nqKXbPLMAmqN6r3WkKYMBx1FEuN1UOzGOpeAqpQYBXeFatp12d
	 Hxv5aBIrWisy21GDgECo53uqVYtpyrkAun5BSkkBdeLVWhV20b5LfVNAJhspL3Uf3H
	 L5RIQy+YQgZMag1cxDKmQpF+DbrLCJAX1/G890Iv8fupaK0c2U4pK2p7lmF0JA6IIk
	 ym+Ct2PYVmD4w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C22B551A71;
	Wed,  9 Dec 2026 16:42:59 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Wed, 09 Dec 2026 08:38:46 -0800
Subject: [PATCH v2 6/9] selftests: KVM: Run harness teardown on assertion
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
Message-Id: <20261209-selftest-teardown-from-anywhere-v2-6-fa01689bdf1a@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796834577; l=1646;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=Q9iYXOj6N7lcGAXi3yhbRxe4i2M8ckqmrMlSiUukyD0=;
 b=SmMvkfoKYkqlzR8mEVNeeVA7aDcuoLCJ06QF8QRe2NPtpCNSPA4xSt2hHXvpV8FwuEy4tvgpu
 2iD4iCvgMGjA1WvvJOhI13DDZ6Hr5N8MH79kHT3ixSJzFSB98rbc798
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

KVM selftests that use the kselftest harness currently skip fixture
teardown when a KVM assertion fails because the assertion handler exits
directly via exit(). As an example, an assertion failure in
guest_memfd_conversions_test.c skips fixture teardown and does not free
the VM through its teardown path.

Use the harness exit helper so that tests linked with the kselftest
harness run their active fixture teardown before exiting, while
standalone KVM selftests continue to exit directly.

Verified with a minimal harness test linked against KVM's assert object:

  FIXTURE(kvm_teardown) {};
  FIXTURE_SETUP(kvm_teardown) {}
  FIXTURE_TEARDOWN(kvm_teardown) { printf("FIXTURE_TEARDOWN ran\n"); }
  TEST_F(kvm_teardown, assert_fail) { TEST_ASSERT(false, "forced"); }
  TEST_HARNESS_MAIN

With this change, "FIXTURE_TEARDOWN ran" is printed right after the
assertion failure output before the harness reports the test failure.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 tools/testing/selftests/kvm/lib/assert.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/kvm/lib/assert.c b/tools/testing/selftests/kvm/lib/assert.c
index 3e353ac39eeb7..79b6dfb103be6 100644
--- a/tools/testing/selftests/kvm/lib/assert.c
+++ b/tools/testing/selftests/kvm/lib/assert.c
@@ -89,9 +89,9 @@ test_assert(bool exp, const char *exp_str,
 
 		if (errno == EACCES) {
 			print_skip("Access denied - Exiting");
-			exit(KSFT_SKIP);
+			test_harness_exit(KSFT_SKIP);
 		}
-		exit(254);
+		test_harness_exit(254);
 	}
 
 	return;

-- 
2.56.1.987.g2ec0ab4260-goog


