Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834581;
	b=yR4deYzI6WF/5Og9fzXrMN+knpvhE10kYu+CoiPO32hq3soVc1cU+/kDjtAOhZgB5Fbo
	 GqkifX3ZJMqLF5dchyAxIdyqoqbXCrzHGu559OIX0z3r2iVHi+ECh36xJNyP6xyePWm9m
	 zE9QOJwGkaQYK64rdnOpjxDFyxDzFYcnhh+1N8jY3+NrBd9nKaayhSGMA72ELh8jTNcJv
	 UnlvOZh6exOwYQRYBYjHNfb2mSo87n5H8taZ2LKfIE+TLUbVb6OP4qcxgEK6YJirA3IQo
	 zFZMBk/5HBTNFCF7ZW2HBVug/CJtnbAkt9xbpGyt5XDEX0enu1sigRbos/wj2dd0Heg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834581;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Z8trUbdsMNKG2WlK/yUVtkxcM2aHA2ShUHwuBaoUBDs=;
	b=BNln6JoH997jXClLk4M6fblGKRMkMsyjbuwAYb6SVUM2RoKtxWq8yDpCo5r+LD/qlZAW
	 K6UfijJNv4oZUP4KHmpM639rDRkKnac+dXgaQdmCyse6Ov0SnnkhFLW8b0NU80g3KIraD
	 hr4txzY/dZiYAXJuDNdGNw3vULJ0wPxgWgsqoaka2CqcwsvmAv9ICPxGH18g2nqKyQAXs
	 GC8KiWiOWce0djCHvYYD+oMInXd5PtOCKfECxh5t63o9IzOEu9GQ9jT2j/gQ6eSJcELrF
	 U7IRkD9DPrwjZ7z2GcEsm5Rr/fJ4BdgRGikQrdWR/VKhk1iI8F8cSl1c1G7qnHKB8rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+tmknm8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CFE3606A330;
	Wed,  9 Dec 2026 16:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+tmknm8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796834581;
	b=CpXl3OsHqbwX/g+PK9i8h3Nnp5hFcixEGUIppasSJ0S2bllSYBbgNxsiYno9M4reYh16
	 hcTPgHquKUo05c/tqZzLRqQK1GTaYXQvNoIsCWCcV7639+R4sqpqtY0hG/LSv4et3fzXQ
	 3gLSScnBHkcj4ehXe3gg0h4teHBkS0aTnzAHNnWpAdN16J5pihTi4CD5O43roi23vwtge
	 s9hFeyU4z+eQDb78fXgusG5tRzupnpfeX2MACbIjyrdNGLqEauwyJDNlCr0Wb3cq+gFyA
	 BxdnWYj6WjCNabAtCVuTLmYQM0zy33BIBS4IiYdyiujI+9T2GsVPfxA+fyQOAWf5fdg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796834581;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Z8trUbdsMNKG2WlK/yUVtkxcM2aHA2ShUHwuBaoUBDs=;
	b=mkjym/LRC0foiRp8nAMOzAYVp0u8H2kfJGMBGC5xAStKm3zSXabgFuOgdCI+BUIX02Tp
	 GRoU1RMtbjXEp0LMK4e+04e/tQT4KmfoYXOZtBOjku73Fzw/4QvaZ8Kwqq6Xd+uqXurGw
	 M9tuGwIOwFspEqIpbOxTujhbMlhLOJzLDhan2/S5QRE6YknE2wkw6cu+HoGH7EIoMw30P
	 gswUAPJzVpKY8eNQxmTqPf/Vwn5fHrz6ZIDNWzOb9arMQ13irsXCQ7q7Ev2wxx7BdNs6K
	 YXOs0EFQ/IvxvI76Cuouhd4DOtwSM8G9qK2+TRxyC5d8YKjvHzsecOcZhMDjPNdcYTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 227A71F0092B;
	Wed,  9 Dec 2026 16:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834580;
	bh=Z8trUbdsMNKG2WlK/yUVtkxcM2aHA2ShUHwuBaoUBDs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=T+tmknm87mt+4iTLfWUhL54wQvo/UyoeqDyEfht4pZQ4JkAdAbb1oFIEly+TWaEx0
	 WldHhF96v2vGENVGn2cg8DxwFvFGkK4UueRIuIT4hYzpAw1mteCknFChQ5HeZ6NzN5
	 Xu30GZ/zVl/kQhTt7KqBNRW5nCOhP1+QboCNLnJN4p9uIp4qx2mruJcPF9X2JdWuTH
	 MkMYmLV/hOB9Q21DNhXQB66da9OvzjYLjKjwI3i8VZiNN+wFOgGk4pv1V2OMKjXoiU
	 EP+J7u6B0B347CCq6mXjKxi+W8qa+xY2VX7PSQGYtp3qZdrgbbwoMxbn/hXj4+dRFf
	 MifImFi7KPZ0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7854B51A53;
	Wed,  9 Dec 2026 16:42:58 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Subject: [PATCH v2 0/9] selftests: harness: Provide global metadata pointer
 to allow clean teardown from selftest libraries
Date: Wed, 09 Dec 2026 08:38:40 -0800
Message-Id: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>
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
X-B4-Tracking: v=1; b=H4sIABCEGWsC/yXNQQrCMBBA0auUWTuQRAitVxEXMZ3YEU1kJrVK6
 d2Nunyb/1dQEiaFQ7eC0JOVS25wuw7iFPKFkMdmcMZ568yASrdUSStWCjKWJWOScseQ38tEQpj
 CEE3v997aHlrlIZT49TscT3/rfL5SrN8sbNsHWEYjFYMAAAA=
X-Change-ID: 20261209-selftest-teardown-from-anywhere-fa9c08636118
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796834577; l=4440;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=8UruHmAMyFRZ+s6yDWO+6tK3MVR1agcg46AWouCSy3U=;
 b=97L0qzEa6QgGeeAmAj9y1pMO4yBkCNn+ZjJ0nujVkjA9XuPuwK/YW5+te90sheirK/8fMMrqU
 QAsdtYYAZqPDjgS3sPr22NUSjnbgwH/0/ma5qn9vXuipUSEFy1xWcC6
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com

Hi,

In an earlier RFC [1], I proposed having the kselftest harness expose a
global pointer to the current test's _metadata so KVM selftests could run
fixture teardown when an assertion fails inside shared library code.

In that discussion, Kees welcomed tracking _metadata globally to avoid
having to pass it down into deep helper functions [2].

Since the kselftest harness runs each test sequentially in its own forked
process, there is at most one active _metadata per process. Tracking it in
a weak process-global pointer allows ASSERT_*(), EXPECT_*(), TH_LOG(), and
SKIP() to work from any helper function or thread without needing _metadata
in scope.

To allow clean fixture teardown on early exits from anywhere, this series
also adds test_harness_exit() in kselftest.h, backed by a weak hook
registered by kselftest_harness.h while a test is running. Tests that do
not use the harness leave the hook unset and fall back directly to exit().
Because forked children should not tear down the parent test's fixture, the
harness also records the owning PID after fixture setup completes.

In v2, I removed some earlier refactoring that was orthogonal. In v2,
test_harness_exit() is provided so callers don't have to know about test
metadata at all. The struct __test_metadata details stay within
kselftest_harness.h.

In the RFC, Sean was opposed to special-casing KVM selftests in the common
harness [3]. This version does more cleanup to seal in the global-ness of
test metadata. :)

The cleanups in futex and binderfs selftests are kind of necessary to
remove a warning on -Wall about a now-unused symbol, and act as an
illustration of further cleanups that are possible.

Existing test and helper signatures remain unchanged for backwards
compatibility.

If people like this, I could (get AI to) do more cleanup across other
selftests.

[1] https://lore.kernel.org/all/20260414-selftest-global-metadata-v1-0-fd223922bc57@google.com/
[2] https://lore.kernel.org/all/202605121800.46695B565@keescook/
[3] https://lore.kernel.org/all/ag3LYxmbqD3EWfrJ@google.com/

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
Ackerley Tng (9):
      selftests: harness: Track current test metadata globally
      selftests: binderfs: Drop test metadata plumbing
      selftests: futex: Drop test metadata plumbing
      selftests: harness: Add test_harness_exit() helper
      selftests: kselftest: Run harness teardown on ksft_exit_*()
      selftests: KVM: Run harness teardown on assertion failure
      selftests: vfio: Run harness teardown on assertion failure
      selftests: net: af_unix: Run fixture teardown on early XFAIL exit
      selftests: nfsd: Run fixture teardown on fatal helper exit

 .../selftests/filesystems/binderfs/binderfs_test.c | 27 ++++-----
 .../selftests/futex/functional/futex_numa_mpol.c   | 26 ++++-----
 .../selftests/futex/functional/futex_priv_hash.c   | 50 ++++++++--------
 .../selftests/futex/functional/futex_requeue.c     | 12 ++--
 .../selftests/futex/functional/futex_requeue_pi.c  | 18 ++----
 .../functional/futex_requeue_pi_mismatched_ops.c   |  4 +-
 .../functional/futex_requeue_pi_signal_restart.c   |  5 +-
 .../selftests/futex/functional/futex_wait.c        |  5 --
 .../functional/futex_wait_private_mapped_file.c    |  3 +-
 .../futex/functional/futex_wait_timeout.c          |  3 +-
 .../functional/futex_wait_uninitialized_heap.c     |  3 +-
 .../selftests/futex/functional/futex_waitv.c       |  5 +-
 .../selftests/futex/functional/robust_list.c       | 68 +++++-----------------
 .../testing/selftests/futex/include/futex_thread.h |  7 +--
 tools/testing/selftests/kselftest.h                | 37 ++++++++++--
 tools/testing/selftests/kselftest_harness.h        | 54 ++++++++++++-----
 .../selftests/kselftest_harness/harness-selftest.c | 24 +++++++-
 .../kselftest_harness/harness-selftest.expected    | 26 +++++++--
 tools/testing/selftests/kvm/lib/assert.c           |  4 +-
 .../testing/selftests/net/af_unix/unix_connreset.c |  2 +-
 .../testing/selftests/nfsd/nfsd_netlink_listener.c |  2 +-
 .../selftests/vfio/lib/include/libvfio/assert.h    |  2 +-
 22 files changed, 201 insertions(+), 186 deletions(-)
---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261209-selftest-teardown-from-anywhere-fa9c08636118

Best regards,
--  
Ackerley Tng <ackerleytng@google.com>


