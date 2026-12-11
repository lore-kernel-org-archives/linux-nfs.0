Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018962;
	b=a445URPmVJ8Vw+dg8MPWyvQ4deVG+7At5D3Q92bbxTwlhCFRsYmm6Ygovcz7SiS7e1A7
	 uLYvVNSJKSlL3coGjdgA8VZ3XS2ZRC7VBe9elnmwkh+QJQfDSi4BrezzO33d7bOLFSh+X
	 N/fuBAypYMhkn8d5oK6LcOpv7v4GQWPWaiWI2jRxvFEiIfV3vFaMB1CTjwu6ltvNksLCo
	 4400T4jlavvn/Gf3+geaC25HNeMZDhy8jeqDYaYQ1BgRUMANflvkWu6ZWy0HHTFI2I+lS
	 aHTwLwXyYzFFIdp+fu4vD4y5E7f6cmqYf5khd/CwwYOfkuboQ5SweOYYMyf1CR7XgAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=Rm01j/HRCQOxlfmwqbfGWeBlcnxCtd3+jnVMUg7e140=;
	b=DhO68UNQs+MXEFKLDQ2CT/sik2AVIoTCpcq/2tYwE25tv6XDKJbT+tfK+AbfUKXokiOl
	 vvzkA9zd7m5ehCAyoauuZC7v1Ikm56hRV9cT4EI4Bvrd+OcHDIpveOOzHpZpzWgXrtk+t
	 0JaiY/LbYHkHDrYZAEA4afiyvVERl7c77l6uT2vFt4rRTEVTis+K/wxVvQzDueEJjSqCg
	 A1MoNix+YPN8XNIHvBkAErV+nTnCBneeu8SlxBYnJT3QiJHBlzhLoIf5wn8x3R/GjSO2F
	 LNBh7+mb5oomZjq0uBclFJqbT/OOPOLjjqRYVupmqtPJuFtt50YYmThneIm73uJLbfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FWM35zyW;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412B7606A31D
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 19:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 412B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FWM35zyW
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04e3bf46dso11186865ad.2
        for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 11:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018962; x=1797623762; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Rm01j/HRCQOxlfmwqbfGWeBlcnxCtd3+jnVMUg7e140=;
        b=FWM35zyWCoYBLlRIKEGu9tSfg9L1spTKfwYHAG4xX/wpyjc0OJd/blo+wPMl/2yEe+
         bD5SjCFhTRqlCQ30F5V3WQcKGfdQO8lcSEX9oaDLbncuKjIPzY4hht2GT4QNu7hEUWGj
         a+SzOH6zK0c19rD5uqlwqkVbHK3oNDEcuTJIfZf85MNdEclLXtQDQspfgAMPcKV51jEU
         zs3jHvaj9MBFMDdf2MpKFCgYRhYUVfMJJV4XNH21WbEfBCCOMMxK86NhSpGBqVEgZ3cb
         ihpkCjQUC8i0KasikdfmoxXsGO+5i5wxGwdBy9rMTZzWvpvheBSityMCrT6Dz7BOZQ0n
         GEiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018962; x=1797623762;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rm01j/HRCQOxlfmwqbfGWeBlcnxCtd3+jnVMUg7e140=;
        b=HdB4JjLyQemjFlrP78lkjHb/XRmohnaCwok2YsosCzeRKx1vg3mwgS47OnKVcX8F1P
         G9xOEXrCjyyp/AIfhCctJoKyjP5V3vyP5f8Bf5BdfHTqRCGpKuK3eUMGii7A6wk9puQu
         WFT6dqNIvaME9+y3QsG6ngXUCKsT5dYwQU8Oob6uUVk2hEHNLH7h0Uf/dYG/gvgUzsXK
         wJivzWro83aQf9TB69manQZ9ySSSeFPVUKaWOZ5iHgtth5x74BwsY5j2AoTHUztpiD7x
         us2NkUW1u1BJvSe5kerCJZLFN9HXgk5eB2LyTU6VNnVuQaGOxcZ1ROMkuRaHNLbSSAuP
         nJMw==
X-Forwarded-Encrypted: i=1; AL+hErFnvjJ74JDluT50GFWqLXeUKN1HV+MZI+G3Xjxx+DzDO+oF/SOnJK54/Wd6egzuWf1moJU/cQlixzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA0Hr3QrYLxZuoyavQyAuOhpcT+QbkkalBSOlfi4hBw3N2GPG+
	Z0KD6PMbSht5kRW21Uiwe04fBjs6Obw8KqYKYOCDG33cYmBKsbHtHk+Vt7qfVaDIeg==
X-Gm-Gg: AZFdTZfNGkBK0/gEmXgnDwxiIY9FChGG6qfd77Wmu64l0DyGswINsAF70zSX1yQwNRn
	9EorZw95IZioZnlqjEKZ9zLjOczTUNXNVFBFCc1KSov1lnTmD0PkbfoClMtzkRbCXUski1MT3/y
	zb1ROVhdoCYzeqK3w49ZQ5A0lRBtcbm9N5JY7uLodK6eet31gpJwxWfN3hO14AsnkIiYqNDGrHZ
	3itwbXobU0hFfCFu6Z0ZwptqdPxF7BiJeFCZVdZllIiAZ1Us+U92vocq98aQTUgInEvDUJ9Uxnr
	v5OJEbRdzojJUsiFy5h981nEHiJaL2NQvqewk5tSY3DKmV26MANmKw0avmclyJaTxopONY9jvcH
	tkoXpJ2bbbEsdlpWs780FcFe/F/Eavv8isi1k0UFU8zepGPkUe57vXPySTUPVs/unj+Swjyg0yL
	cjeJCO7ujLuxPbE6H2qBOdF9s4a+14ju2a+cX+wzO/rrCMfsbzifS5W/ScJhtyrDVB0sJ6TCW9o
	giwO9HuYDo7c7XPkrabje4NFAkUvkWWgS7wFB+91m+Q6xZn0ds0i3cZ11LfN1wSyysN8bnj/AGm
	KAPOOJY+be8aKqLCcw0hnkE4nQNK1yEQeYQH/salV0Dm3oi/tgZLFnkJ3YZKJVdxbt2T/D49VkW
	1lSwXNHloug==
X-Received: by 2002:a17:903:3c2b:b0:2f0:45a7:5d10 with SMTP id d9443c01a7336-2f47b57c931mr38445285ad.8.1797018961223;
        Fri, 11 Dec 2026 11:56:01 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ab4casm24831825ad.60.2026.12.11.11.55.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:56:00 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 11:55:59 -0800
Message-Id: <DNI6212UBFNK.1BMAD5VGSF2GP@google.com>
From: "David Matlack" <dmatlack@google.com>
To: <ackerleytng@google.com>, "Shuah Khan" <shuah@kernel.org>, "Kees Cook"
 <kees@kernel.org>, "Andy Lutomirski" <luto@amacapital.net>, "Will Drewry"
 <wad@chromium.org>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar"
 <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Darren Hart"
 <dvhart@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>,
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Sean Christopherson" <seanjc@google.com>, "David
 Matlack" <dmatlack@google.com>, "Alex Williamson" <alex@shazbot.org>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "David S. Miller"
 <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Willem de
 Bruijn" <willemb@google.com>, "Simon Horman" <horms@kernel.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "NeilBrown"
 <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo"
 <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>
Cc: <linux-kselftest@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <kvm@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-nfs@vger.kernel.org>, =?utf-8?q?Thomas_Wei=C3=9Fschuh?=
 <thomas.weissschuh@linutronix.de>, =?utf-8?q?Thomas_Wei=C3=9Fschuh?=
 <linux@weissschuh.net>
Subject: Re: [PATCH v2 0/9] selftests: harness: Provide global metadata
 pointer to allow clean teardown from selftest libraries
X-Mailer: aerc 0.21.0
References: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>
In-Reply-To: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>

On Wed Dec 9, 2026 at 8:38 AM PST, Ackerley Tng via B4 Relay wrote:
> Hi,
>
> In an earlier RFC [1], I proposed having the kselftest harness expose a
> global pointer to the current test's _metadata so KVM selftests could run
> fixture teardown when an assertion fails inside shared library code.
>
> In that discussion, Kees welcomed tracking _metadata globally to avoid
> having to pass it down into deep helper functions [2].
>
> Since the kselftest harness runs each test sequentially in its own forked
> process, there is at most one active _metadata per process. Tracking it i=
n
> a weak process-global pointer allows ASSERT_*(), EXPECT_*(), TH_LOG(), an=
d
> SKIP() to work from any helper function or thread without needing _metada=
ta
> in scope.
>
> To allow clean fixture teardown on early exits from anywhere, this series
> also adds test_harness_exit() in kselftest.h, backed by a weak hook
> registered by kselftest_harness.h while a test is running. Tests that do
> not use the harness leave the hook unset and fall back directly to exit()=
.
> Because forked children should not tear down the parent test's fixture, t=
he
> harness also records the owning PID after fixture setup completes.

Could you clarify the motivating use-case for test_harness_exit()?

Since each TEST_F() runs in its own forked child process:

 - Process-local resources (memory, mmaps, fds, including KVM VMs and
   VFIO devices) are already cleaned up by the kernel on exit().

 - For host-wide / persistent state that survives child exit (like
   temporary files, netns/daemons, sysfs state, etc.),
   FIXTURE_TEARDOWN_PARENT() exists and handles exit(), signals, and
   timeouts.

I also have two concerns with running FIXTURE_TEARDOWN() during library
asserts (TEST_ASSERT() and VFIO_ASSERT()):

 1. Multi-threading: Running FIXTURE_TEARDOWN() in-child while other
    threads are still active races with sibling threads accessing
    fixture state.

    For example, in vfio_pci_device_init_perf_test, worker pthreads
    share the same PID as the main thread (getpid() =3D=3D t->teardown_pid)=
,
    so a VFIO_ASSERT_*() failure in one worker runs FIXTURE_TEARDOWN()
    and frees self->iommu / self->thread_args out from under sibling
    threads.

 2. Cascading failures: Library assertions often fire mid-operation
    while state invariants are temporarily broken, so running
    FIXTURE_TEARDOWN() can trigger confusing secondary failures.

    For example, in vfio_pci_driver_test, if a VFIO_ASSERT_*() /
    VFIO_FAIL() fires inside vfio_pci_driver_memcpy_wait() or
    vfio_pci_driver_init(), FIXTURE_TEARDOWN() unconditionally calls
    vfio_pci_driver_remove(), which immediately trips
    VFIO_CHECK_DRIVER_OP() (driver->memcpy_in_progress is still true or
    driver->initialized is false) and prints a spurious second assertion
    failure instead of completing teardown.
