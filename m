Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797027997;
	b=pWc14EkOMp0GLzU/omkNVZSMaTi7cGAqRaymBPYn/6qSPt1YDjI71s/qsvnKAO0wOviq
	 qy68JzRFpyP2XW35eF1gPHEPrnwE08KbypbUPIwPi444CkfmFt+dKYJvHYnybEoTS6GU3
	 RR+/wmiXhFxDP4skC6D2mqTWBQEsubdWa6mWZprz4xMt9XXiq6ZKGBbAxWo7+yfYWlCB4
	 qsMDQoLU0MGjuZPyQxIsEHS0CN4WuejCZ4FQ9cKgtggXnZXl368kXxl1oCCVT9gbhD6cp
	 rKUOvfJmFFa0V1W9rm01OLUzhgZZjpMWKg8JFARmrm7iyGa0R8LW2xLkGVgCFdlKHWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9TUYhQuWzHrn8XExlVdQogswlArNOGSeCRB/OIEB5ok=;
	b=Gyf8ZhUImiqaFFOEbT3UjWM1KDtlPSvcQ6l3OMwFxaCiXUpAWlncMw/hJ+J1LP4goW87
	 ioInXEuiX/04ARmpFTFY4D3epfnAQqJp1IGTkaa2uPqWHBa4syVyyj90vD4bcbb7gsCU7
	 ii1xqOA4/ROzcmkSBJuWk1NQysdN3j7nJFhdIGkKRwaTpcCiJu2ClXA0syUVEx2w8Nyow
	 lFt9j7odROp09Wa4NB9ROU+J/msMmgr6QmtALe4SGYjXvybIftf3CGZI2nv5ikXnA2VRD
	 HkenLzvjLUKlPgx4K6E+1xZG6SKiEX/S4NHWBS2Bk/NT0v49bk0Mx6rvzSGwNenx1LQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kJjnDUFA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E9E606A325
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 22:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0E9E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kJjnDUFA
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55e97f091c8so11136241cf.0
        for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 14:26:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797027996; cv=none;
        d=google.com; s=arc-20260327;
        b=MWtwlFIFW3urc76J9nCeCoOPfOVS0sTA/c9KX5hoZXesmvBgdC/aMJ/UQfqeS1uKNh
         tlWLBEcZObXQum+may5EUdnMjoFmb7bbQUTUuHEcJmBBRx/GWccUv5evvLBcaAsR3VhB
         LlMQ6XBcrf1RrXux6ZIgr3MPRY3cyl0DXZSjgqWzMq6LojYkOo8Sdq0/Qn20dBAwA1aw
         fQAPcOQW6+viS+h+16iif+rrQezsgezM/lHf74l8FnT6PHX2ngB8i6R+kXblplLfJ7AN
         iYRSURWSOXXlBw7Cr7Wf1XeCVD8oyxPiEbKTDn5nefvNLXa+5XnC4ycM9skTvAgcI6n2
         cVDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=9TUYhQuWzHrn8XExlVdQogswlArNOGSeCRB/OIEB5ok=;
        fh=pGTAx4nhMNssPlwPOdJ1edo9ys9HoMVsPNO0G9F4CnA=;
        b=sH/XITAjcY1okS6jn1wuedRNBfAGrRkpgPVUTCoDSoIJDwaGjEoO8/FbGsJxpXn8wt
         VyJRk01hrbAYvNxccW9bgAlJDNps4sWzh29ECRfAGtMErFc/JzbpC1Pmh6rK6+WQpFZ4
         sgOVrqmUnWAyjfMK5qvmZtY2suY2HXDyQs4IX/0+kMik54Iu8CgVO8MINU9KHwwhKRnm
         WcJ2u3neKlA6vgfdabbGs5VOU6VSYtLR3SkRcIRnJWziST4OyJmg1rXxIMjVzzighwxk
         8Ycm12SHJJXwZoFsj8xI9LPCTZvsskFjQUaWtikkMAM6fMFl6jx72nFAe+MZxYC67GTT
         vSiw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797027996; x=1797632796; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9TUYhQuWzHrn8XExlVdQogswlArNOGSeCRB/OIEB5ok=;
        b=kJjnDUFADsI5VixlS8eKvXdaEOgTpg2JOcLpUMCVG0l7K1Pw9QISF5b/KSj3UrI5pV
         qgLQp1vM2RmKl6b1W7kvLJNjRS8ZlVrLNK7E8A1P8YVshYDzWx1m0Ug+rJZEwHSrKAlN
         h6uxRZ42eb9Uoc2rc/cuRojMViol23LrICv77kc22RjzllmYdFKw5f3Z7gRGnBReCOQc
         ZpysL1tXuS+V/s3+kDXEGr0VoL0q6CWpRO7SI/2NQ7lnMzX+zwDXrfAfeuIvOcj2ostK
         aGgR2Qg3M895ql1QSrWVNoFWCjjnhpcFUaEnqhQPbOMmi/wxCIsNGFIdO20UTl5BYE+N
         RWFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027996; x=1797632796;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9TUYhQuWzHrn8XExlVdQogswlArNOGSeCRB/OIEB5ok=;
        b=IIdhYlCagXpWuxV4tmU36KAi4thZSbuCInEYKnKvFsxfx8mL4KuTNHzor4TYkzd4B/
         IjkusTvutQIj+fNyQekcLfQQqQ/9q+ENM3AE5tnNsA6oLHIG8QaW8wf2Q5mn3x7uFvug
         DQHb3dsca0Ku5zbDzL+AmzIOWFhJkS4e1CgFiTWpy3wu+PtlvT8vie09FZaZZ7pitF+p
         PVnlUau/Mw2DwK+2+yhxRnRgfvIGsLRMeziqu+TyF5nwqsFnyR5CP8wj7HvnAliQQm6K
         XnLD0F7XEqh46CHQLWmnZhf0yluHFz6pnQDiUbdiKJrkfV+8GPIGtrw1q+vG3k5o1SHL
         2UhQ==
X-Forwarded-Encrypted: i=1; AL+hErHR0T+aXL2FWXr+9HCdKyXF3xFY52nnwtr4efyNM32Yug1gSJplhH11puOF9PhJFPZnr2f6otu5L/k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/7qC6lgN+IDXk72XfAEKFxPtUzi3y7ndSq09LYycObgk2hXGp
	ujtB6RCYN0/Z0l1Ix4jCMs9G1XKGIUIOs/qrwwkx8V0NM5VnchVGf3IdAd0GkuN3Rb4pum7lMEy
	6vLhHw7p8nWECcWNOM5mzc+wwjAh2JOCWPcHZQlmC
X-Gm-Gg: AZFdTZf2f9KCcoHzmXheQ3h5kH9HrLd2/b1i+cE9oiS+nqVr3YLBRl93miIilVMyZuB
	1IDaxSfCl/GRVdgivFLjcIQg0XMasT2xjxFGLySAEJ+MkcB6Epc19uBrjOrBTHZEohBXO0cUPGL
	GvOqqqheMPVf0DHuqhx+DZdUbtb3UZCuFCast1Zm+j9crK0Qf7kNUdD/yfqWUFgL4BqjOHVH906
	9nIPTWiV33zq/06Di9Wa209jz9Bfq6jWdw/+jkCljMUKjqrFe35G1JTZ4wZdQeL1Eo5AEBAoj16
	PT18d9+/CZt4fiZMcP4Kic6nHJYbwIrf/EX17BZM4hXqrauv7qhRPhN/I9te9BELi1cAKEwX2Py
	vF2iW3MDmbHGDk/R2X5rsUcSz4h+bMGM8LqMxaPKR0ikrA+P6n187S3fdSB/A8Mo87pMMuPLCr+
	c6OROYEVZ2GYW7tyPT/M9BufeQbud5W2GZJP1qFJzFNqyC
X-Received: by 2002:a05:622a:1907:b0:54c:dbe5:7246 with SMTP id
 d75a77b69052e-55e990b4215mr72480791cf.18.1797027995087; Fri, 11 Dec 2026
 14:26:35 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 11 Dec 2026 14:26:33 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <DNI6212UBFNK.1BMAD5VGSF2GP@google.com>
References: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>
 <DNI6212UBFNK.1BMAD5VGSF2GP@google.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 14:26:33 -0800
X-Gm-Features: Aa3M54qcFpbt34C5Yqkhjha2yv2EcuEYRpB4cN8uy2LlUGCrqGivulvhKvePthQ
Message-ID: <CAEvNRgGmgcn7FLbMQ++eCr7YJvWLMGNTVuPLuPD2ZyMu8K=KyA@mail.gmail.com>
Subject: Re: [PATCH v2 0/9] selftests: harness: Provide global metadata
 pointer to allow clean teardown from selftest libraries
To: David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, Kees Cook <kees@kernel.org>, 
	Andy Lutomirski <luto@amacapital.net>, Will Drewry <wad@chromium.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Darren Hart <dvhart@infradead.org>, 
	Davidlohr Bueso <dave@stgolabs.net>, =?UTF-8?Q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, 
	Alex Williamson <alex@shazbot.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
	Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, netdev@vger.kernel.org, linux-nfs@vger.kernel.org, 
	=?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>, 
	=?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Content-Type: text/plain; charset="UTF-8"

"David Matlack" <dmatlack@google.com> writes:

> On Wed Dec 9, 2026 at 8:38 AM PST, Ackerley Tng via B4 Relay wrote:
>> Hi,
>>
>> In an earlier RFC [1], I proposed having the kselftest harness expose a
>> global pointer to the current test's _metadata so KVM selftests could run
>> fixture teardown when an assertion fails inside shared library code.
>>
>> In that discussion, Kees welcomed tracking _metadata globally to avoid
>> having to pass it down into deep helper functions [2].
>>
>> Since the kselftest harness runs each test sequentially in its own forked
>> process, there is at most one active _metadata per process. Tracking it in
>> a weak process-global pointer allows ASSERT_*(), EXPECT_*(), TH_LOG(), and
>> SKIP() to work from any helper function or thread without needing _metadata
>> in scope.
>>
>> To allow clean fixture teardown on early exits from anywhere, this series
>> also adds test_harness_exit() in kselftest.h, backed by a weak hook
>> registered by kselftest_harness.h while a test is running. Tests that do
>> not use the harness leave the hook unset and fall back directly to exit().
>> Because forked children should not tear down the parent test's fixture, the
>> harness also records the owning PID after fixture setup completes.
>
> Could you clarify the motivating use-case for test_harness_exit()?
>
> Since each TEST_F() runs in its own forked child process:
>
>  - Process-local resources (memory, mmaps, fds, including KVM VMs and
>    VFIO devices) are already cleaned up by the kernel on exit().
>
>  - For host-wide / persistent state that survives child exit (like
>    temporary files, netns/daemons, sysfs state, etc.),
>    FIXTURE_TEARDOWN_PARENT() exists and handles exit(), signals, and
>    timeouts.
>

TIL about FIXTURE_TEARDOWN_PARENT!

The motivation for this entire series was [1]. The test injects memory
failures to test the memory failure path, and we need to teardown so
that the test host doesn't keep thinking that there's a memory failure.

For that test,

  * FIXTURE_SETUP creates KVM and guest_memfd
  * Test injects memory failure
  * FIXTURE_TEARDOWN cleans up KVM and guest_memfd and removes injected
    memory failure

FIXTURE_TEARDOWN_PARENT() would work, mostly, for [1].

Perhaps the second half of this series should have a different focus
then. At least for now FIXTURE_TEARDOWN and FIXTURE_TEARDOWN_PARENT are
mutually exclusive, so we have to compensate FIXTURE_TEARDOWN_PARENT by
manually closing those at the end of every test in the child, or just
always rely on process exit to clean it up for us.

What do you think of always calling FIXTURE_TEARDOWN in the child and
then FIXTURE_TEARDOWN_PARENT in the parent (both instead of mutually
exclusive)?

We can't always do FIXTURE_SETUP in the parent since stuff like KVM
tests would break, the kvm created in the parent can't be used from the
child.

nfsd tests starts some listeners in FIXTURE_SETUP, which won't be
terminated on test failure. Chuck requested a cleanup on Jeff's patch in
[2]. We would want some kind of cleanup from the child (which started
the listener) on test failure. Or we could have a new
FIXTURE_SETUP_PARENT that starts the listener and
FIXTURE_TEARDOWN_PARENT has access to that fd to stop the listener?

Let me know if you still see value in patches 0-3 independently of the
later 5 patches. Thanks!

[1] https://lore.kernel.org/all/20260602-memory-failure-mf-delayed-fix-v4-6-a5bc7db5a9b2@google.com/
[2] https://lore.kernel.org/all/59d69859-6a41-40e6-957c-23159313956f@app.fastmail.com/

> I also have two concerns with running FIXTURE_TEARDOWN() during library
> asserts (TEST_ASSERT() and VFIO_ASSERT()):
>
>  1. Multi-threading: Running FIXTURE_TEARDOWN() in-child while other
>     threads are still active races with sibling threads accessing
>     fixture state.
>
>     For example, in vfio_pci_device_init_perf_test, worker pthreads
>     share the same PID as the main thread (getpid() == t->teardown_pid),
>     so a VFIO_ASSERT_*() failure in one worker runs FIXTURE_TEARDOWN()
>     and frees self->iommu / self->thread_args out from under sibling
>     threads.
>
>  2. Cascading failures: Library assertions often fire mid-operation
>     while state invariants are temporarily broken, so running
>     FIXTURE_TEARDOWN() can trigger confusing secondary failures.
>
>     For example, in vfio_pci_driver_test, if a VFIO_ASSERT_*() /
>     VFIO_FAIL() fires inside vfio_pci_driver_memcpy_wait() or
>     vfio_pci_driver_init(), FIXTURE_TEARDOWN() unconditionally calls
>     vfio_pci_driver_remove(), which immediately trips
>     VFIO_CHECK_DRIVER_OP() (driver->memcpy_in_progress is still true or
>     driver->initialized is false) and prints a spurious second assertion
>     failure instead of completing teardown.
