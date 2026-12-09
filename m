Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834581;
	b=iPuFEZ0e1uuXUh78Z/L09XCk/9hxdHVKd/Jaxakex8/0VrXT9NJqAsimbqjCz50wmiGR
	 SpSdOghDJEC6VvOhBmqDhpBZTd0EW4R9RXCKCo9htg1aJ13gr/s4P9BPIl59oYVmCltsC
	 +8QJSKTz3U78qEQhg9kdBS4GFqU/Wr2RyVswX9AbMd20gBApG6gKF9oH7rp7JAooeiGFc
	 6OBViZpM5BTi5ai6q7i4Vju5m9rOvOwmTv/qF2ApgCDxUaEsfUI1S2PdhWCwtQv6rHmf4
	 FwYZCmd5Q/nISGeJyqOoUdYoHRuJY1kSikuaXC8Q+6Y2CGOfX/2IQmR/IAnpG3YwAKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834581;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=C0xmlbv3GDDgTTQ0py4C3EHX0uwMXRVZl8GK4WkffMg=;
	b=15mM/TYKGIeH3L1IUf14TMcttoEDoVMC9GcIpPLYJI7QRQDbWdO1lwXa/nm4XARjtQOk
	 2z560Cni6H8GaSt+y3EjZxSZaradxniuGMGdtcR6TULq38xV3TlvpT4F3NDypKNrNHWts
	 3VQdmT2OuTnvwfUq8fyzDM7795Kxdyb4eAjld260D6qY/WN0AjxHLZLEJStoyFi/47veg
	 oa9QhmD7ZWvlmuB0UByJKnc+yBnkSQ1TNT+J0FtkCwAJN3xqDwWZ0pF5FP94+YXV18K4c
	 hZCxQvXektaW3gBt+EJMWcUB5gDQ985oR2flo4y/U0zAeteRm+eJRvn808chRGSRcqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dE4DGd6b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF8F606A32F;
	Wed,  9 Dec 2026 16:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dE4DGd6b
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796834580;
	b=VZoGDDB80BZ7Eumsed9DUVpZ/KXAzg6HY24AWzR5KfIoFCBB2vrFR1r9ttzPFkiFj0x3
	 lgf8ETVRyBmOUESdEfqIMy8Q3dW3Tdm01MtJP6xTyt96ODZl6wkwj81SybNPQtV3RooJw
	 EL4+S4nPGdkN3/c35pCePgq9Oo+kEBaPLydO/wzHBG8sdDyF45khLBwzLyqpa1N10WO1K
	 yXJTzuX3c/v7d7MWsQ/5cCWqnTJMCXhbqc65uFMtnI32uxC5zZwdFpZPlhkXPcmtPd78r
	 eWQFfBbxemFbQK19BkX7+CGtJxfbNoB2QUIyOr6f5gslhz6eoulAkjRyk64w9fGIBeg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796834580;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=C0xmlbv3GDDgTTQ0py4C3EHX0uwMXRVZl8GK4WkffMg=;
	b=fEpvlLbio0vVsz5qKEGODOCq1tu5SviIcqlESiW9eXqHR0vcLouw/4qg4lkG7zMdVXJJ
	 TLTUVI+i41Mq5qFbBF8JOSXMZftMrwPZ2INXxGpRj0B1/AJmbF9ygrpqtSVHY7fybqW6G
	 9ZyqdxSsgvruJN3N7oHQzPiep74VYihNXuAN5gAtxBnYrT7JFrhgJKhuLBp1jYb+FFOYQ
	 CGDrFYaoi51qScR2xGBM9VTY3th7ljlBrdH9u0d/aJH9fUtttuN0pr2esrsnhOBsOi/Gn
	 oz2liw+qdYiWQx8y5BQwYUaJZcQ39VZw1Og8hpeHg5chRc8AAJQDA034JfuLpIHw2rw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E063B1F00A04;
	Wed,  9 Dec 2026 16:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834580;
	bh=C0xmlbv3GDDgTTQ0py4C3EHX0uwMXRVZl8GK4WkffMg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dE4DGd6bmi8nocd5+DZfAdvq+AvFAwhBrZ5lHXFqhOKqLtZP7eIHeCnXNWQv4r6yw
	 PTM+wxRehwOuArlWEmcWVfjyGyqwWM9ulsyKwBccwfUDeKgjKK+Nd/BjQfr193L0VZ
	 JAuBHOV8QmGjZm/Lu2F6s3KJtTfvRGq6QfbSDWA0qQTYkezD+7bhN7EDfTrhzaFlQ7
	 W0DVG1HELT+jamTrLruApZZGN6rSgtKOVUfslvRSIOONOmmN/JnMID/Rg3p4q5XJ2L
	 qEMvV7CDuxM6NRBgQifPVqxZT3tx9a7zGMg6jFqB9oBawJ1OX7xlI7RmaXtO7mgVOn
	 sQhdAcp/ba+hA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 02F8951A61;
	Wed,  9 Dec 2026 16:42:59 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Wed, 09 Dec 2026 08:38:42 -0800
Subject: [PATCH v2 2/9] selftests: binderfs: Drop test metadata plumbing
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
Message-Id: <20261209-selftest-teardown-from-anywhere-v2-2-fa01689bdf1a@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796834577; l=4155;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=cjstklsOQ3rvE5AiWpqZWbO0lEAbs7a++SLhbs8WHnI=;
 b=npMj4r8CjDPgb3oeetQioyRRUSiRG855LkSnFswwiE+1i2+gbpKRTuqAM7/gVI1H3Xba4+/9d
 AbySd3FUbSZCfxnOtUqXybKjtaDNmfAtbcVLO+z5brE/qD4ymf/YTkm
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit

From: Ackerley Tng <ackerleytng@google.com>

Now that the selftest harness tracks the active test metadata globally,
helper functions and worker threads no longer need the test metadata
pointer passed through function arguments or stashed in a separate
global variable.

Remove the now-unused thread metadata workaround (which otherwise
triggers an unused variable warning under -Wall) and drop the
unnecessary metadata parameters from the test helpers.

No functional change intended.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 .../selftests/filesystems/binderfs/binderfs_test.c | 27 ++++++++++------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/tools/testing/selftests/filesystems/binderfs/binderfs_test.c b/tools/testing/selftests/filesystems/binderfs/binderfs_test.c
index cd82c89f558fd..93619cb2dff3d 100644
--- a/tools/testing/selftests/filesystems/binderfs/binderfs_test.c
+++ b/tools/testing/selftests/filesystems/binderfs/binderfs_test.c
@@ -36,7 +36,7 @@
 		fd = -EBADF;        \
 	}
 
-static void change_mountns(struct __test_metadata *_metadata)
+static void change_mountns(void)
 {
 	int ret;
 
@@ -53,7 +53,7 @@ static void change_mountns(struct __test_metadata *_metadata)
 	}
 }
 
-static int __do_binderfs_test(struct __test_metadata *_metadata)
+static int __do_binderfs_test(void)
 {
 	int fd, ret, saved_errno, result = 1;
 	size_t len;
@@ -68,7 +68,7 @@ static int __do_binderfs_test(struct __test_metadata *_metadata)
 		"transaction_report",
 	};
 
-	change_mountns(_metadata);
+	change_mountns();
 
 	EXPECT_NE(mkdtemp(binderfs_mntpt), NULL) {
 		TH_LOG("%s - Failed to create binderfs mountpoint",
@@ -292,7 +292,7 @@ static int write_id_mapping(enum idmap_type type, pid_t pid, const char *buf,
 	return 0;
 }
 
-static void change_userns(struct __test_metadata *_metadata, int syncfds[2])
+static void change_userns(int syncfds[2])
 {
 	int ret;
 	char buf;
@@ -322,7 +322,7 @@ static void change_userns(struct __test_metadata *_metadata, int syncfds[2])
 	}
 }
 
-static void change_idmaps(struct __test_metadata *_metadata, int syncfds[2], pid_t pid)
+static void change_idmaps(int syncfds[2], pid_t pid)
 {
 	int ret;
 	char buf;
@@ -355,10 +355,8 @@ static void change_idmaps(struct __test_metadata *_metadata, int syncfds[2], pid
 	close_prot_errno_disarm(syncfds[1]);
 }
 
-struct __test_metadata *_thread_metadata;
 static void *binder_version_thread(void *data)
 {
-	struct __test_metadata *_metadata = _thread_metadata;
 	int fd = PTR_TO_INT(data);
 	struct binder_version version = { 0 };
 	int ret;
@@ -404,8 +402,8 @@ TEST(binderfs_stress)
 		int i, j, k, nthreads;
 		pthread_attr_t attr;
 		pthread_t threads[DEFAULT_THREADS];
-		change_userns(_metadata, syncfds);
-		change_mountns(_metadata);
+		change_userns(syncfds);
+		change_mountns();
 
 		ASSERT_NE(mkdtemp(binderfs_mntpt), NULL) {
 			TH_LOG("%s - Failed to create binderfs mountpoint",
@@ -455,7 +453,6 @@ TEST(binderfs_stress)
 		if (nthreads > DEFAULT_THREADS)
 			nthreads = DEFAULT_THREADS;
 
-		_thread_metadata = _metadata;
 		pthread_attr_init(&attr);
 		for (k = 0; k < ARRAY_SIZE(fds); k++) {
 			for (i = 0; i < nthreads; i++) {
@@ -484,7 +481,7 @@ TEST(binderfs_stress)
 		exit(EXIT_SUCCESS);
 	}
 
-	change_idmaps(_metadata, syncfds, pid);
+	change_idmaps(syncfds, pid);
 
 	ret = wait_for_pid(pid);
 	ASSERT_EQ(ret, 0) {
@@ -497,7 +494,7 @@ TEST(binderfs_test_privileged)
 	if (geteuid() != 0)
 		SKIP(return, "Tests are not run as root. Skipping privileged tests");
 
-	if (__do_binderfs_test(_metadata))
+	if (__do_binderfs_test())
 		SKIP(return, "The Android binderfs filesystem is not available");
 }
 
@@ -520,13 +517,13 @@ TEST(binderfs_test_unprivileged)
 	}
 
 	if (pid == 0) {
-		change_userns(_metadata, syncfds);
-		if (__do_binderfs_test(_metadata))
+		change_userns(syncfds);
+		if (__do_binderfs_test())
 			exit(2);
 		exit(EXIT_SUCCESS);
 	}
 
-	change_idmaps(_metadata, syncfds, pid);
+	change_idmaps(syncfds, pid);
 
 	ret = wait_for_pid(pid);
 	if (ret) {

-- 
2.56.1.987.g2ec0ab4260-goog


